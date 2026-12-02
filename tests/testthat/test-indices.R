# Index helpers (R/indices.R) and integer conversion inside lists.

test_that("idx1 shifts 0-based values and keeps shapes", {
  expect_identical(idx1(c(0, 2)), c(1L, 3L))
  expect_identical(idx1(0L), 1L)
  m <- matrix(c(0, 1, 2, 3), 2)
  expect_identical(idx1(m), matrix(c(1L, 2L, 3L, 4L), 2))
  expect_identical(idx1(list(a = 0, b = c(1, 2))), list(a = 1L, b = c(2L, 3L)))
  expect_identical(idx1(c(x = 4)), c(x = 5L))
  expect_error(idx1(-1), "counted from the end")
  expect_error(idx1(0.5), "whole numbers")
  expect_error(idx1("a"), "numeric")
})

test_that("idx0 gives a Python list of ints, also for one index", {
  skip_if_no_pyscf()
  one <- idx0(1)
  expect_s3_class(one, "python.builtin.list")
  py_repr <- function(x) as.character(reticulate::py_str(x))
  expect_identical(py_repr(one), "[0]")
  expect_identical(py_repr(idx0(c(1, 3))), "[0, 2]")
  expect_identical(py_repr(idx0(list(1, c(1, 2)))), "[[0], [0, 1]]")  # e.g. UHF alpha/beta
  expect_error(idx0(0), "start at 1")
  expect_error(idx0(1.5), "whole numbers")
  types <- reticulate::py_eval("lambda l: [type(v).__name__ for v in l]")
  expect_identical(unlist(types(idx0(c(2, 5)))), c("int", "int"))
})

test_that("idx1 works on index results from PySCF", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  p <- idx1(mol$search_ao_label("O 2p"))
  expect_identical(p, c(3L, 4L, 5L))
  expect_true(all(grepl("O 2p", mol$ao_labels()[p])))
})

test_that("ao_by_atom and shells_by_atom give 1-based ranges per atom", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  ao <- ao_by_atom(mol)
  expect_identical(names(ao), c("O1", "H2", "H3"))
  expect_identical(ao, list(O1 = 1:5, H2 = 6L, H3 = 7L))
  sh <- shells_by_atom(mol)
  expect_identical(sh, list(O1 = 1:3, H2 = 4L, H3 = 5L))
  # consistent with PySCF's own per-shell atom index (0-based)
  for (a in seq_along(sh)) {
    for (s in sh[[a]]) expect_identical(mol$bas_atom(s - 1), a - 1L)
  }

  big <- gto_M(atom = water_atoms(), basis = "cc-pvdz", verbose = 0)
  ao <- ao_by_atom(big)
  expect_identical(sum(lengths(ao)), big$nao)
  expect_identical(unlist(ao, use.names = FALSE), seq_len(big$nao))
  lab <- big$ao_labels(base = 1)                    # "1 O 1s", ...
  atom_of <- as.integer(sub(" .*", "", trimws(lab)))
  expect_identical(lapply(ao, function(i) unique(atom_of[i])),
                   list(O1 = 1L, H2 = 2L, H3 = 3L))
  expect_identical(sum(lengths(shells_by_atom(big))), big$nbas)
  S <- big$intor("int1e_ovlp")
  expect_identical(dim(S[ao$O1, ao$H2]), c(14L, 5L))

  aos <- ao_by_atom(big, spinor = TRUE)
  expect_identical(sum(lengths(aos)), big$nao_2c())
})

test_that("frozen orbitals: counts, idx0() lists and plain R lists", {
  skip_if_no_pyscf()
  mol <- gto_M(atom = water_atoms(), basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol, conv_tol = 1e-12)
  mf$kernel()
  e <- function(...) cc_CCSD(mf, ...)$kernel()[[1]]
  py <- reticulate::py_run_string(paste(c(
    "from pyscf import gto, scf, cc",
    "import math",
    "h = 104.52 * math.pi / 360; r = 0.9572",
    "mol = gto.M(atom=[['O', (0, 0, 0)], ['H', (0, r*math.sin(h), r*math.cos(h))],",
    "                  ['H', (0, -r*math.sin(h), r*math.cos(h))]], basis='sto-3g', verbose=0)",
    "mf = scf.RHF(mol); mf.conv_tol = 1e-12; mf.kernel()",
    "e_f0 = cc.CCSD(mf, frozen=[0]).kernel()[0]",
    "e_f1 = cc.CCSD(mf, frozen=[1]).kernel()[0]"), collapse = "\n"), local = TRUE)
  e_count <- e(frozen = 1)                    # count: freeze 1 innermost orbital
  expect_lt(abs(e_count - py$e_f0), 1e-8)
  expect_lt(abs(e(frozen = idx0(1)) - py$e_f0), 1e-8)   # R orbital 1 = PySCF 0
  expect_lt(abs(e(frozen = idx0(2)) - py$e_f1), 1e-8)   # R orbital 2 = PySCF 1
  expect_lt(abs(e(frozen = list(0)) - py$e_f0), 1e-8)   # list of doubles is sent as [0]
  expect_gt(abs(e(frozen = idx0(2)) - e_count), 1e-3)   # index vs count differ
})
