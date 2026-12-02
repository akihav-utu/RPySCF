#' Argument conversion for methods and attributes of PySCF objects
#'
#' Methods of PySCF objects are called with `$` and their Python names, as
#' in Python: `mol$intor("int1e_ovlp")`, `mf$kernel()`. RPySCF converts the
#' arguments of these calls in the same way as the generated wrappers:
#'
#' * A whole number is sent as a Python `int` when the method expects one.
#'   That is the case when the parameter has an `int` default, its docstring
#'   declares the type `int`, or the parameter has no default (or the default
#'   `None`) and its name is a known integer argument (`l`, `atm_id`, `ncas`,
#'   `frozen`, ...). Without this,
#'   `mol$atom_symbol(0)` fails in Python with "list indices must be
#'   integers", because the R number `0` is a double.
#' * R matrices and arrays, also inside plain lists, are sent as C-contiguous
#'   NumPy arrays.
#'
#' Attribute assignment converts too: `mf$max_cycle <- 100` stores the Python
#' `int` 100 when the attribute currently holds an `int`. Assigning to a name
#' that is not an attribute of the object gives a warning, which catches
#' typing errors such as `mf$conv_tl <- 1e-10`; the attribute is still set,
#' as in Python.
#'
#' This applies to every object derived from the PySCF base class
#' `pyscf.lib.misc.StreamObject`, which includes `Mole`, all SCF and
#' Kohn-Sham objects and most PySCF solvers. Results are returned as
#' reticulate converts them; nothing changes in the Python objects
#' themselves.
#'
#' Printing a method without calling it (`mol$intor`) shows its Python
#' signature, the first line of its docstring and the arguments that are
#' sent as `int`. The unconverted Python method is available with
#' `reticulate::py_get_attr(mol, "intor")`, for example for
#' `reticulate::py_help()`.
#'
#' Set `options(RPySCF.convert_methods = FALSE)` to switch the conversion
#' off; `$` and `$<-` then behave exactly as plain reticulate.
#'
#' @section Indices:
#' Array *positions* need no conversion: NumPy arrays arrive as R arrays with
#' the same layout, so Python's `C[0, 0]` is R's `C[1, 1]` and `C[:, :5]` is
#' `C[, 1:5]`. Index *values*, i.e. numbers that denote an atom, shell, AO or
#' orbital, are passed unchanged in both directions and stay 0-based, as in
#' PySCF: `mol$search_ao_label("O 2p")` returns `2 3 4`, and
#' `mol$atom_symbol(0)` is the first atom. They are not shifted
#' automatically, because a number cannot be identified as an index or a
#' count. For example, PySCF's `frozen = 1` freezes one orbital (a count),
#' while `frozen = [1]` freezes orbital number 1 (an index). PySCF itself is
#' not uniform either: `ao_labels()` uses `base = 0`, but `mcscf_sort_mo()`
#' uses `base = 1`.
#'
#' The helpers in [pyscf_indices] make the conversion explicit:
#' `idx1()` (PySCF index values to 1-based R indices), `idx0()` (1-based R
#' indices to a 0-based Python list), `ao_by_atom()` and `shells_by_atom()`
#' (1-based AO and shell indices of each atom).
#'
#' Two R-specific points for index lists such as `frozen`:
#' * A length-one R vector is a scalar in Python, so `frozen = c(0)` means
#'   "freeze 0 orbitals", not "freeze orbital 0". Use `frozen = idx0(1)`
#'   (the R orbital 1) or `frozen = list(0)`.
#' * Whole numbers inside plain R lists are sent as `int`, so `list(0)` and
#'   `list(0L)` both arrive as the Python list `[0]`.
#'
#' A plain R vector of length > 1 normally arrives in Python as a list. For
#' arguments and attributes that PySCF uses as 1-d NumPy arrays (`mo_occ`,
#' `mo_energy`, `ao_loc`, `orbsym`, `radii`, `atomic_radii`, `rads`, `charges`,
#' `energy`, `zeta`, `mass_table`, `hdiag`, `env`, `env1`, `env2`, `pre_env`),
#' RPySCF sends a numeric vector as a 1-d array instead (`ao_loc` and `orbsym`
#' as integer arrays), also the vectors in a list such as
#' `mo_occ = list(occ_alpha, occ_beta)`. So `mo_occ = c(2, 2, 0)` works in
#' wrapper calls, method calls and `mf$mo_occ <- c(2, 2, 0)`.
#'
#' @param x A PySCF object.
#' @param name Attribute or method name.
#' @param value Value to assign.
#' @param ... Ignored.
#' @return `$` returns the attribute value; for a method, an R function of
#'   class `pyscf_method` that converts its arguments and calls the Python
#'   method. `$<-` returns `x` (the Python object is modified in place).
#' @name pyscf_conversion
#' @seealso [pyscf_modules], [gto_M()], [scf_RHF()]
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "6-31g", verbose = 0)
#' mol$atom_symbol(0)                     # 0 is sent as int
#' dim(mol$intor("int1e_r", comp = 3))    # comp = 3 is sent as int
#' mol$intor                              # signature and int arguments
#' mf <- scf_RHF(mol)
#' mf$max_cycle <- 100                    # stored as Python int
#' mf$kernel()
NULL

