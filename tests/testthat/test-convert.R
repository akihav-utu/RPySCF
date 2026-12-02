test_that("numeric vectors for 1-d array arguments are sent as NumPy arrays", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
               basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)
  invisible(mf$kernel())
  occ <- c(2, 2, 2, 2, 2, 0, 0)
  # wrapper argument
  expect_equal(cc_CCSD(mf, mo_occ = occ)$kernel()[[1]],
               cc_CCSD(mf, mo_occ = as.array(occ))$kernel()[[1]])
  # method argument
  expect_equal(mf$make_rdm1(mf$mo_coeff, occ), mf$make_rdm1())
  # attribute
  mf2 <- scf_RHF(mol)
  mf2$mo_occ <- occ
  expect_s3_class(reticulate::py_get_attr(mf2, "mo_occ"), "numpy.ndarray")
  # integer array (ao_loc), from a double vector
  v <- as.numeric(gto_ao_loc_nr(mol))
  expect_equal(gto_offset_nr_by_atom(mol, ao_loc = v), gto_offset_nr_by_atom(mol))
  # vectors inside a list (alpha, beta)
  mfu <- scf_UHF(mol)
  invisible(mfu$kernel())
  o <- c(1, 1, 1, 1, 1, 0, 0)
  expect_equal(cc_UCCSD(mfu, mo_occ = list(o, o))$kernel()[[1]],
               cc_UCCSD(mfu)$kernel()[[1]], tolerance = 1e-8)
  # other arguments are unchanged: a vector is still a Python list
  expect_identical(.as_py_arg(c(1, 2), "frozen"), c(1, 2))
})
