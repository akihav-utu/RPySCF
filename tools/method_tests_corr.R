# Tests for the RPySCF method summaries in method_docs_corr.py
# (pyscf.adc, mp, ci, agf2, fci, eph; PySCF 2.15.0).
# Run with: Rscript method_tests_corr.R
suppressPackageStartupMessages(library(RPySCF))

tests <- list()

tests[["pyscf.adc.radc.RADC.analyze"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel(nroots = 2))
  r <- adc$analyze()
  stopifnot(is.null(r))
  L <- readLines(log)
  stopifnot(any(grepl("Eigenvector analysis summary", L)), any(grepl("Spectroscopic factors analysis summary", L)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.compute_dyson_mo"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel(nroots = 2))
  x <- adc$compute_dyson_mo()
  stopifnot(is.matrix(x), all(dim(x) == c(mol$nao_nr(), 2)))
  ee <- adc_RADC(mf); ee$method_type <- "ee"
  invisible(ee$kernel(nroots = 1))
  stopifnot(inherits(try(ee$compute_dyson_mo(), silent = TRUE), "try-error"))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.dump_flags_gs"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  r <- adc$dump_flags_gs()
  stopifnot(inherits(r, "pyscf.adc.radc.RADC"))
  L <- readLines(log)
  stopifnot(any(grepl("RADC", L)), any(grepl("max_memory", L)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.ea_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ea_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] > 0), all(dim(r[[4]]) == c(7, 2)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.ee_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ee_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] >= 0), all(dim(r[[4]]) == c(2, 7, 7)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.ip_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ip_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] > 0), all(dim(r[[4]]) == c(7, 2)))
  # first IP of water near 0.30-0.45 Hartree
  stopifnot(r[[1]][1] > 0.25, r[[1]][1] < 0.45)
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.ip_cvs_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel_gs())
  stopifnot(inherits(try(adc$ip_cvs_adc(nroots = 1), silent = TRUE), "try-error"))  # ncvs unset
  adc$ncvs <- 1L
  r <- adc$ip_cvs_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 15), all(dim(r[[4]]) == c(7, 2)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.kernel_gs"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  r <- adc$kernel_gs()
  stopifnot(is.list(r), length(r) == 3, r[[1]] < 0, abs(r[[1]] - adc$e_corr) < 1e-12,
            all(dim(r[[3]][[1]]) == c(5, 5, 2, 2)))
  mp <- mp_MP2(mf); invisible(mp$kernel())
  stopifnot(abs(r[[1]] - mp$e_corr) < 1e-8)   # ADC(2) ground state = MP2
  invisible(TRUE)
}

tests[["pyscf.adc.radc.RADC.make_rdm1"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel(nroots = 2))
  d <- adc$make_rdm1()
  stopifnot(is.list(d), length(d) == 2, all(dim(d[[1]]) == c(7, 7)))
  stopifnot(all(abs(sapply(d, function(m) sum(diag(m))) - 9) < 1e-6))  # IP states: 9 electrons
  da <- adc$make_rdm1(ao_repr = TRUE)
  stopifnot(all(dim(da[[1]]) == c(7, 7)))
  mol2 <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 4, output = tempfile())
  mf2 <- scf_RHF(mol2); invisible(mf2$kernel())
  fno <- adc_ADC2FNO(mf2); invisible(fno$kernel(nroots = 1, nvir_act = 4))
  stopifnot(inherits(try(fno$make_rdm1(), silent = TRUE), "try-error"))
  invisible(TRUE)
}

