#' Convert between PySCF's 0-based and R's 1-based indices
#'
#' PySCF counts atoms, shells, atomic orbitals (AOs) and molecular orbitals
#' from 0; R counts from 1. RPySCF passes index *values* between the two
#' unchanged, because a number cannot be identified as an index or a count
#' (in PySCF, `frozen = 1` freezes one orbital, while `frozen = [1]` freezes
#' orbital number 1). These helpers make the conversion explicit where it is
#' wanted:
#'
#' * `idx1()` turns 0-based PySCF index values into 1-based R indices, e.g.
#'   the result of `mol$search_ao_label()`.
#' * `idx0()` turns 1-based R indices into a 0-based Python *list* of
#'   integers, to pass to PySCF (e.g. `frozen = idx0(1)`). The result is
#'   always a list, even for one index; a plain R `c(0)` would reach Python
#'   as the number 0 (a count), not as the list `[0]`.
#' * `ao_by_atom()` gives the AOs of each atom as 1-based index vectors, from
#'   `mol$aoslice_by_atom()` (whose columns are half-open 0-based ranges).
#' * `shells_by_atom()` gives the shells of each atom in the same way.
#'
#' Array *positions* need no conversion: a NumPy array arrives in R with the
#' same layout, and Python's `C[0, 0]` is R's `C[1, 1]`. Some PySCF functions
#' choose their convention through a `base` argument, with different
#' defaults: `ao_labels(base = 0)`, but `mcscf_sort_mo(..., base = 1)`. Read
#' the help page of the PySCF function when in doubt.
#'
#' @param x For `idx1()`: 0-based index values (a number, vector, matrix,
#'   NumPy array or a list of these). For `idx0()`: 1-based R indices (a
#'   vector, or a list of vectors for nested lists such as the alpha and
#'   beta parts of `frozen` in unrestricted methods).
#' @param mol A built PySCF `Mole` (or periodic `Cell`) object.
#' @param spinor Logical; for relativistic two-component (spinor) AOs use
#'   `mol$aoslice_2c_by_atom()` instead of the default AO layout of `mol`
#'   (spherical or Cartesian, following `mol$cart`).
#' @return `idx1()`: an integer vector, matrix or list with the same shape as
#'   `x`. `idx0()`: a Python list of Python ints (nested for list input).
#'   `ao_by_atom()`, `shells_by_atom()`: a named list with one integer vector
#'   per atom (names like `"O1"`, `"H2"`, from the atom symbol and its
#'   1-based number).
#' @seealso [pyscf_conversion] for the conversion of arguments and results,
#'   and `vignette("translating-pyscf", package = "RPySCF")`.
#' @name pyscf_indices
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "sto-3g", verbose = 0)
#' S <- mol$intor("int1e_ovlp")
#' mol$search_ao_label("O 2p")              # 0-based: 2 3 4
#' p <- idx1(mol$search_ao_label("O 2p"))   # 1-based: 3 4 5
#' S[p, p]
#' ao <- ao_by_atom(mol)                    # list(O1 = 1:5, H2 = 6, H3 = 7)
#' S[ao$O1, ao$H2]
#' shells_by_atom(mol)
#' mf <- scf_RHF(mol)
#' mf$kernel()
#' cc_CCSD(mf, frozen = idx0(1))$kernel()[[1]]   # freeze the O 1s orbital
NULL

.check_index_input <- function(x, what) {
  if (!is.numeric(x)) {
    stop(sprintf("%s must be numeric, not %s.", what, class(x)[1L]), call. = FALSE)
  }
  if (anyNA(x) || any(!is.finite(x)) || any(x != round(x))) {
    stop(sprintf("%s must contain whole numbers only.", what), call. = FALSE)
  }
}

#' @rdname pyscf_indices
#' @export
idx1 <- function(x) {
  if (inherits(x, "python.builtin.object")) x <- reticulate::py_to_r(x)
  if (is.list(x) && !is.data.frame(x)) {
    nms <- names(x)
    x <- lapply(x, idx1)
    names(x) <- nms
    return(x)
  }
  .check_index_input(x, "idx1(): the index values")
  if (any(x < 0)) {
    stop("idx1(): negative values are Python indices counted from the end ",
         "and have no 1-based equivalent; convert them first.", call. = FALSE)
  }
  d <- dim(x)
  nms <- names(x)
  out <- as.integer(x) + 1L
  if (length(d) > 1L) dim(out) <- d          # keep matrices and arrays
  names(out) <- nms
  out
}

#' @rdname pyscf_indices
#' @export
idx0 <- function(x) {
  to_list <- function(v) {
    if (is.list(v)) return(lapply(v, to_list))
    .check_index_input(v, "idx0(): the R indices")
    if (any(v < 1)) {
      stop("idx0(): R indices start at 1; got ", paste(v[v < 1], collapse = ", "),
           ".", call. = FALSE)
    }
    as.list(as.integer(v) - 1L)                # a list, even for one element
  }
  reticulate::r_to_py(to_list(x))
}

.per_atom_ranges <- function(mol, cols, what) {
  sl <- as.matrix(reticulate::py_get_attr(mol, what)())
  natm <- mol$natm
  syms <- vapply(seq_len(natm) - 1L, function(i) mol$atom_symbol(i), "")
  out <- lapply(seq_len(natm), function(i) {
    start <- sl[i, cols[1L]]
    stop <- sl[i, cols[2L]]                     # half-open [start, stop)
    if (stop > start) seq.int(start + 1L, stop) else integer()
  })
  names(out) <- paste0(syms, seq_len(natm))
  out
}

#' @rdname pyscf_indices
#' @export
ao_by_atom <- function(mol, spinor = FALSE) {
  what <- if (isTRUE(spinor)) "aoslice_2c_by_atom" else "aoslice_by_atom"
  .per_atom_ranges(mol, c(3L, 4L), what)
}

#' @rdname pyscf_indices
#' @export
shells_by_atom <- function(mol) {
  .per_atom_ranges(mol, c(1L, 2L), "aoslice_by_atom")
}
