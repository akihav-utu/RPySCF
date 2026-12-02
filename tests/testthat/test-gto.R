test_that("gto_M builds water from an R list of atoms", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g*", verbose = 0)
  expect_s3_class(mol, "pyscf.gto.mole.Mole")
  expect_identical(mol$natm, 3L)
  expect_identical(mol$nelectron, 10L)
  expect_identical(mol$nao, 18L)                       # spherical 5d
  mol6d <- gto_M(atom = water_atoms(), basis = "6-31g*", cart = TRUE, verbose = 0)
  expect_identical(mol6d$nao, 19L)                     # Cartesian 6d
  expect_length(mol$ao_labels(), 18L)
})

test_that("string and list geometries give the same molecule", {
  skip_if_no_pyscf()
  a <- water_atoms()
  s <- paste(vapply(a, function(x) paste(x[[1]], paste(x[[2]], collapse = " ")),
                    ""), collapse = "; ")
  m1 <- gto_M(atom = a, verbose = 0)
  m2 <- gto_M(atom = s, verbose = 0)
  expect_equal(m1$energy_nuc(), m2$energy_nuc(), tolerance = 1e-12)
  expect_equal(m1$atom_coords(), m2$atom_coords(), tolerance = 1e-12)
})

test_that("charge and spin given as R doubles reach Python as int", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = oh_radical, charge = 0, spin = 1, verbose = 0)
  expect_identical(mol$spin, 1L)
  expect_identical(mol$charge, 0L)
  expect_identical(mol$nelec, list(5L, 4L))
  cation <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
                  charge = 1, spin = 1, verbose = 0)
  expect_identical(cation$nelectron, 9L)
})

test_that("integrals come back as R matrices", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "cc-pvdz", verbose = 0)
  S <- mol$intor("int1e_ovlp")
  expect_true(is.matrix(S))
  expect_identical(dim(S), c(24L, 24L))
  expect_equal(S, t(S), tolerance = 1e-14)
  expect_equal(diag(S), rep(1, 24), tolerance = 1e-10)
  expect_identical(dim(mol$intor("int1e_r")), c(3L, 24L, 24L))
})

test_that("gto_Mole creates an unbuilt molecule with attributes set", {
  skip_if_no_pyscf()
  mol <- gto_Mole(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  expect_output(print(mol), "not built")
  mol$build()
  expect_identical(mol$nelectron, 2L)
  expect_output(print(mol), "2 atoms, 2 electrons")
})

test_that("gto helper functions work", {
  skip_if_no_pyscf()
  f <- gto_format_atom("H 0 0 0; H 0 0 0.74", unit = "angstrom")
  expect_length(f, 2L)
  expect_equal(f[[2]][[2]][3], 0.74 / 0.52917721092, tolerance = 1e-6)  # bohr
  b <- gto_basis_load("sto-3g", "H")
  expect_identical(b[[1]][[1]], 0L)                    # one s shell
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
  he <- gto_M(atom = "He 0 0 5", verbose = 0)
  expect_identical(gto_conc_mol(h2, he)$natm, 3L)
  d <- gto_inter_distance(h2)
  expect_equal(d[1, 2], 0.74 / 0.52917721092, tolerance = 1e-6)
})

test_that("pyscf_M builds a Mole, or a periodic Cell when lattice vectors are given", {
  skip_if_no_pyscf()
  mol <- pyscf_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0)
  expect_s3_class(mol, "pyscf.gto.mole.Mole")
  expect_identical(mol$spin, 1L)                       # converted to int
  ref <- gto_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0)
  expect_true(gto_same_mol(mol, ref))
  cell <- pyscf_M(atom = "He 0 0 0", basis = "sto-3g", a = diag(3) * 4, verbose = 0)
  expect_s3_class(cell, "pyscf.pbc.gto.cell.Cell")
  expect_equal(cell$lattice_vectors(), diag(3) * 4 / 0.52917721092, tolerance = 1e-6)  # bohr
  expect_identical(pyscf_M, getExportedValue("RPySCF", "pyscf_M"))
})