.convert_methods <- function() {
  !isFALSE(getOption("RPySCF.convert_methods"))
}

.helpers <- function() {
  h <- .cache[["helpers"]]
  if (is.null(h)) {
    h <- reticulate::import_from_path(
      "rpyscf_helpers", path = system.file("python", package = "RPySCF"),
      convert = TRUE)
    assign("helpers", h, envir = .cache)
  }
  h
}

.method_info <- function(method) {
  info <- .helpers()$method_info(method)
  list(positional = as.character(unlist(info$positional)),
       params = as.character(unlist(info$params)),
       required = as.character(unlist(info$required)),
       none_default = as.character(unlist(info$none_default)),
       ints = as.character(unlist(info$ints)),
       kwargs = isTRUE(info$kwargs))
}

# Convert the arguments of one method call. Unnamed arguments are matched
# to the positional parameters in order, as Python does.
.method_args <- function(method, args) {
  if (!length(args)) return(args)
  info <- .method_info(method)
  nms <- names(args)
  if (is.null(nms)) nms <- rep("", length(args))
  pos <- 0L
  for (i in seq_along(args)) {
    nm <- nms[i]
    if (!nzchar(nm)) {
      pos <- pos + 1L
      nm <- if (pos <= length(info$positional)) info$positional[pos] else ""
    }
    if (is.null(args[[i]])) next
    int_like <- nzchar(nm) && (
      nm %in% info$ints ||
        (nm %in% .pyscf_int_names &&
           (nm %in% info$required || nm %in% info$none_default ||
              !nm %in% info$params)))
    if (int_like) args[[i]] <- .as_int_if_whole(args[[i]])
    args[[i]] <- .as_py_arg(args[[i]], nm)
  }
  args
}

.pyscf_method <- function(method, name) {
  f <- function(...) {
    do.call(method, .method_args(method, list(...)))
  }
  attr(f, "py_method") <- method
  attr(f, "name") <- name
  class(f) <- c("pyscf_method", "function")
  f
}

#' @rdname pyscf_conversion
#' @method $ pyscf.lib.misc.StreamObject
#' @export
`$.pyscf.lib.misc.StreamObject` <- function(x, name) {
  value <- NextMethod()
  if (inherits(value, "python.builtin.method") && .convert_methods()) {
    return(.pyscf_method(value, name))
  }
  value
}

#' @rdname pyscf_conversion
#' @method $<- pyscf.lib.misc.StreamObject
#' @export
`$<-.pyscf.lib.misc.StreamObject` <- function(x, name, value) {
  if (!.convert_methods()) return(NextMethod())
  .pyscf_set(x, stats::setNames(list(value), name))
  x
}

#' @rdname pyscf_conversion
#' @method print pyscf_method
#' @export
print.pyscf_method <- function(x, ...) {
  method <- attr(x, "py_method")
  s <- .helpers()$method_summary(method)
  cat(sprintf("<PySCF method> %s%s\n", s[[1]], s[[2]]))
  if (nzchar(s[[3]])) cat(" ", s[[3]], "\n")
  info <- .method_info(method)
  ints <- union(info$ints, intersect(c(info$required, info$none_default),
                                     .pyscf_int_names))
  if (length(ints)) {
    cat("  Sent as Python int (whole numbers):", paste(ints, collapse = ", "), "\n")
  }
  invisible(x)
}
