test_that("RHF reproduces the H2O reference energies", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g*", cart = TRUE, verbose = 0)
  mf <- scf_RHF(mol, conv_tol = 1e-12)
  e <- mf$kernel()
  expect_true(mf$converged)
  expect_lt(abs(e - E_RHF_H2O_631GS_6D), 1e-9)
  expect_equal(mf$e_tot, e)

  mol5d <- gto_M(atom = water_atoms(), basis = "cc-pvdz", verbose = 0)
  e5 <- scf_RHF(mol5d, conv_tol = 1e-12)$kernel()
  expect_lt(abs(e5 - E_RHF_H2O_CCPVDZ), 1e-9)
})

test_that("wrapper, module object and plain Python agree", {
  skip_if_no_pyscf()
  e_wrap <- scf_RHF(gto_M(atom = water_atoms(), basis = "6-31g", verbose = 0),
                    conv_tol = 1e-12)$kernel()
  mol <- gto$M(atom = water_atoms(), basis = "6-31g", verbose = 0L)
  mf <- scf$RHF(mol)
  mf$conv_tol <- 1e-12
  e_mod <- mf$kernel()
  py <- reticulate::py_run_string(paste(
    "from pyscf import gto, scf",
    "import math",
    "h = 104.52 * math.pi / 360; r = 0.9572",
    "m = gto.M(atom=[['O', (0, 0, 0)], ['H', (0, r*math.sin(h), r*math.cos(h))],",
    "                ['H', (0, -r*math.sin(h), r*math.cos(h))]], basis='6-31g', verbose=0)",
    "mf = scf.RHF(m); mf.conv_tol = 1e-12; e_py = mf.kernel()", sep = "\n"),
    local = TRUE)
  expect_lt(abs(e_wrap - py$e_py), 1e-10)
  expect_lt(abs(e_mod - py$e_py), 1e-10)
})

test_that("SCF attributes in ... are set with PySCF types", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
  mf <- scf_RHF(mol, max_cycle = 100, conv_tol = 1e-11, init_guess = "atom")
  expect_identical(mf$max_cycle, 100L)
  expect_identical(mf$conv_tol, 1e-11)
  expect_identical(mf$init_guess, "atom")
  expect_warning(scf_RHF(mol, conv_tl = 1e-8), "not an attribute")
  expect_error(scf_RHF(mol, 1e-8), "must be named")
})

test_that("RHF results are R objects: orbitals, density, energies", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g*", verbose = 0)
  mf <- scf_RHF(mol)
  mf$kernel()
  nao <- mol$nao
  expect_length(mf$mo_energy, nao)
  expect_identical(dim(mf$mo_coeff), c(nao, nao))
  expect_equal(sum(mf$mo_occ), 10)
  expect_false(is.unsorted(mf$mo_energy))
  dm <- mf$make_rdm1()
  S <- mf$get_ovlp()
  expect_equal(sum(dm * S), 10, tolerance = 1e-10)    # tr(P S) = N
  # an R-built density matrix passed back through the wrapper conversion
  C <- mf$mo_coeff
  dm_r <- 2 * C[, 1:5] %*% t(C[, 1:5])
  expect_equal(dm_r, dm, tolerance = 1e-10)
  expect_lt(abs(mf$energy_tot(dm = RPySCF:::.as_py_arg(dm_r)) - mf$e_tot), 1e-10)
  expect_output(print(mf), "converged after .* e_tot = -76\\.0")
})

test_that("open-shell HF: UHF, ROHF and GHF on the OH radical", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0)
  uhf <- scf_UHF(mol, conv_tol = 1e-10)
  e_uhf <- uhf$kernel()
  e_rohf <- scf_ROHF(mol, conv_tol = 1e-10)$kernel()
  e_ghf <- scf_GHF(mol, conv_tol = 1e-10)$kernel()
  expect_true(uhf$converged)
  expect_lt(e_uhf, e_rohf + 1e-8)                      # variational order
  expect_lt(e_ghf, e_uhf + 1e-7)
  ss <- uhf$spin_square()
  expect_equal(ss[[1]], 0.75, tolerance = 0.01)        # <S^2> near doublet
  expect_equal(ss[[2]], 2, tolerance = 0.01)           # 2S+1
  occ <- uhf$mo_occ
  expect_identical(dim(occ), c(2L, mol$nao))
  expect_equal(rowSums(occ), c(5, 4))
})

test_that("scf_HF chooses RHF or UHF from the spin", {
  skip_if_no_pyscf()
  closed <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
  open <- gto_M(atom = oh_radical, spin = 1, verbose = 0)
  expect_s3_class(scf_HF(closed), "pyscf.scf.hf.RHF")
  expect_s3_class(scf_HF(open), "pyscf.scf.uhf.UHF")
  expect_output(print(scf_HF(closed)), "not run yet")
})
