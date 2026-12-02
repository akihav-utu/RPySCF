# A cross-section of the automatically discovered pyscf.gto wrappers.

test_that("integer arguments without defaults are sent as int", {
  skip_if_no_pyscf()
  expect_equal(gto_len_cart(2), 6)
  expect_equal(gto_len_cart(3), 10)
  expect_identical(dim(gto_cart2sph(2)), c(6L, 5L))
  expect_equal(gto_charge("O"), 8)
  expect_true(gto_is_au("bohr"))
  expect_false(gto_is_au("angstrom"))
})

test_that("module-level Mole functions agree with the Mole methods", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g*", verbose = 0)
  expect_identical(gto_nao_nr(mol), mol$nao)
  expect_identical(gto_tot_electrons(mol), 10L)
  expect_equal(gto_energy_nuc(mol), mol$energy_nuc(), tolerance = 1e-14)
  expect_identical(gto_ao_labels(mol), mol$ao_labels())
  expect_length(gto_ao_loc_nr(mol), mol$nbas + 1L)
  sl <- gto_aoslice_by_atom(mol)                       # 0-based offsets
  expect_identical(dim(sl), c(3L, 4L))
  expect_equal(sl[3, 4], mol$nao)
  expect_true(gto_same_mol(mol, mol))
  expect_equal(as.vector(gto_atom_mass_list(mol)), c(16, 1, 1))
  expect_identical(dim(gto_inertia_moment(mol)), c(3L, 3L))
})

test_that("aliases of one Python object give identical results", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "cc-pvdz", verbose = 0)
  a <- gto_sph_labels(mol)
  expect_identical(gto_spheric_labels(mol), a)
  expect_identical(gto_spherical_labels(mol), a)
  expect_equal(gto_classical_coulomb_energy(mol), gto_energy_nuc(mol))
  expect_equal(gto_offset_nr_by_atom(mol), gto_aoslice_by_atom(mol))
})

test_that("geometry I/O and cross-molecule integrals", {
  skip_if_no_pyscf()
  xyz <- "3\nwater\nO 0 0 0\nH 0 0.757 0.587\nH 0 -0.757 0.587"
  atoms <- gto_fromstring(xyz, format = "xyz")
  mol <- gto_M(atom = atoms, basis = "sto-3g", verbose = 0)
  expect_identical(mol$natm, 3L)
  back <- gto_M(atom = gto_tostring(mol, format = "raw"), basis = "sto-3g", verbose = 0)
  expect_equal(back$atom_coords(), mol$atom_coords(), tolerance = 1e-6)
  big <- gto_M(atom = atoms, basis = "6-31g", verbose = 0)
  S12 <- gto_intor_cross("int1e_ovlp", mol, big)
  expect_identical(dim(S12), c(mol$nao, big$nao))
  expect_equal(as.vector(gto_search_ao_label(mol, "O 2p")), c(2L, 3L, 4L))  # 0-based
})

test_that("renamed Python arguments are mapped back (_basis -> basis_)", {
  skip_if_no_pyscf()
  b <- gto_basis_load("6-31g", "H")
  u <- gto_uncontract(b)
  expect_identical(u, gto_uncontracted_basis(basis_ = b))
  expect_gt(length(u), length(b))
})
