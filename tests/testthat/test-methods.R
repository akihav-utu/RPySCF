# Conversion layer for methods and attributes of PySCF objects (R/methods.R).

test_that("integer arguments of method calls are sent as int", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g", verbose = 0)
  # plain reticulate: the R double 0 reaches Python as 0.0 and fails
  raw <- reticulate::py_get_attr(mol, "atom_symbol")
  expect_error(raw(0), "integers")
  # converted: positional and named, from the int-name list (atm_id)
  expect_identical(mol$atom_symbol(0), "O")
  expect_identical(mol$atom_symbol(atm_id = 2), "H")
  # from the docstring type ('comp : int')
  expect_identical(dim(mol$intor("int1e_r", comp = 3)), c(3L, mol$nao, mol$nao))
  expect_identical(mol$search_ao_nr(0, 1, 0, 2), mol$search_ao_nr(0L, 1L, 0L, 2L))
  # from an int default (verbose = logger.DEBUG)
  mf <- scf_RHF(mol)
  mf$kernel()
  q <- mf$mulliken_pop(verbose = 0)[[2]]
  expect_equal(sum(q), 0, tolerance = 1e-10)
})

test_that("the conversion can be switched off", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  old <- options(RPySCF.convert_methods = FALSE)
  on.exit(options(old))
  expect_s3_class(mol$atom_symbol, "python.builtin.method")
  expect_error(mol$atom_symbol(0), "integers")
  expect_identical(mol$atom_symbol(0L), "O")
})

test_that("methods print their Python signature and int arguments", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  m <- mol$intor
  expect_s3_class(m, "pyscf_method")
  expect_s3_class(attr(m, "py_method"), "python.builtin.method")
  expect_output(print(m), "intor\\(intor, comp=None")
  expect_output(print(m), "Sent as Python int.*comp")
  expect_output(print(mol$atom_symbol), "atm_id")
  # class-valued attributes are not wrapped
  expect_s3_class(scf_RHF(mol)$DIIS, "python.builtin.type")
})

test_that("attribute assignment converts integers and warns on typos", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)
  mf$max_cycle <- 100
  expect_identical(mf$max_cycle, 100L)
  mf$conv_tol <- 1e-11
  expect_identical(mf$conv_tol, 1e-11)
  expect_warning(mf$conv_tl <- 1e-10, "not an attribute")

  # spin set by assignment on a module-object Mole, then used in UHF
  oh <- gto$Mole()                  # unbuilt; all attributes assigned from R
  oh$atom <- oh_radical
  oh$basis <- "6-31g"
  oh$verbose <- 0
  oh$spin <- 1
  invisible(oh$build())
  expect_identical(oh$spin, 1L)
  expect_identical(oh$verbose, 0L)
  e_assign <- scf$UHF(oh)$kernel()
  e_wrap <- scf_UHF(gto_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0))$kernel()
  expect_lt(abs(e_assign - e_wrap), 1e-8)
})

test_that("chained calls, R matrices and method values pass through", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "6-31g", verbose = 0)
  e_df <- scf$RHF(mol)$density_fit()$run()$e_tot
  expect_true(is.numeric(e_df))
  mf <- scf_RHF(mol)
  e <- mf$kernel()
  dm <- mf$make_rdm1() + 0                         # an R matrix
  expect_lt(abs(mf$energy_tot(dm = dm) - e), 1e-10)
  expect_lt(abs(mf$energy_tot(dm) - e), 1e-10)     # positional
  # a method value assigned to another object goes back as the Python method
  mf2 <- scf_RHF(mol)
  mf2$get_hcore <- mf$get_hcore
  expect_lt(abs(mf2$kernel() - e), 1e-8)
  # UHF quantities: 3-D R array back into a method
  uhf <- scf_UHF(gto_M(atom = oh_radical, basis = "6-31g", spin = 1, verbose = 0))
  e_u <- uhf$kernel()
  expect_lt(abs(uhf$energy_tot(dm = uhf$make_rdm1()) - e_u), 1e-10)
})
