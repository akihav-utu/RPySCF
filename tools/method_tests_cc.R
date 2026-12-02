# Tests for the pyscf.cc method summaries (method_docs_cc.py). Run with Rscript.
suppressPackageStartupMessages(library(RPySCF))
tests <- list()
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMEA"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEA()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEA"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMEE"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEE()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEE"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMEESinglet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESinglet()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEESinglet"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMEESpinFlip"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESpinFlip()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEESpinFlip"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMEETriplet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEETriplet()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEETriplet"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.EOMIP"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_BCCD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMIP()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMIP"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.BCCD.<locals>.BCCD.kernel"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mo0 <- mf$mo_coeff
  mycc <- cc_BCCD(mf)
  e <- mycc$kernel()
  stopifnot(is.numeric(e), length(e) == 1, abs(e - mycc$e_tot) < 1e-10,
            max(abs(mycc$t1)) < 1e-4,
            max(abs(mf$mo_coeff - mo0)) > 1e-6,
            max(abs(mycc$mo_coeff - mf$mo_coeff)) < 1e-12)
}
tests[["pyscf.cc.CCSDT"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mfu <- scf_UHF(mol)$run()
  molr <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mfr <- scf_RHF(molr)$run()
  mfg <- scf_GHF(molr)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  for (cls in list(pyscf_import("x2c.x2c")$RHF, pyscf_import("x2c.dft")$RKS, pyscf_import("dft.dks")$RDKS)) {
    f <- cls$CCSDT
    a <- f(mfr); b <- f(mfu)
    stopifnot(inherits(a, "pyscf.cc.rccsdt.RCCSDT"), is.null(a$e_corr),
              inherits(b, "pyscf.cc.uccsdt.UCCSDT"), grepl("GCCSDT not implemented", errmsg(f(mfg))))
  }
  if (!reticulate::py_module_available("zquatev"))
    stopifnot(grepl("zquatev", errmsg(x2c_RHF(molr))), grepl("zquatev", errmsg(dft_RDKS(molr))))
}
tests[["pyscf.cc.CCSDTQ"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mfu <- scf_UHF(mol)$run()
  molr <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mfr <- scf_RHF(molr)$run()
  mfg <- scf_GHF(molr)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  for (cls in list(pyscf_import("x2c.x2c")$RHF, pyscf_import("x2c.dft")$RKS, pyscf_import("dft.dks")$RDKS)) {
    f <- cls$CCSDTQ
    a <- f(mfr)
    stopifnot(inherits(a, "pyscf.cc.rccsdtq.RCCSDTQ"), is.null(a$e_corr),
              grepl("UCCSDTQ not implemented", errmsg(f(mfu))), grepl("GCCSDTQ not implemented", errmsg(f(mfg))))
  }
  if (!reticulate::py_module_available("zquatev"))
    stopifnot(grepl("zquatev", errmsg(x2c_RHF(molr))), grepl("zquatev", errmsg(dft_RDKS(molr))))
}
tests[["pyscf.cc.ccsd.CCSD.EOMEA"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEA()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEA"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.EOMEE"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEE()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEE"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.EOMEESinglet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESinglet()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEESinglet"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.EOMEESpinFlip"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESpinFlip()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEESpinFlip"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.EOMEETriplet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEETriplet()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEETriplet"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.EOMIP"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMIP()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMIP"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.ccsd.CCSD.ccsd_t"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  e0 <- mycc$e_tot
  et <- mycc$ccsd_t()
  stopifnot(is.numeric(et), length(et) == 1, et < 0, mycc$e_tot == e0)
}
tests[["pyscf.cc.ccsd.CCSD.eaccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eaccsd(nroots = 1L)
  r2 <- mycc$eaccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.ccsd.CCSD.eeccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eeccsd(nroots = 1L)
  r2 <- mycc$eeccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
  stopifnot(abs(r1[[1]] - mycc$eomee_ccsd_triplet(nroots = 1L)[[1]]) < 1e-5)
}
tests[["pyscf.cc.ccsd.CCSD.eomea_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomea_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEA"), identical(class(eom), class(mycc$EOMEA())))
}
tests[["pyscf.cc.ccsd.CCSD.eomee_ccsd_singlet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eomee_ccsd_singlet(nroots = 1L)
  r2 <- mycc$eomee_ccsd_singlet(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
  stopifnot(r1[[1]] >= mycc$eeccsd(nroots = 1L)[[1]] - 1e-8)
}
tests[["pyscf.cc.ccsd.CCSD.eomee_ccsd_triplet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eomee_ccsd_triplet(nroots = 1L)
  r2 <- mycc$eomee_ccsd_triplet(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.ccsd.CCSD.eomee_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomee_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMEE"), identical(class(eom), class(mycc$EOMEE())))
}
tests[["pyscf.cc.ccsd.CCSD.eomip_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomip_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_rccsd.EOMIP"), identical(class(eom), class(mycc$EOMIP())))
}
tests[["pyscf.cc.ccsd.CCSD.eomsf_ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eomsf_ccsd(nroots = 1L)
  r2 <- mycc$eomsf_ccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.ccsd.CCSD.get_d1_diagnostic"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  d1 <- mycc$get_d1_diagnostic()
  stopifnot(is.numeric(d1), length(d1) == 1, abs(d1 - max(svd(mycc$t1)$d)) < 1e-10)
}
tests[["pyscf.cc.ccsd.CCSD.get_d2_diagnostic"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  t2 <- mycc$t2; no <- dim(t2)[1]; nv <- dim(t2)[3]
  X <- matrix(t2, nrow = no); Y <- matrix(aperm(t2, c(3, 1, 2, 4)), nrow = nv)
  ref <- sqrt(max(eigen(X %*% t(X))$values, eigen(Y %*% t(Y))$values))
  d2 <- mycc$get_d2_diagnostic()
  stopifnot(is.numeric(d2), length(d2) == 1, abs(d2 - ref) < 1e-10)
}
tests[["pyscf.cc.ccsd.CCSD.ipccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$ipccsd(nroots = 1L)
  r2 <- mycc$ipccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.ccsd.CCSD.solve_lambda"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  stopifnot(is.null(mycc$l1))
  l <- mycc$solve_lambda()
  stopifnot(is.list(l), length(l) == 2, isTRUE(mycc$converged_lambda))
  stopifnot(all(dim(l[[1]]) == dim(mycc$t1)), all(dim(l[[2]]) == dim(mycc$t2)), max(abs(mycc$l1 - l[[1]])) == 0)
}
tests[["pyscf.cc.ccsd.CCSDBase.amplitudes_to_vector"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  stopifnot(is.numeric(v), length(v) == mycc$vector_size(), all(v[1:10] == as.vector(t(mycc$t1))))
}
tests[["pyscf.cc.ccsd.CCSDBase.ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf)
  r <- mycc$ccsd()
  stopifnot(is.list(r), length(r) == 3, isTRUE(mycc$converged), abs(r[[1]] - mycc$e_corr) < 1e-12,
            all(dim(r[[2]]) == c(5, 2)), all(dim(r[[3]]) == c(5, 5, 2, 2)), max(abs(r[[2]] - mycc$t1)) == 0,
            abs(mycc$e_tot - (mf$e_tot + mycc$e_corr)) < 1e-10)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  stopifnot(nzchar(errmsg(cc_RCCSDT(mf)$ccsd())), nzchar(errmsg(cc_RCCSDTQ(mf)$ccsd())))
  molu <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  stopifnot(nzchar(errmsg(cc_UCCSDT(scf_UHF(molu)$run())$ccsd())))
}
tests[["pyscf.cc.ccsd.CCSDBase.ccsd_t"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$ccsd_t())), grepl("NotImplementedError", errmsg(ct$ccsd_t())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eaccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eaccsd())), grepl("NotImplementedError", errmsg(ct$eaccsd())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eeccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eeccsd())), grepl("NotImplementedError", errmsg(ct$eeccsd())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomea_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomea_method())), grepl("NotImplementedError", errmsg(ct$eomea_method())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomee_ccsd_singlet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomee_ccsd_singlet())), grepl("NotImplementedError", errmsg(ct$eomee_ccsd_singlet())))
  molu <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mu <- cc_UCCSD(scf_UHF(molu)$run()); mg <- cc_GCCSD(mf)
  stopifnot(grepl("NotImplementedError", errmsg(mu$eomee_ccsd_singlet())))
  stopifnot(grepl("NotImplementedError", errmsg(mg$eomee_ccsd_singlet())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomee_ccsd_triplet"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomee_ccsd_triplet())), grepl("NotImplementedError", errmsg(ct$eomee_ccsd_triplet())))
  molu <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mu <- cc_UCCSD(scf_UHF(molu)$run()); mg <- cc_GCCSD(mf)
  stopifnot(grepl("NotImplementedError", errmsg(mu$eomee_ccsd_triplet())))
  stopifnot(grepl("NotImplementedError", errmsg(mg$eomee_ccsd_triplet())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomee_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomee_method())), grepl("NotImplementedError", errmsg(ct$eomee_method())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomip_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomip_method())), grepl("NotImplementedError", errmsg(ct$eomip_method())))
}
tests[["pyscf.cc.ccsd.CCSDBase.eomsf_ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$eomsf_ccsd())), grepl("NotImplementedError", errmsg(ct$eomsf_ccsd())))
  molu <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mu <- cc_UCCSD(scf_UHF(molu)$run()); mg <- cc_GCCSD(mf)
  stopifnot(grepl("NotImplementedError", errmsg(mg$eomsf_ccsd())))
}
tests[["pyscf.cc.ccsd.CCSDBase.get_init_guess"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf)
  g <- mycc$get_init_guess()
  ia <- mycc$init_amps()
  stopifnot(length(g) == 2, all(dim(g[[2]]) == c(5, 5, 2, 2)), max(abs(g[[2]] - ia[[3]])) < 1e-14)
  gt <- cc_RCCSDT(mf)$get_init_guess()
  stopifnot(length(gt) == 1, length(gt[[1]]) == 3, all(gt[[1]][[3]] == 0))
  molu <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mfu <- scf_UHF(molu)$run()
  gu <- cc_UCCSD(mfu)$get_init_guess()
  stopifnot(length(gu) == 2, length(gu[[1]]) == 2, length(gu[[2]]) == 3)
}
tests[["pyscf.cc.ccsd.CCSDBase.init_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf)
  r <- mycc$init_amps()
  emp2 <- mf$MP2()$run()$e_corr
  stopifnot(is.list(r), length(r) == 3, abs(r[[1]] - emp2) < 1e-7, abs(mycc$emp2 - emp2) < 1e-7,
            all(dim(r[[2]]) == c(5, 2)), max(abs(r[[2]])) < 1e-4, all(dim(r[[3]]) == c(5, 5, 2, 2)))
}
tests[["pyscf.cc.ccsd.CCSDBase.ipccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$ipccsd())), grepl("NotImplementedError", errmsg(ct$ipccsd())))
}
tests[["pyscf.cc.ccsd.CCSDBase.run_diis"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  r <- mycc$run_diis(mycc$t1, mycc$t2, 5L, 1, 0, NULL)
  stopifnot(length(r) == 2, max(abs(r[[1]] - mycc$t1)) == 0, max(abs(r[[2]] - mycc$t2)) == 0)
  adiis <- pyscf_import("lib")$diis$DIIS()
  r2 <- mycc$run_diis(mycc$t1 * 0.5, mycc$t2 * 0.5, 5L, 1, 0, adiis)
  invisible(mycc$run_diis(mycc$t1 * 0.8, mycc$t2 * 0.7, 5L, 1, 0, adiis))
  r3 <- mycc$run_diis(mycc$t1, mycc$t2, 5L, 1, 0, adiis)
  r4 <- mycc$run_diis(mycc$t1 * 0.9, mycc$t2, 5L, 1, 1e10, adiis)
  stopifnot(max(abs(r2[[1]] - mycc$t1 * 0.5)) < 1e-12, max(abs(r3[[2]] - mycc$t2)) > 1e-8, max(abs(r4[[1]] - mycc$t1 * 0.9)) == 0)
}
tests[["pyscf.cc.ccsd.CCSDBase.solve_lambda"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf); ct <- cc_RCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$solve_lambda())), grepl("NotImplementedError", errmsg(ct$solve_lambda())))
}
tests[["pyscf.cc.ccsd.CCSDBase.vector_size"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf)
  nov <- 5 * 2
  stopifnot(mycc$vector_size() == nov + nov * (nov + 1) / 2)
}
tests[["pyscf.cc.ccsd.CCSDBase.vector_to_amplitudes"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  a <- mycc$vector_to_amplitudes(v)
  stopifnot(length(a) == 2, max(abs(a[[1]] - mycc$t1)) < 1e-14, max(abs(a[[2]] - mycc$t2)) < 1e-14)
}
tests[["pyscf.cc.ccsd.update_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_CCSD(mf); invisible(mycc$kernel())
  eris <- mycc$ao2mo()
  u <- mycc$update_amps(mycc$t1, mycc$t2, eris)
  stopifnot(length(u) == 2, max(abs(u[[1]] - mycc$t1)) < 1e-5, max(abs(u[[2]] - mycc$t2)) < 1e-5)
  g <- mycc$get_init_guess(eris)
  u2 <- mycc$update_amps(g[[1]], g[[2]], eris)
  stopifnot(max(abs(u2[[2]] - g[[2]])) > 1e-6)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  ct <- cc_RCCSDT(mf); invisible(ct$ccsdt())
  stopifnot(nzchar(errmsg(ct$update_amps(ct$tamps[[1]], ct$tamps[[2]], ct$ao2mo()))))
}
tests[["pyscf.cc.gccsd.GCCSD.EOMEA"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEA()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMEA"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.gccsd.GCCSD.EOMEE"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEE()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMEE"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.gccsd.GCCSD.EOMIP"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMIP()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMIP"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.gccsd.GCCSD.amplitudes_to_vector"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  stopifnot(is.numeric(v), length(v) == mycc$vector_size(), all(v[1:40] == as.vector(t(mycc$t1))))
}
tests[["pyscf.cc.gccsd.GCCSD.ccsd_t"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  e0 <- mycc$e_tot
  et <- mycc$ccsd_t()
  stopifnot(is.numeric(et), length(et) == 1, et < 0, mycc$e_tot == e0)
  rc <- cc_CCSD(mf); invisible(rc$kernel())
  stopifnot(abs(et - rc$ccsd_t()) < 1e-7)
}
tests[["pyscf.cc.gccsd.GCCSD.eaccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eaccsd(nroots = 1L)
  r2 <- mycc$eaccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.gccsd.GCCSD.eeccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eeccsd(nroots = 1L)
  r2 <- mycc$eeccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.gccsd.GCCSD.eomea_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomea_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMEA"), identical(class(eom), class(mycc$EOMEA())))
}
tests[["pyscf.cc.gccsd.GCCSD.eomee_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomee_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMEE"), identical(class(eom), class(mycc$EOMEE())))
}
tests[["pyscf.cc.gccsd.GCCSD.eomip_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomip_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_gccsd.EOMIP"), identical(class(eom), class(mycc$EOMIP())))
}
tests[["pyscf.cc.gccsd.GCCSD.init_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf)
  r <- mycc$init_amps()
  emp2 <- mf$MP2()$run()$e_corr
  stopifnot(length(r) == 3, abs(r[[1]] - emp2) < 1e-8, abs(mycc$emp2 - emp2) < 1e-8,
            all(dim(r[[2]]) == c(10, 4)), all(dim(r[[3]]) == c(10, 10, 4, 4)))
}
tests[["pyscf.cc.gccsd.GCCSD.ipccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$ipccsd(nroots = 1L)
  r2 <- mycc$ipccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.gccsd.GCCSD.solve_lambda"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  stopifnot(is.null(mycc$l1))
  l <- mycc$solve_lambda()
  stopifnot(is.list(l), length(l) == 2, isTRUE(mycc$converged_lambda))
  stopifnot(all(dim(l[[1]]) == dim(mycc$t1)), all(dim(l[[2]]) == dim(mycc$t2)), max(abs(mycc$l1 - l[[1]])) == 0)
}
tests[["pyscf.cc.gccsd.GCCSD.vector_size"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf)
  stopifnot(mycc$vector_size() == 10 * 4 + choose(10, 2) * choose(4, 2))
}
tests[["pyscf.cc.gccsd.GCCSD.vector_to_amplitudes"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  a <- mycc$vector_to_amplitudes(v)
  stopifnot(length(a) == 2, max(abs(a[[1]] - mycc$t1)) < 1e-14, max(abs(a[[2]] - mycc$t2)) < 1e-14)
}
tests[["pyscf.cc.gccsd.energy"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  e <- mycc$energy(mycc$t1, mycc$t2, mycc$ao2mo())
  stopifnot(is.numeric(e), length(e) == 1, abs(e - mycc$e_corr) < 1e-10)
}
tests[["pyscf.cc.gccsd.update_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_GCCSD(mf); invisible(mycc$kernel())
  eris <- mycc$ao2mo()
  u <- mycc$update_amps(mycc$t1, mycc$t2, eris)
  stopifnot(length(u) == 2, max(abs(u[[1]] - mycc$t1)) < 1e-5, max(abs(u[[2]] - mycc$t2)) < 1e-5)
  g <- mycc$get_init_guess(eris)
  u2 <- mycc$update_amps(g[[1]], g[[2]], eris)
  stopifnot(max(abs(u2[[2]] - g[[2]])) > 1e-6)
}
tests[["pyscf.cc.qcisd.QCISD.ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  qc <- cc_QCISD(mf)
  stopifnot(grepl("NotImplementedError", errmsg(qc$ccsd())))
}
tests[["pyscf.cc.qcisd.QCISD.qcisd_t"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  qc <- cc_QCISD(mf); invisible(qc$kernel())
  e0 <- qc$e_tot
  et <- qc$qcisd_t()
  stopifnot(is.numeric(et), length(et) == 1, et < 0, qc$e_tot == e0)
}
tests[["pyscf.cc.qcisd.update_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  qc <- cc_QCISD(mf); invisible(qc$kernel())
  eris <- qc$ao2mo()
  u <- qc$update_amps(qc$t1, qc$t2, eris)
  stopifnot(length(u) == 2, max(abs(u[[1]] - qc$t1)) < 1e-5, max(abs(u[[2]] - qc$t2)) < 1e-5)
  rc <- cc_CCSD(mf); invisible(rc$kernel())
  ur <- qc$update_amps(rc$t1, rc$t2, eris)
  stopifnot(max(abs(ur[[2]] - rc$t2)) > 1e-7)
}
tests[["pyscf.cc.rccsdt.RCCSDT.ccsdt"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_RCCSDT(mf)
  r <- mycc$ccsdt()
  stopifnot(is.list(r), length(r) == 2, isTRUE(mycc$converged), abs(r[[1]] - mycc$e_corr) < 1e-12, length(r[[2]]) == 3,
            length(mycc$tamps) == 3, all(dim(r[[2]][[1]]) == c(5, 2)), abs(mycc$e_tot - (mf$e_tot + mycc$e_corr)) < 1e-10)
  q <- cc_RCCSDTQ(mf); rq <- q$ccsdt()
  stopifnot(length(rq[[2]]) == 4)
}
tests[["pyscf.cc.rccsdt.RCCSDT.ccsdt_q"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_RCCSDT(mf); invisible(mycc$ccsdt())
  e0 <- mycc$e_tot
  q <- mycc$ccsdt_q()
  stopifnot(is.list(q), length(q) == 2, all(sapply(q, length) == 1), q[[1]] < 0, q[[2]] < 0, mycc$e_tot == e0)
}
tests[["pyscf.cc.rccsdt.RCCSDT.set_einsum_backend"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_RCCSDT(mf)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  r <- mycc$set_einsum_backend("pyscf")
  stopifnot(is.null(r), mycc$einsum_backend == "pyscf")
  mycc$set_einsum_backend("pytblis"); invisible(mycc$ccsdt()); stopifnot(isTRUE(mycc$converged))
  stopifnot(is.null(mycc$set_einsum_backend("nonsense")), grepl("Unknown einsum_backend", errmsg(mycc$ccsdt())))
}
tests[["pyscf.cc.rccsdt.run_diis"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_RCCSDT(mf); invisible(mycc$ccsdt())
  r <- mycc$run_diis(mycc$tamps, 5L, 1, 0, NULL)
  stopifnot(is.list(r), length(r) == 3, max(abs(r[[3]] - mycc$tamps[[3]])) == 0)
  adiis <- pyscf_import("lib")$diis$DIIS()
  r2 <- mycc$run_diis(mycc$tamps, 5L, 1, 0, adiis)
  invisible(mycc$run_diis(lapply(mycc$tamps, function(x) x * 0.7), 5L, 1, 0, adiis))
  r3 <- mycc$run_diis(lapply(mycc$tamps, function(x) x * 0.5), 5L, 1, 0, adiis)
  stopifnot(length(r2) == 3, max(abs(r2[[2]] - mycc$tamps[[2]])) < 1e-12, max(abs(r3[[2]] - mycc$tamps[[2]] * 0.5)) > 1e-8)
}
tests[["pyscf.cc.rccsdt.vector_size_rhf"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  n <- 1:4; sz <- choose(5 + n - 1, n) * 2^n
  stopifnot(cc_RCCSDT(mf)$vector_size() == sum(sz[1:3]), cc_RCCSDTQ(mf)$vector_size() == sum(sz))
}
tests[["pyscf.cc.rccsdtq.RCCSDTQ.ccsdtq"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  mycc <- cc_RCCSDTQ(mf)
  r <- mycc$ccsdtq()
  stopifnot(is.list(r), length(r) == 2, isTRUE(mycc$converged), abs(r[[1]] - mycc$e_corr) < 1e-12, length(r[[2]]) == 4,
            abs(mycc$e_tot - (mf$e_tot + mycc$e_corr)) < 1e-10)
}
tests[["pyscf.cc.uccsd.UCCSD.EOMEA"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEA()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEA"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.uccsd.UCCSD.EOMEE"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEE()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEE"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.uccsd.UCCSD.EOMEESpinFlip"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESpinFlip()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEESpinFlip"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.uccsd.UCCSD.EOMEESpinKeep"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMEESpinKeep()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEESpinKeep"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.uccsd.UCCSD.EOMIP"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$EOMIP()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMIP"))
  r <- eom$kernel(nroots = 1L)
  stopifnot(is.list(r), length(r) == 2, is.numeric(r[[1]]), length(r[[1]]) == 1, is.finite(r[[1]]))
}
tests[["pyscf.cc.uccsd.UCCSD.amplitudes_from_rccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)$run()
  rc <- cc_CCSD(mf); invisible(rc$kernel())
  mycc <- cc_UCCSD(mf)
  x <- mycc$amplitudes_from_rccsd(rc$t1, rc$t2)
  t2aa <- rc$t2 - aperm(rc$t2, c(1, 2, 4, 3))
  stopifnot(length(x) == 2, length(x[[1]]) == 2, length(x[[2]]) == 3, max(abs(x[[1]][[2]] - rc$t1)) == 0,
            max(abs(x[[2]][[1]] - t2aa)) < 1e-14, max(abs(x[[2]][[3]] - t2aa)) < 1e-14, max(abs(x[[2]][[2]] - rc$t2)) == 0)
}
tests[["pyscf.cc.uccsd.UCCSD.amplitudes_to_vector"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  stopifnot(is.numeric(v), length(v) == mycc$vector_size())
}
tests[["pyscf.cc.uccsd.UCCSD.ccsd_t"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  e0 <- mycc$e_tot
  et <- mycc$ccsd_t()
  stopifnot(is.numeric(et), length(et) == 1, et < 0, mycc$e_tot == e0)
}
tests[["pyscf.cc.uccsd.UCCSD.eaccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eaccsd(nroots = 1L)
  r2 <- mycc$eaccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.uccsd.UCCSD.eeccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eeccsd(nroots = 1L)
  r2 <- mycc$eeccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
  stopifnot(abs(r1[[1]] - min(mycc$eomee_ccsd(nroots = 1L)[[1]], mycc$eomsf_ccsd(nroots = 1L)[[1]])) < 1e-5)
}
tests[["pyscf.cc.uccsd.UCCSD.eomea_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomea_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEA"), identical(class(eom), class(mycc$EOMEA())))
}
tests[["pyscf.cc.uccsd.UCCSD.eomee_ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eomee_ccsd(nroots = 1L)
  r2 <- mycc$eomee_ccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.uccsd.UCCSD.eomee_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomee_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMEE"), identical(class(eom), class(mycc$EOMEE())))
}
tests[["pyscf.cc.uccsd.UCCSD.eomip_method"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eom <- mycc$eomip_method()
  stopifnot(inherits(eom, "pyscf.cc.eom_uccsd.EOMIP"), identical(class(eom), class(mycc$EOMIP())))
}
tests[["pyscf.cc.uccsd.UCCSD.eomsf_ccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$eomsf_ccsd(nroots = 1L)
  r2 <- mycc$eomsf_ccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.uccsd.UCCSD.init_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf)
  r <- mycc$init_amps()
  emp2 <- mf$MP2()$run()$e_corr
  stopifnot(length(r) == 3, abs(r[[1]] - emp2) < 1e-8, abs(mycc$emp2 - emp2) < 1e-8,
            length(r[[2]]) == 2, length(r[[3]]) == 3, all(dim(r[[3]][[2]]) == c(5, 4, 2, 3)))
}
tests[["pyscf.cc.uccsd.UCCSD.ipccsd"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  r1 <- mycc$ipccsd(nroots = 1L)
  r2 <- mycc$ipccsd(nroots = 2L)
  stopifnot(is.list(r1), length(r1) == 2, length(r1[[1]]) == 1, is.numeric(r1[[2]]),
            length(r2[[1]]) == 2, length(r2[[2]]) == 2, is.finite(r1[[1]]), abs(r1[[1]] - min(r2[[1]])) < 1e-5)
}
tests[["pyscf.cc.uccsd.UCCSD.solve_lambda"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  stopifnot(is.null(mycc$l1))
  l <- mycc$solve_lambda()
  stopifnot(is.list(l), length(l) == 2, isTRUE(mycc$converged_lambda))
  stopifnot(length(l[[1]]) == 2, length(l[[2]]) == 3, all(dim(l[[1]][[1]]) == dim(mycc$t1[[1]])),
            all(dim(l[[2]][[2]]) == dim(mycc$t2[[2]])), max(abs(mycc$l1[[1]] - l[[1]][[1]])) == 0)
}
tests[["pyscf.cc.uccsd.UCCSD.spin_square"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  stopifnot(is.null(mycc$l1))
  s <- mycc$spin_square()
  stopifnot(is.list(s), length(s) == 2, abs(s[[1]] - 0.75) < 0.01, abs(s[[2]] - sqrt(4 * s[[1]] + 1)) < 1e-10, !is.null(mycc$l1))
}
tests[["pyscf.cc.uccsd.UCCSD.vector_size"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf)
  no <- unlist(mycc$nocc); nv <- unlist(mycc$nmo) - no
  ref <- sum(no * nv + choose(no, 2) * choose(nv, 2)) + prod(no) * prod(nv)
  stopifnot(mycc$vector_size() == ref)
}
tests[["pyscf.cc.uccsd.UCCSD.vector_to_amplitudes"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  v <- mycc$amplitudes_to_vector(mycc$t1, mycc$t2)
  a <- mycc$vector_to_amplitudes(v)
  stopifnot(length(a) == 2, max(abs(a[[1]][[2]] - mycc$t1[[2]])) < 1e-14, max(abs(a[[2]][[1]] - mycc$t2[[1]])) < 1e-14,
            max(abs(a[[2]][[2]] - mycc$t2[[2]])) < 1e-14)
}
tests[["pyscf.cc.uccsd.update_amps"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSD(mf); invisible(mycc$kernel())
  eris <- mycc$ao2mo()
  u <- mycc$update_amps(mycc$t1, mycc$t2, eris)
  stopifnot(length(u) == 2, length(u[[1]]) == 2, length(u[[2]]) == 3, max(abs(u[[1]][[1]] - mycc$t1[[1]])) < 1e-5,
            max(abs(u[[2]][[2]] - mycc$t2[[2]])) < 1e-5)
  g <- mycc$get_init_guess(eris)
  u2 <- mycc$update_amps(g[[1]], g[[2]], eris)
  stopifnot(max(abs(u2[[2]][[2]] - g[[2]][[2]])) > 1e-6)
}
tests[["pyscf.cc.uccsdt.UCCSDT.ccsdt"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSDT(mf)
  r <- mycc$ccsdt()
  stopifnot(is.list(r), length(r) == 2, isTRUE(mycc$converged), abs(r[[1]] - mycc$e_corr) < 1e-12, length(r[[2]]) == 3,
            length(r[[2]][[1]]) == 2, length(r[[2]][[2]]) == 3, length(r[[2]][[3]]) == 4, abs(mycc$e_tot - (mf$e_tot + mycc$e_corr)) < 1e-10)
}
tests[["pyscf.cc.uccsdt.UCCSDT.ccsdt_q"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  mycc <- cc_UCCSDT(mf)
  stopifnot(grepl("NotImplementedError", errmsg(mycc$ccsdt_q(NULL))))
}
tests[["pyscf.cc.uccsdt.UCCSDT.set_einsum_backend"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSDT(mf)
  errmsg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))
  r <- mycc$set_einsum_backend("pyscf")
  stopifnot(is.null(r), mycc$einsum_backend == "pyscf")
  mycc$set_einsum_backend("pytblis"); invisible(mycc$ccsdt()); stopifnot(isTRUE(mycc$converged))
  stopifnot(is.null(mycc$set_einsum_backend("nonsense")), grepl("Unknown einsum_backend", errmsg(mycc$ccsdt())))
}
tests[["pyscf.cc.uccsdt.setup_tri2block_t3_uhf"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSDT(mf)
  s <- mycc$setup_tri2block()
  stopifnot(is.list(s), length(s) == 16, all(sapply(s[seq(2, 16, 2)], is.logical)), all(sapply(s[seq(1, 15, 2)], is.numeric)),
            all(dim(s[[2]]) == c(6, 5, 5, 5)))
}
tests[["pyscf.cc.uccsdt.vector_size_uhf"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 -0.757 0.587; H 0 0.757 0.587", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
  mf <- scf_UHF(mol)$run()
  mycc <- cc_UCCSDT(mf)
  no <- unlist(mycc$nocc); nv <- unlist(mycc$nmo) - no
  ref <- 0
  for (k in 1:3) for (na in 0:k) { nb <- k - na; ref <- ref + choose(no[1], na) * choose(nv[1], na) * choose(no[2], nb) * choose(nv[2], nb) }
  stopifnot(mycc$vector_size() == ref)
}

only <- commandArgs(trailingOnly = TRUE)
if (length(only)) tests <- tests[names(tests) %in% only | grepl(paste(only, collapse = "|"), names(tests), fixed = FALSE)]
nfail <- 0L
for (nm in names(tests)) {
  env <- new.env(parent = globalenv())
  f <- tests[[nm]]; environment(f) <- env
  res <- tryCatch({ f(); "PASS" }, error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") nfail <- nfail + 1L
  cat(sprintf("%s %s\n", res, nm))
}
cat(sprintf("%d tests, %d failed\n", length(tests), nfail))
if (nfail > 0) quit(status = 1)
