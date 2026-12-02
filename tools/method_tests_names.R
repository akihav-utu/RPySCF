# Runs every test in TESTS of method_docs_names.py (RPySCF method help summaries).
# Usage: Rscript method_tests_names.R   (needs RPySCF and PySCF 2.15.0)
suppressPackageStartupMessages(library(RPySCF))
tests <- list()
tests[["Gradients"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
chk <- function(obj, cls) {
  g <- obj$Gradients(); stopifnot(inherits(g, cls), inherits(obj$nuc_grad_method(), cls))
  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(colSums(x))) < 1e-5)
}
chk(cc_CCSD(mf)$run(), "pyscf.grad.ccsd.Gradients")
chk(cc_UCCSD(umf)$run(), "pyscf.grad.uccsd.Gradients")
chk(ci_UCISD(umf)$run(), "pyscf.grad.ucisd.Gradients")
chk(mp_MP2(mf)$run(), "pyscf.grad.mp2.Gradients")
)---"
tests[["Gradients :: GCISD fails"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
o <- ci_GCISD(mf)$run()
for (g in list(o$nuc_grad_method(), o$Gradients())) {
  stopifnot(inherits(g, "pyscf.grad.cisd.Gradients"), nchar(errmsg(g$kernel())) > 0)
}
)---"
tests[["Gradients :: not implemented"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
for (o in list(tdscf_TDGHF(scf_GHF(mol)$run()), tdscf_TDGKS(dft_GKS(mol)$run())))
  stopifnot(grepl("NotImplementedError", errmsg(o$Gradients())))
)---"
tests[["Gradients :: QMMM"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, -0.5)
g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()
mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q)$run()
for (g in list(mfq$nuc_grad_method(), mfq$Gradients())) {
  stopifnot(any(grepl("QMMM", class(g))), inherits(g, "pyscf.grad.rhf.Gradients"))
  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - g0)) > 1e-4)
}
)---"
tests[["Gradients :: ROMP2 fails"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(charge = 1, spin = 1); o <- mp_ROMP2(scf_ROHF(mol)$run())$run()
g <- o$Gradients(); stopifnot(inherits(g, "pyscf.grad.ump2.Gradients"), nchar(errmsg(g$kernel())) > 0)
stopifnot(grepl("NotImplementedError", errmsg(o$nuc_grad_method())))
)---"
tests[["Gradients :: state average"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
mc <- mcscf_CASSCF(mf, 4, 4)$state_average_(c(0.5, 0.5))$run()
stopifnot(inherits(mc, "pyscf.mcscf.addons.StateAverageMCSCF"))
for (g in list(mc$nuc_grad_method(), mc$Gradients())) {
  stopifnot(inherits(g, "pyscf.grad.sacasscf.Gradients"))
  x0 <- g$kernel(state = 0L); x1 <- g$kernel(state = 1L)
  stopifnot(is.matrix(x0), all(dim(x0) == 3), max(abs(x0 - x1)) > 1e-4)
}
)---"
tests[["Gradients :: TDDFT"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
tdh <- tdscf_TDHF(mf)$run(); g <- tdh$Gradients()
stopifnot(inherits(g, "pyscf.grad.tdrhf.Gradients"))
x1 <- g$kernel(); x2 <- g$kernel(state = 2L)
stopifnot(is.matrix(x1), all(dim(x1) == 3), max(abs(x1 - x2)) > 1e-4)
tk <- tdscf_TDDFT(dft_RKS(mol)$run())$run(); gk <- tk$Gradients()
stopifnot(inherits(gk, "pyscf.grad.tdrks.Gradients"), all(dim(gk$kernel()) == 3))
tdf <- tdscf_TDA(scf_RHF(mol)$density_fit()$run())$run()
stopifnot(grepl("NotImplementedError", errmsg(tdf$Gradients())), grepl("NotImplementedError", errmsg(tdf$nuc_grad_method())))
)---"
tests[["ao2mo"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
eris <- cc_CCSD(mf)$ao2mo()
stopifnot(identical(dim(eris$ovov), c(5L, 2L, 5L, 2L)), identical(dim(eris$oooo), rep(5L, 4)), all(dim(eris$fock) == 7))
eris <- cc_CCSD(mf, frozen = 1)$ao2mo()
stopifnot(identical(dim(eris$ovov), c(4L, 2L, 4L, 2L)), ncol(eris$mo_coeff) == 6)
mo <- mf$mo_coeff; mo[, c(5, 6)] <- mo[, c(6, 5)]
e1 <- mp_MP2(mf)$ao2mo(); e2 <- mp_MP2(mf)$ao2mo(mo)
stopifnot(!is.null(e1$ovov), max(abs(e2$mo_coeff - mo)) < 1e-12, max(abs(e1$ovov - e2$ovov)) > 1e-3)
eu <- cc_UCCSD(umf)$ao2mo(); stopifnot(!is.null(eu$OVOV), !is.null(eu$ovOV))
eg <- cc_GCCSD(mf)$ao2mo(); stopifnot(identical(dim(eg$oovv), c(10L, 10L, 4L, 4L)))
et <- cc_RCCSDT(mf)$ao2mo(); stopifnot(identical(dim(et$pppp), rep(7L, 4)), !is.null(et$fock))
)---"
tests[["ao2mo :: DF"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); C <- mf$mo_coeff
dfo <- df_DF(mol); m <- dfo$ao2mo(C)
stopifnot(is.matrix(m), all(dim(m) == 28), max(abs(m - t(m))) < 1e-10)
exact <- pyscf_import("ao2mo")$kernel(mol, C)
stopifnot(max(abs(m - exact)) < 0.05)
m4 <- dfo$ao2mo(list(C, C, C, C), compact = FALSE)
stopifnot(all(dim(m4) == 49))
)---"
tests[["ao2mo :: DFCASSCF"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
np <- reticulate::import("numpy", convert = TRUE)
mc <- mcscf_DFCASSCF(mf, 4, 4); e <- mc$ao2mo()
stopifnot(inherits(e$ppaa, "h5py._hl.dataset.Dataset"))
stopifnot(identical(dim(np$asarray(e$ppaa)), c(7L, 7L, 4L, 4L)), identical(dim(np$asarray(e$papa)), c(7L, 4L, 7L, 4L)),
          all(dim(e$vhf_c) == 7), identical(dim(e$j_pc), c(7L, 3L)), identical(dim(e$k_pc), c(7L, 3L)))
mo <- mf$mo_coeff; mo[, c(2, 7)] <- mo[, c(7, 2)]
e2 <- mc$ao2mo(mo); stopifnot(max(abs(e2$vhf_c - e$vhf_c)) > 1e-3)
)---"
tests[["ao2mo :: not implemented"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
stopifnot(grepl("NotImplementedError", errmsg(df_DF4C(mol)$ao2mo(mf$mo_coeff))))
)---"
tests[["density_fit"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
mymp <- mp_MP2(mf)$run(); d <- mymp$density_fit()
stopifnot(inherits(d, "pyscf.mp.dfmp2.DFRMP2"), !same_obj(d, mymp), !reticulate::py_has_attr(mymp, "with_df"))
d$run(); stopifnot(abs(d$e_corr - mymp$e_corr) < 2e-3)
mycc <- cc_CCSD(mf); d <- mycc$density_fit(auxbasis = "weigend")
stopifnot(inherits(d, "pyscf.cc.dfccsd.RCCSD"), d$with_df$auxbasis == "weigend", !same_obj(d, mycc))
ucc <- cc_UCCSD(scf_UHF(mol)$run()); d <- ucc$density_fit()
stopifnot(inherits(d, "pyscf.cc.dfuccsd.UCCSD"))
mc <- mcscf_CASCI(mf, 4, 4); d <- mc$density_fit()
stopifnot(any(grepl("DFCASCI", class(d))), !same_obj(d, mc), !any(grepl("DFCASCI", class(mc))))
ag <- agf2_AGF2(mf); d <- ag$density_fit()
stopifnot(inherits(d, "pyscf.agf2.dfragf2.DFRAGF2"), !same_obj(d, ag))
)---"
tests[["density_fit :: ADC"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
a <- adc_ADC(mf)
stopifnot(grepl("with_df", errmsg(a$density_fit())))
r <- a$density_fit(auxbasis = "weigend")
stopifnot(same_obj(r, a), a$with_df$auxbasis == "weigend", inherits(a$with_df, "pyscf.df.df.DF"))
mfd <- scf_RHF(mol)$density_fit()$run(); a2 <- adc_ADC(mfd); r2 <- a2$density_fit()
stopifnot(same_obj(r2, a2), identical(a2$with_df$auxbasis, mfd$with_df$auxbasis))
ua <- adc_ADC(scf_UHF(mol)$run()); stopifnot(inherits(ua, "pyscf.adc.uadc.UADC"))
r3 <- ua$density_fit(auxbasis = "weigend"); stopifnot(same_obj(r3, ua), ua$with_df$auxbasis == "weigend")
)---"
tests[["density_fit :: DF-CAS"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
for (mc in list(mcscf_DFCASCI(mf, 4, 4), mcscf_DFCASSCF(mf, 4, 4))) {
  aux0 <- mc$with_df$auxbasis
  stopifnot(same_obj(mc$density_fit(), mc))
  d <- mc$density_fit(auxbasis = "weigend")
  stopifnot(!same_obj(d, mc), d$with_df$auxbasis == "weigend", identical(mc$with_df$auxbasis, aux0))
}
)---"
tests[["density_fit :: not implemented"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
for (o in list(cc_GCCSD(mf), cc_QCISD(mf), cc_RCCSDT(mf), cc_UCCSDT(umf), ci_CISD(mf), ci_GCISD(mf), ci_UCISD(umf)))
  stopifnot(grepl("NotImplementedError", errmsg(o$density_fit())))
)---"
tests[["density_fit :: SCF"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)
d <- mf$density_fit()
stopifnot(!same_obj(d, mf), any(grepl("_DFHF", class(d))), !reticulate::py_has_attr(mf, "with_df"))
d$run(); mf$run(); stopifnot(abs(d$e_tot - mf$e_tot) < 1e-3)
d2 <- mf$density_fit(auxbasis = "weigend", only_dfj = TRUE)
stopifnot(d2$with_df$auxbasis == "weigend", isTRUE(d2$only_dfj))
ks <- dft_UKS(mol); d3 <- ks$density_fit()
stopifnot(any(grepl("_DFHF", class(d3))), inherits(d3, "pyscf.dft.uks.UKS"), !reticulate::py_has_attr(ks, "with_df"))
)---"
tests[["dump_chk"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

chk <- pyscf_import("lib.chkfile")
mol <- h2o(); mf <- scf_RHF(mol)$run()
mycc <- cc_CCSD(mf)$run(); f <- tempfile(fileext = ".h5"); mycc$chkfile <- f
r <- mycc$dump_chk(); d <- chk$load(f, "ccsd")
stopifnot(is.null(r), abs(d$e_corr - mycc$e_corr) < 1e-12, identical(dim(d$t2), dim(mycc$t2)), d$frozen == 0)
mycc$chkfile <- NULL; stopifnot(same_obj(mycc$dump_chk(), mycc))
myci <- ci_CISD(mf)$run(); f2 <- tempfile(fileext = ".h5"); myci$chkfile <- f2
r <- myci$dump_chk(); d <- chk$load(f2, "cisd")
stopifnot(is.null(r), abs(d$e_corr - myci$e_corr) < 1e-12, length(d$ci) == length(myci$ci))
myci$chkfile <- NULL; stopifnot(same_obj(myci$dump_chk(), myci))
)---"
tests[["dump_chk :: AGF2"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
for (ag in list(agf2_AGF2(mf), agf2_AGF2(scf_UHF(mol)$run()))) {
  ag$max_cycle <- 2L; ag$run(); f <- tempfile(fileext = ".h5")
  r <- ag$dump_chk(chkfile = f); h5 <- reticulate::import("h5py")$File(f, "r"); keys <- unlist(reticulate::import_builtins()$list(h5[["agf2"]]$keys())); h5$close()
  stopifnot(same_obj(r, ag), any(c("gf", "gfa") %in% keys), any(c("se", "sea") %in% keys), all(c("mo_coeff", "mo_energy", "mo_occ") %in% keys))
  ag$chkfile <- NULL; stopifnot(same_obj(ag$dump_chk(), ag))
}
)---"
tests[["dump_chk :: high-order CC"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

chk <- pyscf_import("lib.chkfile")
mol <- h2o(); mf <- scf_RHF(mol)$run()
for (o in list(cc_RCCSDT(mf), cc_UCCSDT(scf_UHF(mol)$run()))) {
  o$run(); f <- tempfile(fileext = ".h5"); o$chkfile <- f
  r <- o$dump_chk(); stopifnot(same_obj(r, o), file.exists(f))
  h5 <- reticulate::import("h5py")$File(f, "r"); keys <- unlist(reticulate::import_builtins()$list(h5$keys())); h5$close()
  key <- keys[grepl("ccsdt", keys)][1]; d <- chk$load(f, key)
  stopifnot(abs(d$e_corr - o$e_corr) < 1e-12, !is.null(d$tamps), d$frozen == 0)
  o$chkfile <- NULL; stopifnot(same_obj(o$dump_chk(), o))
}
)---"
tests[["dump_flags"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

log <- tempfile(fileext = ".log"); mol <- h2o(4, log)
mf <- scf_RHF(mol)$run()
mycc <- cc_CCSD(mf); n0 <- length(readLines(log)); r <- mycc$dump_flags(); l <- new_lines(log, n0)
stopifnot(same_obj(r, mycc), any(grepl("CCSD nocc = 5, nmo = 7", l, fixed = TRUE)), any(grepl("max_memory", l)))
mymp <- mp_MP2(mf); n0 <- length(readLines(log)); r <- mymp$dump_flags(); l <- new_lines(log, n0)
stopifnot(same_obj(r, mymp), any(grepl("nocc = 5, nmo = 7", l, fixed = TRUE)))
mc <- mcscf_CASSCF(mf, 4, 4); n0 <- length(readLines(log)); r <- mc$dump_flags(); l <- new_lines(log, n0)
stopifnot(same_obj(r, mc), any(grepl("CAS (2e+2e, 4o)", l, fixed = TRUE)), any(grepl("conv_tol", l)))
g <- mf$nuc_grad_method(); n0 <- length(readLines(log)); r <- g$dump_flags(); l <- new_lines(log, n0)
stopifnot(same_obj(r, g), any(grepl("unit = Eh/Bohr", l, fixed = TRUE)))
dfo <- df_DF(mol); n0 <- length(readLines(log)); r <- dfo$dump_flags(); l <- new_lines(log, n0)
stopifnot(same_obj(r, dfo), any(grepl("auxbasis", l)))
# verbose 3: nothing is written
log3 <- tempfile(fileext = ".log"); mf3 <- scf_RHF(h2o(3, log3))$run()
cc3 <- cc_CCSD(mf3); n0 <- length(readLines(log3)); cc3$dump_flags()
stopifnot(length(new_lines(log3, n0)) == 0)
)---"
tests[["dump_flags :: returns NULL"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

log <- tempfile(fileext = ".log"); mol <- h2o(4, log)
mf <- scf_RHF(mol)$run()
td <- tdscf_TDA(mf); n0 <- length(readLines(log)); r <- td$dump_flags(); l <- new_lines(log, n0)
stopifnot(is.null(r), any(grepl("nstates = 3 singlet", l, fixed = TRUE)))
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5]); n0 <- length(readLines(log)); r <- lb$dump_flags(); l <- new_lines(log, n0)
stopifnot(is.null(r), any(grepl("conv_tol_grad", l, fixed = TRUE)))
mc <- mcscf_CASCI(mf, 4, 4)$run(); nv <- mrpt_NEVPT(mc)
n0 <- length(readLines(log)); r <- nv$dump_flags(); l <- new_lines(log, n0)
stopifnot(is.null(r), any(grepl("NEVPT2 (2e+2e, 4o)", l, fixed = TRUE)))
umc <- mcscf_UCASSCF(scf_UHF(mol)$run(), 4, 4); n0 <- length(readLines(log)); r <- umc$dump_flags(); l <- new_lines(log, n0)
stopifnot(is.null(r), any(grepl("UHF-CASSCF flags", l, fixed = TRUE)))
log3 <- tempfile(fileext = ".log"); mf3 <- scf_RHF(h2o(3, log3))$run()
td3 <- tdscf_TDA(mf3); n0 <- length(readLines(log3)); td3$dump_flags()
stopifnot(length(new_lines(log3, n0)) == 0)
)---"
tests[["energy_nuc"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); e <- mol$energy_nuc()
stopifnot(is.numeric(mf$energy_nuc()), length(mf$energy_nuc()) == 1, abs(mf$energy_nuc() - e) < 1e-12, abs(e - 9.1882) < 1e-3)
stopifnot(abs(dft_UKS(mol)$energy_nuc() - e) < 1e-12, abs(mcscf_CASCI(mf, 4, 4)$energy_nuc() - e) < 1e-12,
          abs(agf2_AGF2(mf)$energy_nuc() - e) < 1e-12, abs(scf_DHF(mol)$energy_nuc() - e) < 1e-12)
)---"
tests[["get_e_hf"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
stopifnot(abs(cc_CCSD(mf)$get_e_hf() - mf$e_tot) < 1e-10, abs(mp_MP2(mf)$get_e_hf() - mf$e_tot) < 1e-10,
          abs(ci_UCISD(umf)$get_e_hf() - umf$e_tot) < 1e-10)
mo <- mf$mo_coeff; mo[, c(5, 6)] <- mo[, c(6, 5)]
e <- mp_MP2(mf)$get_e_hf(mo_coeff = mo)
ref <- mf$energy_tot(dm = mf$make_rdm1(mo, mf$mo_occ))
stopifnot(abs(e - ref) < 1e-10, e > mf$e_tot + 0.1)
)---"
tests[["get_hcore"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); h0 <- mf$get_hcore()
stopifnot(is.matrix(h0), all(dim(h0) == 7))
stopifnot(max(abs(h0 - (mol$intor("int1e_kin") + mol$intor("int1e_nuc")))) < 1e-12)
mc <- mcscf_CASCI(mf, 4, 4); stopifnot(max(abs(mc$get_hcore() - h0)) < 1e-12)
mc2 <- mcscf_CASSCF(mf, 4, 4); stopifnot(max(abs(mc2$get_hcore() - h0)) < 1e-12)
nv <- mrpt_NEVPT(mc$run()); stopifnot(max(abs(nv$get_hcore() - h0)) < 1e-12)
)---"
tests[["get_hcore :: DHF"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n <- 2 * mol$nao_2c()
for (o in list(scf_DHF(mol), dft_DKS(mol))) {
  h <- o$get_hcore()
  stopifnot(is.complex(h), all(dim(h) == n), max(Mod(h - Conj(t(h)))) < 1e-10)
}
)---"
tests[["get_hcore :: DHF gradient"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n <- 2 * mol$nao_2c()
g <- grad_DHF(scf_DHF(mol)$run()); h <- g$get_hcore()
stopifnot(is.complex(h), identical(dim(h), as.integer(c(3, n, n))))
)---"
tests[["get_hcore :: QMMM"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, -0.5)
h0 <- scf_RHF(mol)$get_hcore()
mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q); h <- mfq$get_hcore()
R <- mfq$mm_mol$atom_coords()
v <- mol$intor("int1e_grids", hermi = 1L, grids = R)
ref <- h0 - q[1] * v[1, , ] - q[2] * v[2, , ]
stopifnot(is.matrix(h), max(abs(h - ref)) < 1e-10, max(abs(h - h0)) > 1e-3)
mfg <- qmmm_mm_charge(scf_RHF(mol), coords, q, radii = c(0.5, 0.5)); hg <- mfg$get_hcore()
stopifnot(mfg$mm_mol$charge_model == "gaussian", max(abs(hg - h)) > 1e-8, max(abs(hg - h0)) > 1e-3)
)---"
tests[["get_hcore :: UCASCI"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); umf <- scf_UHF(mol)$run(); h0 <- umf$get_hcore()
for (mc in list(mcscf_UCASCI(umf, 4, 4), mcscf_UCASSCF(umf, 4, 4))) {
  h <- mc$get_hcore()
  stopifnot(is.list(h), length(h) == 2, max(abs(h[[1]] - h0)) < 1e-12, max(abs(h[[2]] - h0)) < 1e-12)
}
)---"
tests[["get_hcore :: X2C"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n <- mol$nao_2c()
for (o in list(x2c_UHF(mol), x2c_UKS(mol))) {
  h <- o$get_hcore()
  stopifnot(is.complex(h), all(dim(h) == n), max(Mod(h - o$with_x2c$get_hcore())) < 1e-12)
}
stopifnot(grepl("zquatev", errmsg(x2c_RHF(mol))))
)---"
tests[["get_nmo"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
for (o in list(cc_CCSD(mf), mp_MP2(mf), ci_CISD(mf))) { n <- o$get_nmo(); stopifnot(is.numeric(n), length(n) == 1, n == 7) }
stopifnot(cc_CCSD(mf, frozen = 1)$get_nmo() == 6, mp_MP2(mf, frozen = list(0L, 6L))$get_nmo() == 5, cc_GCCSD(mf)$get_nmo() == 14)
)---"
tests[["get_nmo :: unrestricted"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(charge = 1, spin = 1); umf <- scf_UHF(mol)$run()
for (o in list(cc_UCCSD(umf), mp_UMP2(umf), ci_UCISD(umf), mp_ROMP2(scf_ROHF(mol)$run()))) {
  n <- o$get_nmo(); stopifnot(is.list(n), length(n) == 2, n[[1]] == 7, n[[2]] == 7)
}
n <- cc_UCCSD(umf, frozen = 1)$get_nmo(); stopifnot(n[[1]] == 6, n[[2]] == 6)
)---"
tests[["get_nocc"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
for (o in list(cc_CCSD(mf), mp_MP2(mf), ci_CISD(mf))) { n <- o$get_nocc(); stopifnot(is.numeric(n), length(n) == 1, n == 5) }
stopifnot(cc_CCSD(mf, frozen = 1)$get_nocc() == 4, mp_MP2(mf, frozen = list(0L, 6L))$get_nocc() == 4, cc_GCCSD(mf)$get_nocc() == 10)
)---"
tests[["get_nocc :: unrestricted"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(charge = 1, spin = 1); umf <- scf_UHF(mol)$run()
for (o in list(cc_UCCSD(umf), mp_UMP2(umf), ci_UCISD(umf), mp_ROMP2(scf_ROHF(mol)$run()))) {
  n <- o$get_nocc(); stopifnot(is.list(n), length(n) == 2, n[[1]] == 5, n[[2]] == 4)
}
n <- cc_UCCSD(umf, frozen = 1)$get_nocc(); stopifnot(n[[1]] == 4, n[[2]] == 3)
)---"
tests[["get_ovlp"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); ref <- -mol$intor("int1e_ipovlp", comp = 3L)
for (mf in list(scf_RHF(mol)$run(), dft_UKS(mol)$run())) {
  s <- mf$nuc_grad_method()$get_ovlp()
  stopifnot(identical(dim(s), c(3L, 7L, 7L)), max(abs(s - ref)) < 1e-12)
}
)---"
tests[["get_ovlp :: DHF"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n2 <- mol$nao_2c(); L <- 1:n2; S <- (n2 + 1):(2 * n2)
for (o in list(scf_DHF(mol), dft_DKS(mol))) {
  s <- o$get_ovlp()
  stopifnot(is.complex(s), all(dim(s) == 2 * n2), max(Mod(s[L, S])) == 0, max(Mod(s[S, L])) == 0,
            max(Mod(s[L, L] - mol$intor("int1e_ovlp_spinor"))) < 1e-12)
  c2 <- pyscf_import("lib")$param$LIGHT_SPEED^2
  stopifnot(max(Mod(s[S, S] - mol$intor("int1e_kin_spinor") / (2 * c2))) < 1e-12)
}
)---"
tests[["get_ovlp :: DHF gradient"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n <- 2 * mol$nao_2c()
g <- grad_DHF(scf_DHF(mol)$run()); s <- g$get_ovlp()
stopifnot(is.complex(s), identical(dim(s), as.integer(c(3, n, n))))
)---"
tests[["get_ovlp :: X2C"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); n <- mol$nao_2c(); ref <- mol$intor_symmetric("int1e_ovlp_spinor")
for (o in list(x2c_UHF(mol), x2c_UKS(mol))) {
  s <- o$get_ovlp(); stopifnot(is.complex(s), all(dim(s) == n), max(Mod(s - ref)) < 1e-12)
}
)---"
tests[["nuc_grad_method"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
chk <- function(obj, cls) {
  g <- obj$nuc_grad_method(); stopifnot(inherits(g, cls))
  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(colSums(x))) < 1e-5)
  stopifnot(inherits(obj$Gradients(), cls))
  x
}
chk(cc_CCSD(mf)$run(), "pyscf.grad.ccsd.Gradients")
chk(mp_MP2(mf)$run(), "pyscf.grad.mp2.Gradients")
chk(mp_UMP2(umf)$run(), "pyscf.grad.ump2.Gradients")
chk(mcscf_CASSCF(mf, 4, 4)$run(), "pyscf.grad.casscf.Gradients")
chk(mcscf_CASCI(mf, 4, 4)$run(), "pyscf.grad.casci.Gradients")
chk(ci_CISD(mf)$run(), "pyscf.grad.cisd.Gradients")
)---"
tests[["nuc_grad_method :: GCISD fails"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
o <- ci_GCISD(mf)$run()
for (g in list(o$nuc_grad_method(), o$Gradients())) {
  stopifnot(inherits(g, "pyscf.grad.cisd.Gradients"), nchar(errmsg(g$kernel())) > 0)
}
)---"
tests[["nuc_grad_method :: not implemented"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
gmf <- scf_GHF(mol)$run(); rmf <- scf_ROHF(mol)$run()
objs <- list(cc_GCCSD(mf), cc_QCISD(mf), cc_RCCSDT(mf), cc_UCCSDT(umf), mcscf_DFCASCI(mf, 4, 4),
             mcscf_UCASSCF(umf, 4, 4), mp_GMP2(mf), mp_ROMP2(rmf), tdscf_TDGHF(gmf), tdscf_TDGKS(dft_GKS(mol)$run()))
for (o in objs) stopifnot(grepl("NotImplementedError", errmsg(o$nuc_grad_method())))
)---"
tests[["nuc_grad_method :: QMMM"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, -0.5)
g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()
mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q)$run()
for (g in list(mfq$nuc_grad_method(), mfq$Gradients())) {
  stopifnot(any(grepl("QMMM", class(g))), inherits(g, "pyscf.grad.rhf.Gradients"))
  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - g0)) > 1e-4)
}
)---"
tests[["nuc_grad_method :: state average"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
mc <- mcscf_CASSCF(mf, 4, 4)$state_average_(c(0.5, 0.5))$run()
stopifnot(inherits(mc, "pyscf.mcscf.addons.StateAverageMCSCF"))
for (g in list(mc$nuc_grad_method(), mc$Gradients())) {
  stopifnot(inherits(g, "pyscf.grad.sacasscf.Gradients"))
  x0 <- g$kernel(state = 0L); x1 <- g$kernel(state = 1L)
  stopifnot(is.matrix(x0), all(dim(x0) == 3), max(abs(x0 - x1)) > 1e-4)
}
)---"
tests[["nuc_grad_method :: solvent"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()
for (mf in list(solvent_PCM(scf_RHF(mol))$run(), dft_RKS(mol)$PCM()$run())) {
  g <- mf$nuc_grad_method(); stopifnot(any(grepl("Solvent", class(g))))
  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - g0)) > 1e-5)
}
smd <- solvent_SMD(scf_RHF(mol)); m <- errmsg(smd$run())
if (nchar(m) > 0) stopifnot(grepl("SMD module is not available", m)) else stopifnot(all(dim(smd$nuc_grad_method()$kernel()) == 3))
)---"
tests[["nuc_grad_method :: TDDFT"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run()
td <- tdscf_TDA(mf)$run()
g <- td$nuc_grad_method(); stopifnot(inherits(g, "pyscf.grad.tdrhf.Gradients"), inherits(td$Gradients(), "pyscf.grad.tdrhf.Gradients"))
x1 <- g$kernel(); x1b <- g$kernel(state = 1L); x2 <- g$kernel(state = 2L)
stopifnot(is.matrix(x1), all(dim(x1) == 3), max(abs(x1 - x1b)) < 1e-8, max(abs(x1 - x2)) > 1e-4)
tu <- tdscf_TDDFT(dft_UKS(mol)$run())$run(); gu <- tu$nuc_grad_method()
stopifnot(inherits(gu, "pyscf.grad.tduks.Gradients"), all(dim(gu$kernel()) == 3))
tdf <- tdscf_TDA(scf_RHF(mol)$density_fit()$run())$run()
stopifnot(grepl("NotImplementedError", errmsg(tdf$Gradients())), grepl("NotImplementedError", errmsg(tdf$nuc_grad_method())))
)---"
tests[["set_frozen"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
mycc <- cc_CCSD(mf); r <- mycc$set_frozen(); stopifnot(same_obj(r, mycc), mycc$frozen == 1, mycc$get_nmo() == 6)
g <- cc_GCCSD(mf); g$set_frozen(); stopifnot(g$frozen == 2)
td <- tdscf_TDA(mf); stopifnot(same_obj(td$set_frozen(), td), td$frozen == 1)
m <- mp_MP2(mf); m$set_frozen(method = "window", window = c(-5, 5))
stopifnot(identical(as.integer(unlist(m$frozen)), 0L))
u <- mp_UMP2(umf); u$set_frozen(method = "window", window = c(-5, 0.7))
fr <- u$frozen; stopifnot(is.list(fr), length(fr) == 2)
e <- umf$mo_energy; stopifnot(identical(as.integer(unlist(fr[[1]])), as.integer(which(e[1, ] < -5 | e[1, ] > 0.7) - 1)))
)---"
tests[["sfx2c1e"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), mcscf_UCASCI(umf, 4, 4), mcscf_CASSCF(mf, 4, 4))) {
  r <- mc[[m]]()
  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), isTRUE(mc[["_scf"]]$converged),
            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)
}
stopifnot(!any(grepl("SFX2C1E", class(mf))))
)---"
tests[["sfx2c1e :: not implemented"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
stopifnot(grepl("NotImplementedError", errmsg(scf_DHF(mol)$sfx2c1e())), grepl("NotImplementedError", errmsg(x2c_UHF(mol)$sfx2c1e())),
          grepl("NotImplementedError", errmsg(x2c_UKS(mol)$sfx2c1e())))
)---"
tests[["to_gpu"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
for (o in list(x2c_UKS(mol), tdscf_TDGHF(scf_GHF(mol)$run()), tdscf_TDGKS(dft_GKS(mol)$run())))
  stopifnot(grepl("NotImplementedError", errmsg(o$to_gpu())))
)---"
tests[["to_gpu :: Mole"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mm <- qmmm_create_mm_mol(matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE), c(1, -0.5))
stopifnot(inherits(mm, "pyscf.qmmm.mm_mole.Mole"))
has_gpu <- reticulate::py_module_available("gpu4pyscf")
if (!has_gpu) stopifnot(grepl("gpu4pyscf", errmsg(mm$to_gpu())))
)---"
tests[["x2c"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), mcscf_UCASCI(umf, 4, 4), mcscf_CASSCF(mf, 4, 4))) {
  r <- mc[[m]]()
  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), isTRUE(mc[["_scf"]]$converged),
            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)
}
stopifnot(!any(grepl("SFX2C1E", class(mf))))
)---"
tests[["x2c1e"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()
for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), mcscf_UCASCI(umf, 4, 4), mcscf_CASSCF(mf, 4, 4))) {
  r <- mc[[m]]()
  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), isTRUE(mc[["_scf"]]$converged),
            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)
}
stopifnot(!any(grepl("SFX2C1E", class(mf))))
)---"
tests[["x2c1e :: RDKS"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
if (!reticulate::py_module_available("zquatev")) stopifnot(grepl("zquatev", errmsg(dft_RDKS(mol))), grepl("zquatev", errmsg(x2c_RKS(mol)))) else {
  o <- dft_RDKS(mol); o$xc <- "PBE"; x <- o$x2c(); stopifnot(inherits(x, "pyscf.x2c.dft.RKS"), !same_obj(x, o), x$xc == "PBE")
}
)---"
tests[["x2c1e :: X2C"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
for (o in list(x2c_UHF(mol), x2c_UKS(mol))) stopifnot(same_obj(o$x2c(), o), same_obj(o$x2c1e(), o))
)---"
tests[["x2c :: RDKS"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
if (!reticulate::py_module_available("zquatev")) stopifnot(grepl("zquatev", errmsg(dft_RDKS(mol))), grepl("zquatev", errmsg(x2c_RKS(mol)))) else {
  o <- dft_RDKS(mol); o$xc <- "PBE"; x <- o$x2c(); stopifnot(inherits(x, "pyscf.x2c.dft.RKS"), !same_obj(x, o), x$xc == "PBE")
}
)---"
tests[["x2c :: X2C"]] <- r"---(library(RPySCF)
h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)
  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",
        verbose = verbose, output = output, charge = charge, spin = spin)
errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))
same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))
new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else character(0) }

mol <- h2o()
for (o in list(x2c_UHF(mol), x2c_UKS(mol))) stopifnot(same_obj(o$x2c(), o), same_obj(o$x2c1e(), o))
)---"
failed <- 0L
for (k in names(tests)) {
  env <- new.env(parent = globalenv())
  res <- tryCatch({ eval(parse(text = tests[[k]]), envir = env); "PASS" },
                  error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") failed <- failed + 1L
  cat(sprintf("%-40s %s\n", k, res))
}
cat(sprintf("%d tests, %d failed\n", length(tests), failed))
if (failed > 0L) quit(status = 1)