tests[["pyscf.adc.radc.get_frozen_mask"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  stopifnot(all(adc_RADC(mf)$get_frozen_mask()))
  m <- adc_RADC(mf, frozen = 1)$get_frozen_mask()
  stopifnot(is.logical(m), length(m) == 7, !m[1], all(m[-1]))
  m2 <- adc_RADC(mf, frozen = list(0L, 6L))$get_frozen_mask()
  stopifnot(!m2[1], !m2[7], sum(m2) == 5)
  invisible(TRUE)
}

tests[["pyscf.adc.radc.make_ref_rdm1"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  invisible(adc$kernel_gs())
  d <- adc$make_ref_rdm1()
  stopifnot(is.matrix(d), all(dim(d) == c(7, 7)), abs(sum(diag(d)) - 10) < 1e-8, max(abs(d - t(d))) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.adc.radc_amplitudes.compute_amplitudes"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  eris <- adc$transform_integrals()
  r <- adc$compute_amplitudes(eris)
  stopifnot(is.list(r), length(r) == 3, is.null(adc$t2), all(dim(r[[2]][[1]]) == c(5, 5, 2, 2)), is.matrix(r[[1]][[1]]))
  invisible(TRUE)
}

tests[["pyscf.adc.radc_amplitudes.compute_energy"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  eris <- adc$transform_integrals()
  amp <- adc$compute_amplitudes(eris)
  e <- adc$compute_energy(amp[[2]], eris)
  mp <- mp_MP2(mf); invisible(mp$kernel())
  stopifnot(is.numeric(e), length(e) == 1, abs(e - mp$e_corr) < 1e-8)
  stopifnot(any(grepl("Reference correlation energy", readLines(log))))
  invisible(TRUE)
}

tests[["pyscf.adc.radc_ao2mo.transform_integrals_incore"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  adc <- adc_RADC(mf)
  eris <- adc$transform_integrals()
  stopifnot(all(c("oooo", "ovvo", "oovv", "ovoo", "ovvv") %in% names(eris)))
  stopifnot(all(dim(eris$oooo) == c(5, 5, 5, 5)), all(dim(eris$ovvo) == c(5, 2, 2, 5)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc_fno.RADC2FNO.compute_correction"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  fno <- adc_ADC2FNO(mf)
  fno$make_ss_rdm1(NULL, NULL, if_gs = TRUE)
  fno$make_fno(fno$rdm1_ss, mf, 1e-4, NULL, 4L)
  r <- fno$compute_correction(mf, if_gs = TRUE)
  stopifnot(is.null(r), is.numeric(fno$delta_e_corr), fno$delta_e_corr < 0)
  invisible(TRUE)
}

tests[["pyscf.adc.radc_fno.RADC2FNO.kernel_gs"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  fno <- adc_ADC2FNO(mf)
  r <- fno$kernel_gs(nvir_act = 4)
  stopifnot(is.null(r), all(fno$frozen == 9:12), fno$delta_e_corr < 0, is.numeric(fno$e_corr_can))
  invisible(TRUE)
}

tests[["pyscf.adc.radc_fno.RADC2FNO.make_fno"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  fno <- adc_ADC2FNO(mf)
  fno$make_ss_rdm1(NULL, NULL, if_gs = TRUE)
  r <- fno$make_fno(fno$rdm1_ss, mf, 1e-4, NULL, 4L)
  stopifnot(is.null(r), all(fno$frozen == 9:12), length(fno$mo_energy) == 13, all(dim(fno$mo_coeff) == c(13, 13)))
  invisible(TRUE)
}

tests[["pyscf.adc.radc_fno.RADC2FNO.make_ss_rdm1"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  fno <- adc_ADC2FNO(mf)
  r <- fno$make_ss_rdm1(NULL, NULL, if_gs = TRUE)
  stopifnot(is.null(r), all(dim(fno$rdm1_ss) == c(13, 13)), abs(sum(diag(fno$rdm1_ss)) - 10) < 1e-8, fno$e_corr_can < 0)
  fno2 <- adc_ADC2FNO(mf)
  fno2$make_ss_rdm1(2L, NULL)
  stopifnot(length(fno2$e_can) == 2)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.analyze"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel(nroots = 2))
  stopifnot(is.null(adc$analyze()))
  L <- readLines(log)
  stopifnot(any(grepl("Eigenvector analysis summary", L)), any(grepl("Spectroscopic factors analysis summary", L)))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.compute_dyson_mo"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel(nroots = 2))
  x <- adc$compute_dyson_mo()
  stopifnot(is.list(x), length(x) == 2, all(dim(x[[1]]) == c(11, 2)), all(dim(x[[2]]) == c(11, 2)))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.dump_flags_gs"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  r <- adc$dump_flags_gs()
  stopifnot(inherits(r, "pyscf.adc.uadc.UADC"))
  L <- readLines(log)
  stopifnot(any(grepl("UADC", L)), any(grepl("max_memory", L)))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.ea_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ea_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] >= 0), is.list(r[[4]]), length(r[[4]]) == 2)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.ee_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ee_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] >= 0), is.list(r[[4]]), length(r[[4]]) == 2)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.ip_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel_gs())
  r <- adc$ip_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 0), ncol(r[[2]]) == 2,
            length(r[[3]]) == 2, all(r[[3]] >= 0), is.list(r[[4]]), length(r[[4]]) == 2)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.ip_cvs_adc"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel_gs())
  adc$ncvs <- 1L
  r <- adc$ip_cvs_adc(nroots = 2)
  stopifnot(is.list(r), length(r) == 5, length(r[[1]]) == 2, all(r[[1]] > 15), is.list(r[[4]]))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.kernel_gs"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  r <- adc$kernel_gs()
  mp <- mp_UMP2(mf); invisible(mp$kernel())
  stopifnot(is.list(r), length(r) == 3, abs(r[[1]] - adc$e_corr) < 1e-12, abs(r[[1]] - mp$e_corr) < 1e-8, length(r[[3]][[1]]) == 3)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.make_rdm1"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel(nroots = 2))
  d <- adc$make_rdm1()
  stopifnot(is.list(d), length(d) == 2, length(d[[1]]) == 2, all(dim(d[[1]][[1]]) == c(11, 11)))
  stopifnot(abs(sum(diag(d[[1]][[1]])) + sum(diag(d[[2]][[1]])) - 8) < 1e-6)  # IP of OH: 8 electrons
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.UADC.semi_canonicalize_orbitals"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  f <- matrix(c(-1, 0.1, 0.2, 0.1, -0.5, 0.05, 0.2, 0.05, 0.7), 3)
  r <- adc$semi_canonicalize_orbitals(f, 2L, diag(3))
  stopifnot(is.list(r), length(r) == 4)
  stopifnot(max(abs(sort(r[[2]][1:2]) - sort(eigen(f[1:2, 1:2])$values))) < 1e-12, abs(r[[2]][3] - 0.7) < 1e-12)
  stopifnot(max(abs(r[[4]] - t(r[[1]]) %*% f %*% r[[1]])) < 1e-12, all(abs(r[[3]] - r[[4]][1:2, 3]) < 1e-12))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.get_frozen_mask"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  m0 <- adc_UADC(mf)$get_frozen_mask()
  stopifnot(is.list(m0), length(m0) == 2, all(m0[[1]]), all(m0[[2]]))
  m <- adc_UADC(mf, frozen = list(1L, 1L))$get_frozen_mask()
  stopifnot(!m[[1]][1], !m[[2]][1], sum(m[[1]]) == 10)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc.make_ref_rdm1"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  invisible(adc$kernel_gs())
  d <- adc$make_ref_rdm1()
  stopifnot(is.list(d), length(d) == 2, all(dim(d[[1]]) == c(11, 11)))
  stopifnot(abs(sum(diag(d[[1]])) - 5) < 1e-8, abs(sum(diag(d[[2]])) - 4) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc_amplitudes.compute_amplitudes"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  eris <- adc$transform_integrals()
  r <- adc$compute_amplitudes(eris)
  stopifnot(is.list(r), length(r) == 3, is.null(adc$t2), length(r[[2]][[1]]) == 3)
  invisible(TRUE)
}

tests[["pyscf.adc.uadc_amplitudes.compute_energy"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  eris <- adc$transform_integrals()
  amp <- adc$compute_amplitudes(eris)
  e <- adc$compute_energy(amp[[1]], amp[[2]], eris)
  mp <- mp_UMP2(mf); invisible(mp$kernel())
  stopifnot(is.numeric(e), length(e) == 1, abs(e - mp$e_corr) < 1e-8)
  stopifnot(any(grepl("Reference correlation energy", readLines(log))))
  invisible(TRUE)
}

tests[["pyscf.adc.uadc_ao2mo.transform_integrals_incore"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  adc <- adc_UADC(mf)
  eris <- adc$transform_integrals()
  stopifnot(all(c("oooo", "OOOO", "ovvo", "OVVO", "ovVO") %in% names(eris)))
  stopifnot(all(dim(eris$oooo) == c(5, 5, 5, 5)), all(dim(eris$OOOO) == c(4, 4, 4, 4)))
  invisible(TRUE)
}

tests[["pyscf.agf2.ragf2.RAGF2.get_ea"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- agf2_AGF2(mf); g$conv_tol <- 1e-5
  invisible(g$kernel())
  r <- g$get_ea(g$gf, nroots = 2)
  stopifnot(is.list(r), length(r) == 2, length(r[[1]]) == 2, length(r[[2]]) == 2, length(r[[2]][[1]]) == 7)
  stopifnot(r[[1]][[1]] < r[[1]][[2]], abs(r[[1]][[1]] - g$eaagf2(nroots = 1)[[1]]) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.agf2.ragf2.RAGF2.get_ip"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- agf2_AGF2(mf); g$conv_tol <- 1e-5
  invisible(g$kernel())
  r <- g$get_ip(g$gf, nroots = 3)
  stopifnot(is.list(r), length(r) == 2, length(r[[1]]) == 3, length(r[[2]][[1]]) == 7)
  e <- unlist(r[[1]])
  stopifnot(all(e > 0), !is.unsorted(e), abs(e[1] - g$ipagf2(nroots = 1)[[1]]) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.agf2.ragf2.RAGF2.update_from_chk_"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  chk <- tempfile(fileext = ".chk")
  g <- agf2_AGF2(mf); g$chkfile <- chk; g$conv_tol <- 1e-5
  invisible(g$kernel())
  stopifnot(file.exists(chk))
  e1 <- try(agf2_AGF2(mf)$update(chk), silent = TRUE)
  stopifnot(inherits(e1, "try-error"), grepl("TypeError", e1))
  e2 <- try(agf2_AGF2(mf)$update_from_chk_(chk), silent = TRUE)
  stopifnot(inherits(e2, "try-error"))
  mol2 <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
  u <- agf2_UAGF2(scf_UHF(mol2)$run())
  stopifnot(inherits(try(u$update(chk), silent = TRUE), "try-error"))
  invisible(TRUE)
}

tests[["pyscf.agf2.uagf2.UAGF2.get_ea"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  g <- agf2_UAGF2(mf); g$conv_tol <- 1e-5
  invisible(g$kernel())
  r <- g$get_ea(g$gf, nroots = 3)
  stopifnot(is.list(r), length(r) == 3, length(r[[1]]) == 3, length(r[[2]][[1]]) == 6)
  stopifnot(!is.unsorted(unlist(r[[1]])), all(unlist(r[[3]]) %in% c(0, 1)))
  invisible(TRUE)
}

tests[["pyscf.agf2.uagf2.UAGF2.get_ip"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  g <- agf2_UAGF2(mf); g$conv_tol <- 1e-5
  invisible(g$kernel())
  r <- g$get_ip(g$gf, nroots = 3)
  e <- unlist(r[[1]])
  stopifnot(is.list(r), length(r) == 3, length(e) == 3, all(e > 0), !is.unsorted(e), all(unlist(r[[3]]) %in% c(0, 1)))
  stopifnot(abs(e[1] - g$ipagf2(nroots = 1)[[1]]) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.ci.cisd.CISD.amplitudes_to_cisdvec"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ci <- ci_CISD(mf); invisible(ci$kernel())
  a <- ci$cisdvec_to_amplitudes(ci$ci)
  v <- ci$amplitudes_to_cisdvec(a[[1]], a[[2]], a[[3]])
  stopifnot(length(v) == length(ci$ci), max(abs(v - ci$ci)) < 1e-14)
  invisible(TRUE)
}

tests[["pyscf.ci.cisd.CISD.cisd"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ci <- ci_CISD(mf)
  r <- ci$cisd()
  stopifnot(is.list(r), length(r) == 2, r[[1]] < 0, isTRUE(ci$converged), abs(r[[1]] - ci$e_corr) < 1e-12,
            max(abs(r[[2]] - ci$ci)) < 1e-14, abs(ci$e_hf - mf$e_tot) < 1e-8)
  mol2 <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
  u <- ci_UCISD(scf_UHF(mol2)$run()); ru <- u$cisd()
  stopifnot(isTRUE(u$converged), abs(ru[[1]] - u$e_corr) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.ci.cisd.CISD.cisdvec_to_amplitudes"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ci <- ci_CISD(mf); invisible(ci$kernel())
  a <- ci$cisdvec_to_amplitudes(ci$ci)
  stopifnot(is.list(a), length(a) == 3, length(a[[1]]) == 1, all(dim(a[[2]]) == c(5, 2)), all(dim(a[[3]]) == c(5, 5, 2, 2)))
  stopifnot(abs(a[[1]] - ci$ci[1]) < 1e-14)
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.GCISD.amplitudes_to_cisdvec"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  a <- g$cisdvec_to_amplitudes(g$ci)
  v <- g$amplitudes_to_cisdvec(a[[1]], a[[2]], a[[3]])
  stopifnot(length(v) == length(g$ci), max(abs(v - g$ci)) < 1e-14)
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.GCISD.cisdvec_to_amplitudes"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  a <- g$cisdvec_to_amplitudes(g$ci)
  stopifnot(is.list(a), length(a) == 3, length(a[[1]]) == 1, all(dim(a[[2]]) == c(10, 4)), all(dim(a[[3]]) == c(10, 10, 4, 4)))
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.GCISD.from_fcivec"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  orbspin <- pyscf_import("scf.addons")$get_ghf_orbspin(mf$mo_energy, mf$mo_occ, TRUE)
  fv <- g$to_fcivec(g$ci, mol$nelectron, orbspin)
  cv <- g$from_fcivec(fv, mol$nelectron, orbspin)
  stopifnot(length(cv) == length(g$ci), max(abs(cv - g$ci)) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.GCISD.to_fcivec"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  orbspin <- pyscf_import("scf.addons")$get_ghf_orbspin(mf$mo_energy, mf$mo_occ, TRUE)
  fv <- g$to_fcivec(g$ci, mol$nelectron, orbspin)
  stopifnot(is.matrix(fv), all(dim(fv) == c(21, 21)), abs(sum(fv^2) - sum(g$ci^2)) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.contract"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  eris <- g$ao2mo()
  hc <- g$contract(g$ci, eris)
  stopifnot(length(hc) == length(g$ci), abs(sum(g$ci * hc) / sum(g$ci^2) - g$e_corr) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.ci.gcisd.make_diagonal"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- ci_GCISD(mf); invisible(g$kernel())
  hd <- g$make_diagonal(g$ao2mo())
  stopifnot(length(hd) == length(g$ci), abs(hd[1] - (mf$e_tot - mol$energy_nuc())) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.ci.ucisd.UCISD.amplitudes_to_cisdvec"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  u <- ci_UCISD(mf); invisible(u$kernel())
  a <- u$cisdvec_to_amplitudes(u$ci)
  v <- u$amplitudes_to_cisdvec(a[[1]], a[[2]], a[[3]])
  stopifnot(length(v) == length(u$ci), max(abs(v - u$ci)) < 1e-14)
  invisible(TRUE)
}

tests[["pyscf.ci.ucisd.UCISD.cisdvec_to_amplitudes"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  u <- ci_UCISD(mf); invisible(u$kernel())
  a <- u$cisdvec_to_amplitudes(u$ci)
  stopifnot(is.list(a), length(a) == 3, length(a[[2]]) == 2, length(a[[3]]) == 3)
  stopifnot(all(dim(a[[2]][[1]]) == c(5, 1)), all(dim(a[[2]][[2]]) == c(4, 2)), all(dim(a[[3]][[2]]) == c(5, 4, 1, 2)))
  invisible(TRUE)
}

tests[["pyscf.ci.ucisd.contract"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  u <- ci_UCISD(mf); invisible(u$kernel())
  hc <- u$contract(u$ci, u$ao2mo())
  stopifnot(length(hc) == length(u$ci), abs(sum(u$ci * hc) / sum(u$ci^2) - u$e_corr) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.ci.ucisd.make_diagonal"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  u <- ci_UCISD(mf); invisible(u$kernel())
  hd <- u$make_diagonal(u$ao2mo())
  stopifnot(length(hd) == length(u$ci), abs(hd[1] - (mf$e_tot - mol$energy_nuc())) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.eph.rhf.get_eph"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ep <- eph_EPH(mf); invisible(ep$kernel())
  h1 <- ep$make_h1(mf$mo_coeff, mf$mo_occ)
  mo1 <- ep$solve_mo1(mf$mo_energy, mf$mo_coeff, mf$mo_occ, h1)[[1]]
  md <- ep$get_mode()
  g <- ep$get_eph(mo1, md[[1]], md[[2]], FALSE)
  stopifnot(all(dim(g) == c(3, 7, 7)), max(abs(g - ep$eph)) < 1e-8)
  gm <- ep$get_eph(mo1, md[[1]], md[[2]], TRUE)
  stopifnot(all(dim(gm) == c(3, 7, 7)), max(abs(gm[1, , ] - t(mf$mo_coeff) %*% g[1, , ] %*% mf$mo_coeff)) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.eph.rhf.get_mode"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ep <- eph_EPH(mf)
  stopifnot(inherits(try(ep$get_mode(), silent = TRUE), "try-error"))
  invisible(ep$kernel())
  md <- ep$get_mode()
  stopifnot(is.list(md), length(md) == 2, length(md[[1]]) == 3, all(md[[1]] > 0), all(dim(md[[2]]) == c(9, 3)))
  stopifnot(max(abs(md[[1]] - ep$omega)) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.eph.rhf.kernel"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ep <- eph_EPH(mf)
  r <- ep$kernel()
  stopifnot(is.list(r), length(r) == 2, all(dim(r[[1]]) == c(3, 7, 7)), length(r[[2]]) == 3,
            max(abs(r[[1]] - ep$eph)) < 1e-14, max(abs(r[[2]] - ep$omega)) < 1e-14, all(dim(ep$vec) == c(9, 3)))
  invisible(TRUE)
}

tests[["pyscf.eph.rhf.vnuc_generator"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  ep <- eph_EPH(mf)
  f <- ep$vnuc_generator(mol)
  stopifnot(is.function(f))
  h <- f(0L)
  stopifnot(all(dim(h) == c(3, 7, 7)), max(abs(h[1, , ] - t(h[1, , ]))) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.fci.FCI.<locals>.CISolver.kernel"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  cis <- fci_FCI(mf)
  r <- cis$kernel()
  stopifnot(is.list(r), length(r) == 2, abs(r[[1]] - cis$e_tot) < 1e-12, all(dim(r[[2]]) == c(21, 21)),
            max(abs(r[[2]] - cis$ci)) < 1e-14, r[[1]] < mf$e_tot, abs(sum(r[[2]]^2) - 1) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.fci.direct_spin1.FCIBase.contract_ss"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  cis <- fci_FCI(mf)
  r <- cis$kernel()
  s <- cis$contract_ss(r[[2]], 7L, c(5L, 5L))
  stopifnot(is.matrix(s), all(dim(s) == dim(r[[2]])), abs(sum(r[[2]] * s)) < 1e-8)
  stopifnot(abs(sum(r[[2]] * s) - cis$spin_square(r[[2]], 7L, c(5L, 5L))[[1]]) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.fci.direct_spin1.FCIBase.eig"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  cis <- fci_FCI(mf)
  H <- matrix(c(2, 1, 0, 1, 3, 1, 0, 1, 4), 3)
  r <- cis$eig(H)
  stopifnot(is.list(r), length(r) == 2, max(abs(r[[1]] - sort(eigen(H)$values))) < 1e-12, all(dim(r[[2]]) == c(3, 3)),
            isTRUE(cis$converged))
  sci <- fci_SelectedCI(mol)
  r2 <- sci$eig(H)
  stopifnot(max(abs(r2[[1]] - r[[1]])) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.fci.direct_spin1.FCIBase.gen_linkstr"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  cis <- fci_FCI(mf)
  lk <- cis$gen_linkstr(7L, c(5L, 5L))
  stopifnot(is.list(lk), length(lk) == 2, all(dim(lk[[1]]) == c(21, 15, 4)), is.integer(lk[[1]]))
  lk2 <- cis$gen_linkstr(7L, c(5L, 5L), tril = FALSE)
  stopifnot(all(dim(lk2[[1]]) == c(21, 15, 4)), !identical(lk[[1]], lk2[[1]]))
  invisible(TRUE)
}

tests[["pyscf.fci.direct_spin1.FCIBase.make_precond"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  cis <- fci_FCI(mf)
  pc <- cis$make_precond(c(1, 2, 3, 4))
  stopifnot(is.function(pc))
  z <- pc(c(1, 1, 1, 1), 0.5)
  stopifnot(max(abs(z - 1 / (c(1, 2, 3, 4) - 0.5 + cis$level_shift))) < 1e-12)
  sci <- fci_SelectedCI(mol)
  stopifnot(max(abs(sci$make_precond(c(1, 2))(c(1, 1), 0) - 1 / (c(1, 2) + sci$level_shift))) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.SelectedCI.contract_ss"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  r <- sci$kernel(h1, eri, norb, nelec, ecore = mol$energy_nuc())
  stopifnot(inherits(try(sci$contract_ss(r[[2]], norb, nelec), silent = TRUE), "try-error"))
  np <- reticulate::import("numpy", convert = FALSE)
  civec <- pyscf_import("fci.selected_ci", convert = FALSE)$`_as_SCIvector`(np$ascontiguousarray(r[[2]]), lapply(sci$`_strs`, as.integer))
  s <- sci$contract_ss(civec, norb, nelec)
  stopifnot(all(dim(s) == dim(r[[2]])), abs(sum(s * r[[2]])) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.SelectedCI.gen_linkstr"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  invisible(sci$kernel(h1, eri, norb, nelec))
  lk <- sci$gen_linkstr(norb, nelec)
  stopifnot(is.list(lk), length(lk) == 4, dim(lk[[1]])[1] == length(sci$`_strs`[[1]]), is.integer(lk[[2]]))
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.SelectedCI.large_ci"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  r <- sci$kernel(h1, eri, norb, nelec)
  lc <- sci$large_ci(r[[2]], norb, nelec)
  stopifnot(is.list(lc), length(lc) >= 1, length(lc[[1]]) == 3, abs(lc[[1]][[1]]) > 0.1, lc[[1]][[2]] == "0b11111")
  lc2 <- sci$large_ci(r[[2]], norb, nelec, return_strs = FALSE)
  stopifnot(all(lc2[[1]][[2]] == 0:4))
  stopifnot(length(sci$large_ci(r[[2]], norb, nelec, tol = 1e-3)) > length(lc))
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.enlarge_space"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  hf <- pyscf_import("fci.selected_ci", convert = FALSE)$`_as_SCIvector`(matrix(1, 1, 1), list(list(31L), list(31L)))
  big <- sci$enlarge_space(hf, eri, norb, nelec)
  stopifnot(is.matrix(big), nrow(big) > 1, ncol(big) > 1, abs(sum(big^2) - 1) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.kernel_fixed_space"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  r <- sci$kernel(h1, eri, norb, nelec, ecore = mol$energy_nuc())
  k <- sci$kernel_fixed_space(h1, eri, norb, nelec, lapply(sci$`_strs`, as.integer), ecore = mol$energy_nuc())
  stopifnot(is.list(k), abs(k[[1]] - r[[1]]) < 1e-8, all(dim(k[[2]]) == dim(r[[2]])))
  k2 <- sci$kernel_fixed_space(h1, eri, norb, nelec, list(c(31L, 47L, 55L), c(31L, 47L, 55L)), ecore = mol$energy_nuc())
  stopifnot(all(dim(k2[[2]]) == c(3, 3)), k2[[1]] > r[[1]], k2[[1]] <= mf$e_tot + 1e-8)
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.kernel_float_space"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  stopifnot(is.null(sci$`_strs`))
  r <- sci$kernel(h1, eri, norb, nelec, ecore = mol$energy_nuc())
  stopifnot(is.list(r), length(r) == 2, r[[1]] < mf$e_tot, is.matrix(r[[2]]),
            length(sci$`_strs`[[1]]) == nrow(r[[2]]))
  fc <- fci_FCI(mf); e_fci <- fc$kernel()[[1]]
  stopifnot(abs(r[[1]] - e_fci) < 1e-5)
  stopifnot(any(grepl("Selected CI  E =", readLines(log))))
  invisible(TRUE)
}

tests[["pyscf.fci.selected_ci.make_hdiag"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  norb <- 7L; nelec <- c(5L, 5L)
  h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
  eri <- pyscf_import("ao2mo")$kernel(mol, mf$mo_coeff)
  sci <- fci_SelectedCI(mol)
  strs <- list(c(31L, 47L), c(31L, 47L, 55L))
  hd <- sci$make_hdiag(h1, eri, strs, norb, nelec)
  stopifnot(is.numeric(hd), length(hd) == 6, abs(hd[1] - (mf$e_tot - mol$energy_nuc())) < 1e-8)
  invisible(TRUE)
}

tests[["pyscf.mp.gmp2.GMP2.init_amps"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  m <- mp_GMP2(mf)
  r <- m$init_amps()
  stopifnot(is.list(r), length(r) == 2, r[[1]] < 0, is.null(m$e_corr), is.null(m$t2),
            all(dim(r[[2]]) == c(10, 10, 4, 4)), all(m$t1 == 0))
  invisible(TRUE)
}

tests[["pyscf.mp.mp2.MP2Base.kernel"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  m <- mp_MP2(mf)
  r <- m$kernel()
  stopifnot(is.list(r), r[[1]] < 0, abs(r[[1]] - m$e_corr) < 1e-14, abs(m$e_corr_ss + m$e_corr_os - m$e_corr) < 1e-12,
            all(dim(r[[2]]) == c(5, 5, 2, 2)), abs(m$e_tot - mf$e_tot - m$e_corr) < 1e-10)
  stopifnot(is.null(m$kernel(with_t2 = FALSE)[[2]]))
  g <- mp_GMP2(mf); stopifnot(abs(g$kernel()[[1]] - m$e_corr) < 1e-8)
  mol2 <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
  u <- mp_UMP2(scf_UHF(mol2)$run()); ru <- u$kernel()
  stopifnot(abs(ru[[1]] - u$e_corr) < 1e-14, length(ru[[2]]) == 3)
  invisible(TRUE)
}

tests[["pyscf.mp.mp2.MP2Base.make_fno"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  g <- mp_GMP2(mf)
  e <- try(g$make_fno(), silent = TRUE)
  stopifnot(inherits(e, "try-error"), grepl("NotImplementedError", e))
  invisible(TRUE)
}

tests[["pyscf.mp.mp2.RMP2.init_amps"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  m <- mp_MP2(mf)
  r <- m$init_amps()
  stopifnot(is.list(r), length(r) == 2, is.null(m$e_corr), all(dim(r[[2]]) == c(5, 5, 2, 2)), all(m$t1 == 0))
  stopifnot(abs(r[[1]] - m$kernel()[[1]]) < 1e-12)
  invisible(TRUE)
}

tests[["pyscf.mp.romp2.ROMP2.init_amps"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_ROHF(mol)
  invisible(mf$kernel())
  m <- mp_ROMP2(mf)
  r0 <- m$kernel()
  r <- m$init_amps()
  stopifnot(is.list(r), length(r) == 2, length(r[[2]]) == 3, abs(r[[1]] - r0[[1]]) < 1e-10)
  invisible(TRUE)
}

tests[["pyscf.mp.romp2.ROMP2.kernel"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_ROHF(mol)
  invisible(mf$kernel())
  m <- mp_ROMP2(mf)
  r <- m$kernel()
  stopifnot(is.list(r), r[[1]] < 0, abs(r[[1]] - m$e_corr) < 1e-14, length(r[[2]]) == 3, m$e_corr_singles < 0,
            length(m$fock_semi) == 2)
  invisible(m$kernel(mo_coeff = mf$mo_coeff))
  stopifnot(any(grepl("ROMP2 ignores the given mo_coeff", readLines(log))))
  invisible(TRUE)
}

tests[["pyscf.mp.ump2.UMP2.init_amps"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 4, output = log)
  mf <- scf_UHF(mol)
  invisible(mf$kernel())
  m <- mp_UMP2(mf)
  r <- m$init_amps()
  stopifnot(is.list(r), length(r) == 2, length(r[[2]]) == 3, is.null(m$e_corr), all(m$t1[[1]] == 0))
  stopifnot(all(dim(r[[2]][[2]]) == c(5, 4, 1, 2)), abs(r[[1]] - m$kernel()[[1]]) < 1e-12)
  invisible(TRUE)
}

failed <- character(0)
for (nm in names(tests)) {
  ok <- tryCatch({
    local(tests[[nm]](), envir = new.env())
    TRUE
  }, error = function(e) {
    message("  ", conditionMessage(e))
    FALSE
  })
  cat(if (ok) "PASS" else "FAIL", nm, "\n")
  if (!ok) failed <- c(failed, nm)
}
cat(length(tests), "tests,", length(failed), "failed\n")
if (length(failed)) quit(status = 1)
