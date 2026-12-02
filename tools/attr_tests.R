# Tests of the attribute texts in tools/attr_docs.py (RPySCF / PySCF 2.15.0).
# Run with: Rscript tools/attr_tests.R  (RPySCF installed; library path via R_LIBS if needed)
suppressPackageStartupMessages(library(RPySCF))
h5py <- reticulate::import("h5py")
keys <- function(f) {                       # all HDF5 paths in file f (NULL if none / empty)
  if (is.null(f) || !nzchar(f) || !file.exists(f) || file.size(f) == 0) return(NULL)
  h <- h5py$File(f, "r"); on.exit(h$close())
  out <- list(); h$visit(function(n) { out[[length(out) + 1]] <<- n; NULL })
  unlist(out)
}
fresh <- function() { f <- tempfile(fileext = ".h5"); f }
quiet <- function(expr) invisible(reticulate::py_capture_output(force(expr)))
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_RHF(mol); invisible(mf$kernel())
uh <- scf_UHF(oh); invisible(uh$kernel())
gh <- scf_GHF(mol); invisible(gh$kernel())

tests <- list()
# ---------------------------------------------------------------- chkfile, SCF objects
tests[["chkfile :: SCF objects"]] <- function() {
  ctor <- list(scf_UKS = function() scf_UKS(oh), scf_ROKS = function() scf_ROKS(oh),
               scf_GKS = function() scf_GKS(mol), scf_X2C = function() scf_X2C(mol),
               dft_UKS = function() dft_UKS(oh), dft_ROKS = function() dft_ROKS(oh),
               dft_GKS = function() dft_GKS(mol), dft_X2C = function() dft_X2C(mol),
               dft_RKSpU = function() dft_RKSpU(mol, U_idx = list("O 2p"), U_val = list(1)),
               dft_UKSpU = function() dft_UKSpU(oh, U_idx = list("O 2p"), U_val = list(1)),
               x2c_UHF = function() x2c_UHF(oh), x2c_UKS = function() x2c_UKS(oh),
               qmmm_QMMMSCF = function() qmmm_mm_charge(scf_RHF(mol), matrix(c(0, 0, 5), 1), 1))
  for (nm in names(ctor)) {
    m <- ctor[[nm]]()
    f <- m$chkfile
    stopifnot(is.character(f), startsWith(normalizePath(dirname(f)),
                                          normalizePath(reticulate::import("pyscf.lib")$param$TMPDIR)))
    quiet(m$kernel())
    k <- keys(f)
    if (!all(c("mol", "scf", "scf/e_tot", "scf/mo_coeff", "scf/mo_energy", "scf/mo_occ") %in% k))
      stop(nm, ": keys ", paste(k, collapse = " "))
  }
  m <- scf_UKS(oh); f <- m$chkfile; m$chkfile <- NULL; quiet(m$kernel())
  stopifnot(is.null(keys(f)))                                        # NULL: nothing written
  # read back, and use as initial guess
  m1 <- scf_RHF(mol); quiet(m1$kernel())
  r <- pyscf_import("scf.chkfile")$load(m1$chkfile, "scf")
  stopifnot(abs(r$e_tot - m1$e_tot) < 1e-10, max(abs(r$mo_coeff - m1$mo_coeff)) < 1e-12)
  m2 <- scf_RHF(mol, init_guess = "chkfile"); m2$chkfile <- m1$chkfile
  e2 <- m2$kernel(); stopifnot(abs(e2 - m1$e_tot) < 1e-8, m2$cycles <= 2)
}
tests[["chkfile :: dft 3c objects"]] <- function() {
  m0 <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", verbose = 0)
  for (f3 in list(dft_RKS3C, dft_UKS3C, dft_ROKS3C, dft_GKS3C)) {
    m <- tryCatch(f3(m0), error = function(e) NULL)
    if (is.null(m)) next
    # $kernel() needs the optional pyscf-dispersion; check that these are SCF objects
    # with the SCF checkpoint file and writer
    SCF <- reticulate::import("pyscf.scf.hf")$SCF
    stopifnot(reticulate::import_builtins()$isinstance(m, SCF), is.character(m$chkfile),
              startsWith(normalizePath(dirname(m$chkfile)), normalizePath(reticulate::import("pyscf.lib")$param$TMPDIR)),
              reticulate::py_eval("lambda o, c: type(o).dump_chk is c.dump_chk")(m, SCF))
  }
}
# ---------------------------------------------------------------- chkfile, post-SCF objects
post <- function(objs, writes_kernel, dump_group = NULL) {
  for (nm in names(objs)) {
    o <- objs[[nm]]()
    ref <- reticulate::py_get_attr(o, "_scf")$chkfile
    if (!identical(o$chkfile, ref)) stop(nm, ": chkfile is not mf$chkfile")
    f <- fresh(); o$chkfile <- f
    quiet(o$kernel())
    k <- keys(f)
    if (is.null(writes_kernel)) { if (length(k)) stop(nm, ": kernel wrote ", paste(k, collapse = " ")) }
    else if (!all(writes_kernel %in% k)) stop(nm, ": after kernel ", paste(k, collapse = " "))
    if (!is.null(dump_group)) {
      g <- dump_group[[nm]]
      quiet(o$dump_chk()); k <- keys(f)
      if (is.na(g)) { if (length(k)) stop(nm, ": dump_chk wrote ", paste(k, collapse = " ")) }
      else if (!all(c(g, paste0(g, "/e_corr")) %in% k)) stop(nm, ": dump_chk keys ", paste(k, collapse = " "))
    }
  }
}
tests[["chkfile :: cc objects"]] <- function() {
  objs <- list(cc_CCSD = function() cc_CCSD(mf), cc_RCCSD = function() cc_RCCSD(mf),
               cc_QCISD = function() cc_QCISD(mf), cc_RQCISD = function() cc_RQCISD(mf),
               cc_FNOCCSD = function() cc_FNOCCSD(mf), cc_GCCSD = function() cc_GCCSD(gh),
               cc_UCCSD = function() cc_UCCSD(uh), cc_CCSDT = function() cc_CCSDT(mf),
               cc_RCCSDT = function() cc_RCCSDT(mf), cc_UCCSDT = function() cc_UCCSDT(uh),
               cc_CCSDTQ = function() cc_CCSDTQ(mf), cc_RCCSDTQ = function() cc_RCCSDTQ(mf),
               cc_BCCD = function() cc_BCCD(mf))
  grp <- c(cc_CCSD = "ccsd", cc_RCCSD = "ccsd", cc_QCISD = "ccsd", cc_RQCISD = "ccsd",
           cc_FNOCCSD = "ccsd", cc_GCCSD = "ccsd", cc_UCCSD = "ccsd", cc_CCSDT = "rccsdt",
           cc_RCCSDT = "rccsdt", cc_UCCSDT = "uccsdt", cc_CCSDTQ = "rccsdtq", cc_RCCSDTQ = "rccsdtq",
           cc_BCCD = NA)
  post(objs, NULL, as.list(grp))
}
tests[["chkfile :: ci objects"]] <- function() {
  objs <- list(ci_CISD = function() ci_CISD(mf), ci_RCISD = function() ci_RCISD(mf),
               ci_UCISD = function() ci_UCISD(uh), ci_GCISD = function() ci_GCISD(gh),
               ci_QCISD = function() ci_QCISD(mf), ci_RQCISD = function() ci_RQCISD(mf))
  grp <- list(ci_CISD = "cisd", ci_RCISD = "cisd", ci_UCISD = "cisd", ci_GCISD = "cisd",
              ci_QCISD = "ccsd", ci_RQCISD = "ccsd")
  post(objs, NULL, grp)
  stopifnot("ci" %in% basename(keys({ o <- ci_CISD(mf); o$chkfile <- fresh(); quiet(o$kernel()); quiet(o$dump_chk()); o$chkfile })))
}
tests[["chkfile :: adc objects"]] <- function() {
  objs <- list(adc_ADC = function() adc_ADC(mf), adc_RADC = function() adc_RADC(mf),
               adc_UADC = function() adc_UADC(uh), adc_ADC2FNO = function() adc_ADC2FNO(mf))
  for (nm in names(objs)) {
    o <- objs[[nm]]()
    stopifnot(identical(o$chkfile, reticulate::py_get_attr(o, "_scf")$chkfile),
              !reticulate::py_has_attr(o, "dump_chk"))
    f <- fresh(); o$chkfile <- f; quiet(o$kernel_gs()); stopifnot(is.null(keys(f)))
  }
}
tests[["chkfile :: agf2 objects"]] <- function() {
  post(list(agf2_AGF2 = function() agf2_AGF2(mf), agf2_RAGF2 = function() agf2_RAGF2(mf),
            agf2_UAGF2 = function() agf2_UAGF2(uh)), c("mol", "agf2"))
}
tests[["chkfile :: tddft / tdscf objects"]] <- function() {
  ks <- dft_RKS(mol); quiet(ks$kernel())
  # stable UHF reference (the OH/sto-3g UHF solution is unstable for TDHF)
  uh631 <- scf_UHF(gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)); quiet(uh631$kernel())
  objs <- list()
  for (m in c("tddft", "tdscf")) for (cl in c("TDHF", "TDA", "RPA", "TDDFT", "TDRHF", "TDRKS",
                                            "TDUHF", "TDUKS", "TDGHF", "TDGKS")) local({
    f <- get(paste0(m, "_", cl)); cl0 <- cl
    ref <- switch(cl0, TDUHF = uh631, TDUKS = { u <- dft_UKS(oh); quiet(u$kernel()); u },
                  TDGHF = gh, TDGKS = { g <- dft_GKS(mol); quiet(g$kernel()); g },
                  TDRKS = ks, TDDFT = ks, mf)
    objs[[paste0(m, "_", cl0)]] <<- function() f(ref)
  })
  post(objs, "tddft/e")
  o <- tddft_TDHF(mf); f <- fresh(); o$chkfile <- f; quiet(o$kernel())
  stopifnot(any(startsWith(keys(f), "tddft/xy")))                    # stored as a nested list
}
tests[["chkfile :: mcscf objects"]] <- function() {
  post(list(mcscf_CASSCF = function() mcscf_CASSCF(mf, 4L, 4L),
            mcscf_DFCASSCF = function() mcscf_DFCASSCF(mf, 4L, 4L)), c("mol", "mcscf"))
  u <- mcscf_UCASSCF(uh, 3L, c(2L, 1L)); stopifnot(is.null(u$chkfile))
  f <- fresh(); u$chkfile <- f; quiet(u$kernel()); stopifnot(all(c("mol", "mcscf") %in% keys(f)))
}
# ---------------------------------------------------------------- max_memory, verbose
tests[["max_memory"]] <- function() {
  for (f in list(scf_UKS, scf_ROKS, scf_X2C, dft_X2C, scf_DKS, scf_GKS)) {
    m <- f(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0, max_memory = 1234))
    stopifnot(m$max_memory == 1234)
  }
  stopifnot(gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)$max_memory == 4000,
            reticulate::import("pyscf.lib")$param$MAX_MEMORY == 4000)
  out <- system2(file.path(R.home("bin"), "Rscript"),
                 c("-e", shQuote("suppressMessages(library(RPySCF)); cat(gto_M(atom = 'H 0 0 0; H 0 0 0.74', verbose = 0)$max_memory)")),
                 stdout = TRUE, env = "PYSCF_MAX_MEMORY=2345")
  stopifnot(identical(tail(out, 1), "2345"))
}
tests[["verbose"]] <- function() {
  lg <- pyscf_import("lib.logger")
  stopifnot(lg$QUIET == 0, lg$ERROR == 1, lg$WARN == 2, lg$NOTE == 3, lg$INFO == 4,
            lg$DEBUG == 5, lg$DEBUG4 == 9)
  for (f in list(scf_UKS, scf_ROKS, scf_X2C, dft_X2C, scf_GKS, scf_DKS)) {
    m <- f(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 3)); stopifnot(m$verbose == 3)
  }
  log_of <- function(v) {                     # PySCF log written to a file (mol output)
    f <- tempfile(fileext = ".log")
    m <- scf_UKS(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0, output = f))
    m$verbose <- as.integer(v); invisible(m$kernel()); m$stdout$flush()
    readLines(f, warn = FALSE)
  }
  l0 <- log_of(0); l4 <- log_of(4)
  stopifnot(!any(grepl("cycle= 1", l0)), any(grepl("cycle= 1", l4)), length(l4) > length(l0))
}
# ---------------------------------------------------------------- energies
tests[["e_tot :: solvent"]] <- function() {
  for (f in list(solvent_PCM, solvent_SMD)) {
    m <- f(mf); stopifnot(abs(m$e_tot - mf$e_tot) < 1e-12)
  }
  m <- solvent_PCM(scf_RHF(mol)); e <- m$kernel()
  stopifnot(abs(m$e_tot - e) < 1e-12, abs(e - mf$e_tot) > 1e-4,
            abs(e - (mf$e_tot + 0)) < 0.05)
}
tests[["e_tot :: qmmm_QMMMSCF"]] <- function() {
  xyz <- matrix(c(0, 0, 5, 1, 1, 6), 2, byrow = TRUE); q <- c(1, -0.5)
  m <- qmmm_mm_charge(scf_RHF(mol), xyz, q); stopifnot(m$e_tot == 0)
  e <- m$kernel(); stopifnot(abs(m$e_tot - e) < 1e-12, abs(e - mf$e_tot) > 1e-4)
  # nuclear part: QM nuclei with MM charges (Bohr), no MM-MM term
  Rq <- mol$atom_coords(); Z <- as.vector(mol$atom_charges()); Rm <- xyz / 0.52917721092
  enm <- 0; for (i in seq_along(Z)) for (j in seq_along(q)) enm <- enm + Z[i] * q[j] / sqrt(sum((Rq[i, ] - Rm[j, ])^2))
  stopifnot(abs(m$energy_nuc() - mol$energy_nuc() - enm) < 1e-8)
  emm <- q[1] * q[2] / sqrt(sum((Rm[1, ] - Rm[2, ])^2))
  stopifnot(abs(m$energy_nuc() - mol$energy_nuc() - enm - emm) > 1e-3)
}
tests[["e_tot, e_cas :: mrpt_NEVPT"]] <- function() {
  mc <- mcscf_CASSCF(mf, 4L, 4L); quiet(mc$kernel())
  nv <- mrpt_NEVPT(mc)
  stopifnot(abs(nv$e_tot - mc$e_tot) < 1e-12, abs(nv$e_cas - mc$e_cas) < 1e-12)
  ec <- nv$kernel()
  stopifnot(abs(nv$e_tot - mc$e_tot) < 1e-12, abs(nv$e_corr - ec) < 1e-12, ec < 0)
}
tests[["scf_energy :: adc"]] <- function() {
  for (f in list(adc_ADC, adc_RADC, adc_ADC2FNO)) stopifnot(abs(f(mf)$scf_energy - mf$e_tot) < 1e-12)
  stopifnot(abs(adc_UADC(uh)$scf_energy - uh$e_tot) < 1e-12)
  C <- mf$mo_coeff; th <- 0.3; ci <- C[, 5]; cj <- C[, 6]
  C[, 5] <- cos(th) * ci - sin(th) * cj; C[, 6] <- sin(th) * ci + cos(th) * cj
  dm <- mf$make_rdm1(C, mf$mo_occ)
  stopifnot(abs(adc_RADC(mf, mo_coeff = C)$scf_energy - mf$e_tot) < 1e-12)        # mo_coeff alone: unchanged
  for (f in list(adc_RADC, adc_ADC)) {
    a <- f(mf, mo_coeff = C, frozen = 1L)                                         # with frozen: recomputed
    stopifnot(abs(a$scf_energy - mf$energy_tot(dm = dm)) < 1e-10, a$scf_energy > mf$e_tot + 1e-4)
  }
  a <- adc_RADC(mf, mo_coeff = C, frozen = 1L, mo_energy = mf$mo_energy)          # mo_energy given: unchanged
  stopifnot(abs(a$scf_energy - mf$e_tot) < 1e-12)
  Cu <- uh$mo_coeff; Cu[1, , c(5, 6)] <- Cu[1, , c(6, 5)]
  stopifnot(abs(adc_UADC(uh, mo_coeff = Cu)$scf_energy - uh$e_tot) < 1e-12)
  au <- adc_UADC(uh, mo_coeff = Cu, frozen = list(1L, 1L))
  stopifnot(abs(au$scf_energy - uh$e_tot) > 1e-4)
  a2 <- tryCatch(adc_ADC2FNO(mf, mo_coeff = C, frozen = 1L), error = function(e) e)
  cat("   ADC2FNO with frozen+mo_coeff:", if (inherits(a2, "error")) conditionMessage(a2) else a2$scf_energy, "\n")
  b <- adc_RADC(mf); r <- b$kernel_gs(); stopifnot(abs(r[[1]] - b$e_corr) < 1e-14, b$e_corr < 0,
                                                    !reticulate::py_has_attr(b, "e_tot"))
}
tests[["e_1b :: agf2"]] <- function() {
  for (f in list(agf2_AGF2, agf2_RAGF2)) stopifnot(abs(f(mf)$e_1b - mf$e_tot) < 1e-12)
  stopifnot(abs(agf2_UAGF2(uh)$e_1b - uh$e_tot) < 1e-12)
  g <- agf2_AGF2(mf); quiet(g$kernel())
  stopifnot(abs(g$e_tot - (g$e_1b + g$e_2b)) < 1e-12, abs(g$e_1b - mf$e_tot) > 1e-6)
}
tests[["delta_emp2 :: cc_FNOCCSD"]] <- function() {
  big <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 0)
  m <- scf_RHF(big); quiet(m$kernel())
  a <- cc_FNOCCSD(m, thresh = 1e-3); d0 <- a$delta_emp2
  stopifnot(d0 < 0)
  e_full <- mp_MP2(m)$kernel()[[1]]
  no <- reticulate::py_get_attr(a, "mo_coeff"); fr <- a$frozen
  e_no <- mp_MP2(m, frozen = fr, mo_coeff = no)$kernel()[[1]]
  stopifnot(abs(d0 - (e_full - e_no)) < 1e-10)                       # full MP2 - truncated MP2
  quiet(a$kernel()); stopifnot(abs(a$delta_emp2 - d0) < 1e-14, abs(a$e_tot - (a$e_hf + a$e_corr)) < 1e-12)
  b <- cc_FNOCCSD(m, thresh = 1e-10); stopifnot(is.null(b$frozen), abs(b$delta_emp2) < 1e-7)   # no truncation
}
tests[["ac_pade_step_ratio :: gw_GW"]] <- function() {
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
  k <- dft_RKS(h2, xc = "pbe"); quiet(k$kernel())
  g <- gw_GW(k, freq_int = "ac"); stopifnot(abs(g$ac_pade_step_ratio - 2 / 3) < 1e-15)
  g$ac <- "pade"; quiet(g$kernel()); e1 <- g$mo_energy
  g2 <- gw_GW(k, freq_int = "ac"); g2$ac <- "pade"; g2$ac_pade_step_ratio <- 0.9; quiet(g2$kernel())
  stopifnot(max(abs(g2$mo_energy - e1)) > 1e-8)                     # it is used with ac = "pade"
  ks <- scf_smearing(dft_RKS(h2, xc = "pbe"), sigma = 0.01); quiet(ks$kernel())
  g3 <- gw_GW(ks, freq_int = "ac"); g3$ac <- "pade"; quiet(g3$kernel())
  stopifnot(abs(g3$ac_pade_step_ratio - 5 / 6) < 1e-15)
}

n_fail <- 0L
for (nm in names(tests)) {
  t0 <- Sys.time()
  res <- tryCatch({ tests[[nm]](); "PASS" }, error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") n_fail <- n_fail + 1L
  cat(sprintf("%-40s %s (%.1f s)\n", nm, res, as.numeric(Sys.time() - t0, units = "secs")))
}
cat(sprintf("%d tests, %d failed\n", length(tests), n_fail))
if (n_fail > 0) quit(status = 1)
