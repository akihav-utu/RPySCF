# A cross-section of the automatically discovered pyscf.scf wrappers.

water <- function(basis = "6-31g") {
  gto_M(atom = water_atoms(), basis = basis, verbose = 0)
}

test_that("Kohn-Sham factories take xc through ... and match Python", {
  skip_if_no_pyscf()
  mf <- scf_RKS(water(), xc = "b3lyp", conv_tol = 1e-10)
  expect_identical(mf$xc, "b3lyp")
  e <- mf$kernel()
  py <- reticulate::py_run_string(paste(
    "from pyscf import gto, dft",
    "import math",
    "h = 104.52 * math.pi / 360; r = 0.9572",
    "m = gto.M(atom=[['O', (0, 0, 0)], ['H', (0, r*math.sin(h), r*math.cos(h))],",
    "                ['H', (0, -r*math.sin(h), r*math.cos(h))]], basis='6-31g', verbose=0)",
    "mf = dft.RKS(m, xc='b3lyp'); mf.conv_tol = 1e-10; e_py = mf.kernel()", sep = "\n"),
    local = TRUE)
  expect_lt(abs(e - py$e_py), 1e-8)
  expect_s3_class(scf_UKS(water(), xc = "pbe"), "pyscf.dft.uks.UKS")
})

test_that("SCF addons: density fitting, second-order solver, conversion", {
  skip_if_no_pyscf()
  e_ref <- scf_RHF(water(), conv_tol = 1e-11)$kernel()
  e_df <- scf_density_fit(scf_RHF(water(), conv_tol = 1e-11))$kernel()
  expect_lt(abs(e_df - e_ref), 1e-3)                   # DF error, not zero
  expect_gt(abs(e_df - e_ref), 1e-8)
  e_newton <- scf_newton(scf_RHF(water(), conv_tol = 1e-11))$kernel()
  expect_lt(abs(e_newton - e_ref), 1e-8)
  rhf <- scf_RHF(water(), conv_tol = 1e-11)
  rhf$kernel()
  uhf <- scf_convert_to_uhf(rhf)
  expect_s3_class(uhf, "pyscf.scf.uhf.UHF")
  expect_lt(abs(uhf$energy_tot() - e_ref), 1e-8)
})

test_that("functions taking R matrices and lists of matrices", {
  skip_if_no_pyscf()
  small <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  big <- water("6-31g")
  dm0 <- scf_get_init_guess(small, key = "minao")
  expect_identical(dim(dm0), c(small$nao, small$nao))
  dm_big <- scf_project_dm_nr2nr(small, dm0, big)      # R matrix -> NumPy
  expect_identical(dim(dm_big), c(big$nao, big$nao))

  mol <- gto_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0)
  uhf <- scf_UHF(mol)
  uhf$kernel()
  C <- uhf$mo_coeff                                    # (2, nao, nao)
  occ <- uhf$mo_occ
  mo <- list(C[1, , occ[1, ] > 0], C[2, , occ[2, ] > 0])   # R list of matrices
  ss <- scf_spin_square(mo, uhf$get_ovlp())
  expect_equal(ss[[1]], uhf$spin_square()[[1]], tolerance = 1e-10)
})

test_that("other constructors: DIIS classes, X2C, DHF", {
  skip_if_no_pyscf()
  d <- scf_CDIIS(space = 6)
  expect_s3_class(d, "pyscf.scf.diis.CDIIS")
  expect_identical(d$space, 6L)
  expect_s3_class(scf_DIIS(), "pyscf.scf.diis.CDIIS")  # alias
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  e_nr <- scf_RHF(h2)$kernel()
  e_x2c <- scf_X2C(h2)$kernel()
  expect_lt(abs(e_x2c - e_nr), 1e-4)                   # tiny relativistic shift
  expect_true(is.function(scf_DHF))
})
