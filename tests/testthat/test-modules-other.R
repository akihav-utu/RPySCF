# Wrappers of the other PySCF modules (top level of each module),
# each compared with plain Python on the same molecule.

py_water <- function(code) {
  reticulate::py_run_string(paste(c(
    "from pyscf import gto, scf, dft, mp, cc, ci, fci, mcscf, tddft, grad, lo, ao2mo, symm, df, solvent",
    "import math, numpy",
    "h = 104.52 * math.pi / 360; r = 0.9572",
    "mol = gto.M(atom=[['O', (0, 0, 0)], ['H', (0, r*math.sin(h), r*math.cos(h))],",
    "                  ['H', (0, -r*math.sin(h), r*math.cos(h))]], basis='sto-3g', verbose=0)",
    "mf = scf.RHF(mol); mf.conv_tol = 1e-12; mf.kernel()",
    code), collapse = "\n"), local = TRUE)
}

water_rhf <- function() {
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol, conv_tol = 1e-12)
  mf$kernel()
  list(mol = mol, mf = mf)
}

test_that("dft: Kohn-Sham constructors take xc and match Python", {
  skip_if_no_pyscf()
  w <- water_rhf()
  e <- dft_RKS(w$mol, xc = "pbe0", conv_tol = 1e-11)$kernel()
  py <- py_water("ks = dft.RKS(mol, xc='pbe0'); ks.conv_tol = 1e-11; e = ks.kernel()")
  expect_lt(abs(e - py$e), 1e-8)
})

test_that("mp, cc, ci: correlation energies match Python", {
  skip_if_no_pyscf()
  w <- water_rhf()
  py <- py_water(paste(
    "e_mp2 = mp.MP2(mf).kernel()[0]",
    "c = cc.CCSD(mf); c.conv_tol = 1e-10; e_cc = c.kernel()[0]",
    "e_cc_fc = cc.CCSD(mf, frozen=1).kernel()[0]",
    "e_ci = ci.CISD(mf).kernel()[0]", sep = "\n"))
  expect_lt(abs(mp_MP2(w$mf)$kernel()[[1]] - py$e_mp2), 1e-10)
  e_cc <- cc_CCSD(w$mf, conv_tol = 1e-10)$kernel()[[1]]
  expect_lt(abs(e_cc - py$e_cc), 1e-8)
  e_fc <- cc_CCSD(w$mf, frozen = 1)$kernel()[[1]]     # frozen = 1 sent as int
  expect_lt(abs(e_fc - py$e_cc_fc), 1e-7)
  expect_gt(e_fc, e_cc)                                # frozen core: less correlation
  expect_lt(abs(ci_CISD(w$mf)$kernel()[[1]] - py$e_ci), 1e-8)
})

test_that("fci and mcscf: FCI and CASSCF(4,4) match Python", {
  skip_if_no_pyscf()
  w <- water_rhf()
  py <- py_water("e_fci = fci.FCI(mf).kernel()[0]")
  e_fci <- fci_FCI(w$mf)$kernel()[[1]]
  expect_lt(abs(e_fci - py$e_fci), 1e-9)
  expect_lt(e_fci, w$mf$e_tot)

  # CASSCF in 6-31G: CAS(4,4) has one solution here (-76.0370057 Eh in ten
  # multithreaded runs). In STO-3G it has two (-74.976011 and -75.008396 Eh),
  # and multithreaded rounding decides which one PySCF reaches.
  mol <- gto_M(atom = water_atoms(), basis = "6-31g", verbose = 0)
  mf <- scf_RHF(mol, conv_tol = 1e-12)
  mf$kernel()
  py <- py_water(paste(
    "mol = gto.M(atom=mol.atom, basis='6-31g', verbose=0)",
    "mf = scf.RHF(mol); mf.conv_tol = 1e-12; mf.kernel()",
    "e_casci = mcscf.CASCI(mf, 4, 4).kernel()[0]",
    "e_cas = mcscf.CASSCF(mf, 4, 4).kernel()[0]", sep = "\n"))
  e_casci <- mcscf_CASCI(mf, 4, 4)$kernel()[[1]]      # ncas, nelecas as R doubles
  expect_lt(abs(e_casci - py$e_casci), 1e-9)
  mc <- mcscf_CASSCF(mf, 4, 4)
  e_cas <- mc$kernel()[[1]]
  expect_true(mc$converged)
  expect_lt(abs(e_cas - py$e_cas), 1e-7)
  expect_lte(e_cas, e_casci + 1e-10)                   # orbital optimization lowers E
  expect_lt(e_casci, mf$e_tot)
})

test_that("tddft: TDA excitation energies match Python", {
  skip_if_no_pyscf()
  w <- water_rhf()
  py <- py_water("td = tddft.TDA(mf); td.nstates = 3; e_td = td.kernel()[0]")
  td <- tddft_TDA(w$mf, nstates = 3)                   # attribute set via ...
  expect_identical(td$nstates, 3L)
  e <- as.vector(td$kernel()[[1]])
  expect_length(e, 3L)
  expect_lt(max(abs(e - as.vector(py$e_td))), 1e-6)
})

test_that("grad: analytical RHF gradient matches Python and the method", {
  skip_if_no_pyscf()
  w <- water_rhf()
  py <- py_water("g = grad.RHF(mf).kernel()")
  g <- grad_RHF(w$mf)$kernel()
  expect_identical(dim(g), c(3L, 3L))
  expect_lt(max(abs(g - py$g)), 1e-9)
  expect_lt(max(abs(g - w$mf$nuc_grad_method()$kernel())), 1e-12)
  expect_lt(max(abs(colSums(g))), 1e-8)                # no net force
})

test_that("lo, ao2mo, symm, df: tools on R matrices", {
  skip_if_no_pyscf()
  w <- water_rhf()
  C <- w$mf$mo_coeff
  S <- w$mf$get_ovlp()
  occ <- C[, 1:5]
  L <- lo_Boys(w$mol, occ)$kernel()                    # R matrix in
  expect_lt(max(abs(t(L) %*% S %*% L - diag(5))), 1e-8)
  P <- occ %*% t(occ)                                  # same occupied space
  expect_lt(max(abs(L %*% t(L) - P)), 1e-8)

  eri <- ao2mo_kernel(w$mol, C)
  py <- py_water("eri = ao2mo.kernel(mol, mf.mo_coeff)")
  expect_lt(max(abs(eri - py$eri)), 1e-10)

  ms <- gto_M(atom = water_atoms(), basis = "sto-3g", symmetry = TRUE, verbose = 0)
  mfs <- scf_RHF(ms)
  mfs$kernel()
  labels <- symm_label_orb_symm(ms, ms$irrep_name, ms$symm_orb, mfs$mo_coeff)
  expect_identical(ms$groupname, "C2v")
  expect_true(all(labels %in% c("A1", "A2", "B1", "B2")))
  expect_identical(sum(labels == "A1"), 4L)            # water/STO-3G: 4 a1, 2 b2, 1 b1

  aux <- df_DF(w$mol, auxbasis = "weigend")
  aux$build()
  expect_gt(aux$get_naoaux(), 0L)
})

test_that("solvent: ddCOSMO-solvated RHF matches Python", {
  skip_if_no_pyscf()
  w <- water_rhf()
  py <- py_water("e_sol = solvent.ddCOSMO(scf.RHF(mol)).kernel()")
  e <- solvent_ddCOSMO(scf_RHF(w$mol))$kernel()
  expect_lt(abs(e - py$e_sol), 1e-7)
  expect_lt(e, w$mf$e_tot)                             # solvation stabilizes
})
