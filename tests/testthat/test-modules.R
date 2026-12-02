test_that("PySCF modules are exported with their Python names", {
  skip_if_no_pyscf()
  for (m in list(pyscf, gto, scf, lib)) {
    expect_s3_class(m, "python.builtin.module")
  }
  expect_true(reticulate::py_has_attr(gto, "M"))
  expect_true(reticulate::py_has_attr(scf, "RHF"))
  expect_match(pyscf_version(), "^[0-9]+\\.[0-9]+")
})

test_that("pyscf_import() loads other submodules", {
  skip_if_no_pyscf()
  dft <- pyscf_import("dft")
  expect_true(reticulate::py_has_attr(dft, "RKS"))
  expect_identical(
    reticulate::py_to_r(reticulate::py_get_attr(pyscf_import("pyscf.scf.hf"), "__name__")),
    "pyscf.scf.hf")
})

test_that("whole-number doubles become integers only where requested", {
  expect_identical(RPySCF:::.as_int_if_whole(2), 2L)
  expect_identical(RPySCF:::.as_int_if_whole(c(1, 2)), c(1L, 2L))
  expect_identical(RPySCF:::.as_int_if_whole(0.5), 0.5)
  expect_identical(RPySCF:::.as_int_if_whole("a"), "a")
  args <- RPySCF:::.to_py_args(list(spin = 1, conv_tol = 1), int_args = "spin")
  expect_identical(args$spin, 1L)
  expect_identical(args$conv_tol, 1)
})

test_that("R matrices are sent as C-contiguous NumPy arrays", {
  skip_if_no_pyscf()
  m <- matrix(as.numeric(1:6), 2, 3)
  a <- RPySCF:::.as_py_arg(m)
  expect_s3_class(a, "numpy.ndarray")
  expect_true(reticulate::py_to_r(a$flags$c_contiguous))
  expect_identical(reticulate::py_to_r(a), m)
  expect_identical(RPySCF:::.as_py_arg(1:3), 1:3)     # plain vectors unchanged
})

test_that("only supplied arguments are passed to Python", {
  f <- function(a = 1, b = NULL, ...) RPySCF:::.supplied_args()
  expect_length(f(), 0L)
  expect_identical(f(b = 2), list(b = 2))
  expect_identical(f(3, x = 4), list(a = 3, x = 4))
  expect_identical(f(b = NULL), list(b = NULL))
})
