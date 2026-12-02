# Tests of RPySCF help summaries for methods without PySCF docstrings (other modules).
# Run: Rscript method_tests_other.R
suppressPackageStartupMessages(library(RPySCF))
tests <- list()
tests[["pyscf.gto.mole.MoleBase.dump_input"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  lg <- tempfile(); mm$verbose <- 4L
  mm$stdout <- reticulate::import_builtins()$open(lg, "w")
  err <- tryCatch({mm$dump_input(); FALSE}, error = function(e) grepl("IndexError", conditionMessage(e)))
  stopifnot(isTRUE(err))
  mm$magmom <- c(0, 0)
  r <- mm$dump_input(); mm$stdout$flush()
  stopifnot(inherits(r, "pyscf.qmmm.mm_mole.Mole"))
  x <- readLines(lg)
  stopifnot(any(grepl("PySCF version", x)), any(grepl("[INPUT] num. atoms = 2", x, fixed = TRUE)),
            any(grepl("nuclear repulsion", x)))
}
tests[["pyscf.gto.mole.MoleBase.get_enuc"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  e <- mm$get_enuc()
  stopifnot(is.numeric(e), length(e) == 1, abs(e - mm$enuc) < 1e-12, abs(e - (-1 / sqrt(2))) < 1e-10)
}
tests[["pyscf.gto.mole.MoleBase.update"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  chk <- tempfile()
  reticulate::import("pyscf.lib")$chkfile$save_mol(mm, chk)
  m1 <- qmmm_Mole(list(list(0L, c(0, 0, 5))), charges = c(2))
  stopifnot(m1$natm == 1)
  r <- m1$update(chk)
  stopifnot(m1$natm == 2, abs(m1$get_enuc() - (-1 / sqrt(2))) < 1e-10, inherits(r, "pyscf.gto.mole.MoleBase"))
}
tests[["pyscf.gto.mole.MoleBase.update_from_chk"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  chk <- tempfile()
  reticulate::import("pyscf.lib")$chkfile$save_mol(mm, chk)
  m1 <- qmmm_Mole(list(list(0L, c(0, 0, 5))), charges = c(2))
  r <- m1$update_from_chk(chk)
  stopifnot(m1$natm == 2, m1$natm == r$natm, abs(m1$get_enuc() - mm$get_enuc()) < 1e-12)
}
tests[["pyscf.gto.mole.inertia_moment"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  im0 <- suppressWarnings(mm$inertia_moment())
  stopifnot(is.matrix(im0), all(dim(im0) == 3), all(is.nan(im0)))
  im <- mm$inertia_moment(mass = as.array(c(1, 1)))
  ref <- matrix(c(1, 0, 0, 0, 0.5, 0.5, 0, 0.5, 0.5), 3)
  stopifnot(max(abs(im - ref)) < 1e-12)
}
tests[["pyscf.gto.mole.search_ao_r"]] <- function() {
  mm <- qmmm_Mole(list(list(0L, c(0, 0, 1)), list(0L, c(0, 1, 0))), charges = c(1, -1))
  err <- tryCatch({mm$search_ao_r(0L, 0L, 0L, 0L, 0L); ""}, error = function(e) conditionMessage(e))
  stopifnot(grepl("RuntimeError: TODO", err))
}
tests[["pyscf.lo.boys.Boys.cost_function"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_Boys(mol, C)
  f0 <- L$cost_function()
  dip <- mol$intor_symmetric("int1e_r")
  r2 <- mol$intor_symmetric("int1e_r2")
  ref <- 0
  for (i in 1:5) { ci <- C[, i]; d <- sapply(1:3, function(x) sum(ci * (dip[x, , ] %*% ci)))
    ref <- ref + sum(ci * (r2 %*% ci)) - sum(d^2) }
  stopifnot(is.numeric(f0), length(f0) == 1, abs(f0 - ref) < 1e-8)
  invisible(L$kernel()); stopifnot(L$cost_function() < f0)
}
tests[["pyscf.lo.boys.Boys.gen_g_hop"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_Boys(mol, C)
  gh <- L$gen_g_hop()
  np <- 5 * 4 / 2
  stopifnot(is.list(gh), length(gh) == 3, max(abs(gh[[1]] - L$get_grad())) < 1e-10,
            length(gh[[3]]) == np, is.function(gh[[2]]))
  hx <- gh[[2]](as.array(rep(0.1, np))); stopifnot(length(hx) == np)
}
tests[["pyscf.lo.boys.Boys.get_grad"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_Boys(mol, C); g <- L$get_grad()
  stopifnot(is.numeric(g), length(g) == 10, max(abs(g)) > 1e-3)
  invisible(L$kernel()); stopifnot(max(abs(L$get_grad())) < 1e-3)
}
tests[["pyscf.lo.boys.OrbitalLocalizer.init_guess_by_atomic"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  for (L in list(lo_Boys(mol, C), lo_EdmistonRuedenberg(mol, C), lo_PipekMezey(mol, C))) {
    u <- L$init_guess_by_atomic()
    stopifnot(is.matrix(u), all(dim(u) == 5), max(abs(crossprod(u) - diag(5))) < 1e-8)
  }
}
tests[["pyscf.lo.boys.OrbitalLocalizer.init_guess_by_cholesky"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  for (L in list(lo_Boys(mol, C), lo_EdmistonRuedenberg(mol, C), lo_PipekMezey(mol, C))) {
    u <- L$init_guess_by_cholesky()
    stopifnot(is.matrix(u), all(dim(u) == 5), max(abs(crossprod(u) - diag(5))) < 1e-8)
  }
}
tests[["pyscf.lo.boys.OrbitalLocalizer.rotate_orb"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C)
  stopifnot(isTRUE(all.equal(L$rotate_orb(), C)))
  u <- qr.Q(qr(matrix(c(1:25) %% 7 + 0.5, 5)))
  stopifnot(max(abs(L$rotate_orb(u) - C %*% u)) < 1e-12)
}
tests[["pyscf.lo.boys.OrbitalLocalizer.sort_orb"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_Boys(mol, C)
  u <- diag(5)[, c(3, 1, 2, 5, 4)]
  stopifnot(max(abs(L$sort_orb(u) - C)) < 1e-12, max(abs(L$rotate_orb(u) - C)) > 0.1)
}
tests[["pyscf.lo.boys.OrbitalLocalizer.stability"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  set.seed(1)
  L0 <- lo_EdmistonRuedenberg(mol, C); L <- lo_Boys(mol, C)
  res <- L0$stability(return_status = TRUE)
  stopifnot(is.list(res), is.matrix(res[[1]]), all(dim(res[[1]]) == dim(C)), identical(res[[2]], FALSE))
  L$verbose <- 0L; mo <- L$kernel(); stable <- FALSE
  for (i in 1:6) {
    res <- L$stability(return_status = TRUE)
    if (isTRUE(res[[2]])) { stable <- TRUE; break }
    stopifnot(max(abs(res[[1]] - L$mo_coeff)) > 1e-6)
    mo <- L$kernel(res[[1]])
  }
  stopifnot(stable, max(abs(res[[1]] - L$mo_coeff)) < 1e-12)
  mo <- L$stability(); stopifnot(is.matrix(mo))
}
tests[["pyscf.lo.boys.kernel"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  for (L in list(lo_Boys(mol, C), lo_EdmistonRuedenberg(mol, C))) {
    f0 <- L$cost_function(); mo <- L$kernel()
    stopifnot(is.matrix(mo), all(dim(mo) == dim(C)), max(abs(mo - L$mo_coeff)) < 1e-14,
              abs(L$cost_function() - f0) > 1e-3)
  }
}
tests[["pyscf.lo.edmiston.EdmistonRuedenberg.cost_function"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_EdmistonRuedenberg(mol, C); f0 <- L$cost_function()
  eri <- RPySCF::pyscf_import("ao2mo")$full(mol, C, compact = FALSE)
  stopifnot(is.numeric(f0), length(f0) == 1, abs(f0 - sum(diag(eri)[c(1, 7, 13, 19, 25)])) < 1e-8)
  invisible(L$kernel()); stopifnot(L$cost_function() > f0)
}
tests[["pyscf.lo.edmiston.EdmistonRuedenberg.gen_g_hop"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_EdmistonRuedenberg(mol, C)
  gh <- L$gen_g_hop()
  np <- 5 * 4 / 2
  stopifnot(is.list(gh), length(gh) == 3, max(abs(gh[[1]] - L$get_grad())) < 1e-10,
            length(gh[[3]]) == np, is.function(gh[[2]]))
  hx <- gh[[2]](as.array(rep(0.1, np))); stopifnot(length(hx) == np)
}
tests[["pyscf.lo.edmiston.EdmistonRuedenberg.get_grad"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_EdmistonRuedenberg(mol, C); g <- L$get_grad()
  stopifnot(is.numeric(g), length(g) == 10, max(abs(g)) > 1e-3)
  invisible(L$kernel()); stopifnot(max(abs(L$get_grad())) < 1e-3)
}
tests[["pyscf.lo.pipek.PipekMezey.atomic_pops"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C)
  p <- L$atomic_pops(mol, C)
  stopifnot(is.array(p), all(dim(p) == c(3, 5, 5)))
  q <- L$atomic_pops(mol, C, mode = "pop")
  stopifnot(all(dim(q) == c(3, 5)), max(abs(q - t(sapply(1:3, function(a) diag(p[a, , ]))))) < 1e-10,
            max(abs(colSums(q) - 1)) < 1e-8)
  pm <- L$atomic_pops(mol, C, method = "mulliken", mode = "pop"); stopifnot(max(abs(pm - q)) > 1e-4)
}
tests[["pyscf.lo.pipek.PipekMezey.cost_function"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C); f0 <- L$cost_function()
  q <- L$atomic_pops(mol, C, mode = "pop")
  stopifnot(is.numeric(f0), length(f0) == 1, abs(f0 - sum(q^L$exponent)) < 1e-10)
  L$verbose <- 0L; invisible(L$kernel()); stopifnot(L$cost_function() > f0)
}
tests[["pyscf.lo.pipek.PipekMezey.gen_g_hop"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C)
  gh <- L$gen_g_hop()
  np <- 5 * 4 / 2
  stopifnot(is.list(gh), length(gh) == 3, max(abs(gh[[1]] - L$get_grad())) < 1e-10,
            length(gh[[3]]) == np, is.function(gh[[2]]))
  hx <- gh[[2]](as.array(rep(0.1, np))); stopifnot(length(hx) == np)
}
tests[["pyscf.lo.pipek.PipekMezey.get_grad"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C); g <- L$get_grad()
  stopifnot(is.numeric(g), length(g) == 10, max(abs(g)) > 1e-3)
  L$verbose <- 0L; invisible(L$kernel()); stopifnot(max(abs(L$get_grad())) < 1e-3)
}
tests[["pyscf.lo.pipek.PipekMezey.stability"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  set.seed(1)
  L0 <- lo_PipekMezey(mol, C); L <- lo_PipekMezey(mol, C)
  res <- L0$stability(return_status = TRUE)
  stopifnot(is.list(res), is.matrix(res[[1]]), all(dim(res[[1]]) == dim(C)), identical(res[[2]], FALSE))
  L$verbose <- 0L; mo <- L$kernel(); stable <- FALSE
  for (i in 1:6) {
    res <- L$stability(return_status = TRUE)
    if (isTRUE(res[[2]])) { stable <- TRUE; break }
    stopifnot(max(abs(res[[1]] - L$mo_coeff)) > 1e-6)
    mo <- L$kernel(res[[1]])
  }
  stopifnot(stable, max(abs(res[[1]] - L$mo_coeff)) < 1e-12)
  mo <- L$stability(); stopifnot(is.matrix(mo))
}
tests[["pyscf.lo.pipek.PipekMezey.stability_jacobi"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezey(mol, C)
  res <- L$stability_jacobi(return_status = TRUE)
  stopifnot(is.list(res), identical(res[[2]], FALSE), is.matrix(res[[1]]),
            L$cost_function() < lo_PipekMezey(mol, res[[1]])$cost_function())
  L$verbose <- 0L; mo <- L$kernel(); stable <- FALSE
  for (i in 1:6) {
    res <- L$stability_jacobi(return_status = TRUE)
    if (isTRUE(res[[2]])) { stable <- TRUE; break }
    mo <- L$kernel(res[[1]])
  }
  stopifnot(stable, max(abs(res[[1]] - L$mo_coeff)) < 1e-12)
}
tests[["pyscf.lo.pipek.PipekMezeyComplex.gen_g_hop"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezeyComplex(mol, C + 0i)
  gh <- L$gen_g_hop()
  stopifnot(is.list(gh), length(gh) == 3, length(gh[[1]]) == 20, length(gh[[3]]) == 20,
            max(abs(gh[[1]] - L$get_grad())) < 1e-10, is.function(gh[[2]]))
  hx <- gh[[2]](as.array(rep(0.1, 20))); stopifnot(length(hx) == 20)
}
tests[["pyscf.lo.pipek.PipekMezeyComplex.get_grad"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  C <- mf$mo_coeff[, 1:5]
  L <- lo_PipekMezeyComplex(mol, C + 0i); g <- L$get_grad()
  stopifnot(is.double(g), length(g) == 20, max(abs(g[1:10] - lo_PipekMezey(mol, C)$get_grad())) < 1e-10)
}
tests[["pyscf.md.integrators._Integrator.dump_input"]] <- function() {
  lg <- tempfile()
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 4, output = lg)
  nve <- md_NVE(scf_RHF(mol), dt = 5, steps = 2)
  stopifnot(is.null(nve$veloc), inherits(try(nve$dump_input(), silent = TRUE), "try-error"))
  nve$veloc <- matrix(0.001, 2, 3)
  r <- nve$dump_input(); mol$stdout$flush(); x <- readLines(lg)
  stopifnot(is.null(r), any(grepl("BOMD flags", x)), any(grepl("dt = 5.000000", x)),
            any(grepl("Iterations = 2", x)), any(grepl("1 H    1.00000000E-03", x)))
}
tests[["pyscf.symm.geom.SymmSys.cartesian_tensor"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  ct <- ss$cartesian_tensor(1L)
  stopifnot(is.list(ct), length(ct) == 2, length(ct[[1]]) == 3, all(dim(ct[[2]]) == 3),
            all(diff(as.numeric(ct[[1]])) >= 0))
  ct2 <- ss$cartesian_tensor(2L); stopifnot(length(ct2[[1]]) == 6, all(dim(ct2[[2]]) == c(9, 6)))
  stopifnot(inherits(try(ss$cartesian_tensor(1), silent = TRUE), "try-error"))
}
tests[["pyscf.symm.geom.SymmSys.has_icenter"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  stopifnot(identical(ss$has_icenter(), FALSE))
  m2 <- gto_M(atom = "C 0 0 0; O 0 0 1.16; O 0 0 -1.16", basis = "sto-3g", verbose = 0)
  stopifnot(identical(symm_SymmSys(m2$`_atom`)$has_icenter(), TRUE))
}
tests[["pyscf.symm.geom.SymmSys.has_improper_rotation"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  stopifnot(identical(ss$has_improper_rotation(c(0, 0, 1), 2), FALSE))
  m2 <- gto_M(atom = "C 0 0 0; H 0.63 0.63 0.63; H -0.63 -0.63 0.63; H -0.63 0.63 -0.63; H 0.63 -0.63 -0.63",
              basis = "sto-3g", verbose = 0)
  s2 <- symm_SymmSys(m2$`_atom`)
  stopifnot(identical(s2$has_improper_rotation(c(0, 0, 1), 2), TRUE), identical(s2$has_rotation(c(0, 0, 1), 4), FALSE))
}
tests[["pyscf.symm.geom.SymmSys.has_mirror"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  stopifnot(identical(ss$has_mirror(c(1, 0, 0)), TRUE), identical(ss$has_mirror(c(0, 1, 0)), TRUE),
            identical(ss$has_mirror(c(0, 0, 1)), FALSE))
}
tests[["pyscf.symm.geom.SymmSys.has_rotation"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  stopifnot(identical(ss$has_rotation(c(0, 0, 1), 2), TRUE), identical(ss$has_rotation(c(0, 0, 1), 3), FALSE),
            identical(ss$has_rotation(c(1, 0, 0), 2), FALSE))
}
tests[["pyscf.symm.geom.SymmSys.search_c_highest"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  r <- ss$search_c_highest()
  stopifnot(is.list(r), length(r) == 2, r[[2]] == 2, max(abs(abs(as.numeric(r[[1]])) - c(0, 0, 1))) < 1e-8)
  m2 <- gto_M(atom = "O 0 0 0; H 0.1 0.757 0.587; H 0 -0.757 0.687", basis = "sto-3g", verbose = 0)
  e <- tryCatch({symm_SymmSys(m2$`_atom`)$search_c_highest(); ""}, error = function(e) conditionMessage(e))
  stopifnot(grepl("ValueError", e))
  m3 <- gto_M(atom = "C 0 0 0; H 0.63 0.63 0.63; H -0.63 -0.63 0.63; F -0.8 0.8 -0.8; Cl 1 -1 -1", basis = "sto-3g", verbose = 0)
  r3 <- symm_SymmSys(m3$`_atom`)$search_c_highest()
  stopifnot(r3[[2]] == 1, max(abs(as.numeric(r3[[1]]) - c(0, 0, 1))) < 1e-12)
}
tests[["pyscf.symm.geom.SymmSys.symmetric_for"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  ss <- symm_SymmSys(mol$`_atom`)
  g <- ss$symmetric_for(diag(3))
  stopifnot(inherits(g, "python.builtin.generator"))
  v <- unlist(reticulate::iterate(g)); stopifnot(is.logical(v), length(v) >= 2, all(v))
  v2 <- unlist(reticulate::iterate(ss$symmetric_for(-diag(3)))); stopifnot(!all(v2))
}
tests[["pyscf.tdscf.ghf.TDHF.get_init_guess"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  m <- scf_GHF(mol); invisible(m$kernel())
  td <- tdscf_TDGHF(m); td$nstates <- 3L
  NOV <- 10 * 4
  x0 <- td$get_init_guess(m)
  stopifnot(is.matrix(x0), nrow(x0) >= 3, ncol(x0) == 2 * NOV, all(x0[, (NOV + 1):(2 * NOV)] == 0),
            max(abs(x0[, 1:NOV])) > 0)
  r <- td$get_init_guess(m, return_symmetry = TRUE)
  stopifnot(is.list(r), length(r) == 2, max(abs(r[[1]] - x0)) == 0, is.null(r[[2]]))
}
tests[["pyscf.tdscf.ghf.analyze"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  m <- scf_GHF(mol); invisible(m$kernel())
  td <- tdscf_TDGHF(m); td$nstates <- 2L; invisible(td$kernel())
  r <- td$analyze(); mol$stdout$flush(); x <- readLines(log)
  stopifnot(inherits(r, "pyscf.tdscf.rhf.TDBase"), sum(grepl("^Excited State", x)) == length(td$e),
            any(grepl("Transition electric dipole moments", x)), any(grepl(" nm  f=", x)))
}
tests[["pyscf.tdscf.rhf.TDA.init_guess"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  td <- tdscf_TDA(mf); td$nstates <- 3L
  x0 <- td$init_guess(mf)
  stopifnot(is.matrix(x0), all(dim(x0) == c(3, 10)), max(abs(x0 - td$get_init_guess(mf))) == 0)
  mol$stdout$flush(); stopifnot(any(grepl("init_guess method is deprecated", readLines(log))))
}
tests[["pyscf.tdscf.rhf.TDBase.get_precond"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  td <- tdscf_TDA(mf)
  h <- c(1, 2, 0.5, 3)
  pc <- td$get_precond(h)
  stopifnot(is.function(pc))
  y <- pc(c(2, 2, 2, 2), 0.5)
  stopifnot(max(abs(y - c(4, 4/3, 2e8, 0.8))) < 1e-6)
  td$level_shift <- 0.25; y2 <- td$get_precond(h)(c(1, 1, 1, 1), 0.5)
  stopifnot(max(abs(y2 - 1 / (h - 0.25))) < 1e-12)
}
tests[["pyscf.tdscf.rhf.analyze"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  td <- tdscf_TDA(mf); td$nstates <- 3L; invisible(td$kernel())
  r <- td$analyze(); mol$stdout$flush(); x <- readLines(log)
  stopifnot(inherits(r, "pyscf.tdscf.rhf.TDBase"), sum(grepl("^Excited State", x)) == length(td$e),
            any(grepl("Transition electric dipole moments", x)), any(grepl(" nm  f=", x)))
  stopifnot(any(grepl("Singlet excitation energies", x)))
}
tests[["pyscf.tdscf.rhf.oscillator_strength"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  td <- tdscf_TDA(mf); td$nstates <- 3L; invisible(td$kernel())
  f <- td$oscillator_strength()
  d <- td$transition_dipole()
  stopifnot(is.numeric(f), length(f) == 3, max(abs(f - 2/3 * td$e * rowSums(d^2))) < 1e-10)
  fv <- td$oscillator_strength(gauge = "velocity")
  v <- td$transition_velocity_dipole()
  stopifnot(length(fv) == 3, max(abs(fv - 2/3 / td$e * rowSums(v^2))) < 1e-10)
}
tests[["pyscf.tdscf.uhf.TDHF.get_init_guess"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  m <- scf_UHF(mol); invisible(m$kernel())
  td <- tdscf_TDUHF(m); td$nstates <- 3L
  NOV <- 2 * 5 * 2
  x0 <- td$get_init_guess(m)
  stopifnot(is.matrix(x0), nrow(x0) >= 3, ncol(x0) == 2 * NOV, all(x0[, (NOV + 1):(2 * NOV)] == 0),
            max(abs(x0[, 1:NOV])) > 0)
  r <- td$get_init_guess(m, return_symmetry = TRUE)
  stopifnot(is.list(r), length(r) == 2, max(abs(r[[1]] - x0)) == 0, is.null(r[[2]]))
}
tests[["pyscf.tdscf.uhf.analyze"]] <- function() {
  log <- tempfile()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 4, output = log)
  mf <- scf_RHF(mol); invisible(mf$kernel())
  m <- scf_UHF(mol); invisible(m$kernel())
  td <- tdscf_TDUHF(m); td$nstates <- 2L; invisible(td$kernel())
  r <- td$analyze(); mol$stdout$flush(); x <- readLines(log)
  stopifnot(inherits(r, "pyscf.tdscf.rhf.TDBase"), sum(grepl("^Excited State", x)) == length(td$e),
            any(grepl("Transition electric dipole moments", x)), any(grepl(" nm  f=", x)))
}
nfail <- 0L
for (k in names(tests)) {
  res <- tryCatch({ local(tests[[k]](), envir = new.env()); "PASS" },
                  error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") nfail <- nfail + 1L
  cat(sprintf("%s %s\n", res, k))
}
cat(sprintf("%d tests, %d failed\n", length(tests), nfail))
if (nfail > 0L) quit(status = 1)
