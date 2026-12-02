# Internal helpers used by the generated wrappers (R/gto.R, R/scf.R, ...).
# They turn R arguments into the Python types that PySCF expects.

.cache <- new.env(parent = emptyenv())

# Python module by full dotted name, imported once per session.
.pyscf_module <- function(name) {
  mod <- .cache[[name]]
  if (is.null(mod)) {
    mod <- reticulate::import(name)
    .pyscf_set_tmpdir()
    assign(name, mod, envir = .cache)
  }
  mod
}

.numpy <- function() {
  np <- .cache[["numpy_noconvert"]]
  if (is.null(np)) {
    np <- reticulate::import("numpy", convert = FALSE)
    assign("numpy_noconvert", np, envir = .cache)
  }
  np
}

# Whole-number doubles -> integer, so that Python receives an int. Plain R
# lists are converted element by element (e.g. frozen = list(0) -> [0]).
.as_int_if_whole <- function(x) {
  if (is.list(x) && !is.data.frame(x) && !inherits(x, "python.builtin.object")) {
    nms <- names(x)
    x <- lapply(x, .as_int_if_whole)
    names(x) <- nms
    return(x)
  }
  if (is.double(x) && length(x) > 0L && all(is.finite(x)) &&
      all(x == round(x)) && all(abs(x) <= .Machine$integer.max)) {
    storage.mode(x) <- "integer"
  }
  x
}

# Arguments and attributes that PySCF expects as 1-d NumPy arrays (it uses
# array operations or attributes such as .size or .dtype on them). A plain R
# vector of length > 1 would arrive as a Python list, so for these names a
# numeric vector is sent as a 1-d array (also the vectors in a list, e.g. the
# alpha and beta occupations of a UHF mo_occ). Integer-valued ones (ao_loc,
# orbsym) are sent as integer arrays.
.array_1d_names <- c("mo_occ", "mo_energy", "radii", "atomic_radii", "rads",
                     "charges", "energy", "zeta", "mass_table", "hdiag",
                     "env", "env1", "env2", "pre_env", "ao_loc", "orbsym")
.int_array_1d_names <- c("ao_loc", "orbsym")

.as_array_1d <- function(x, name) {
  if (is.atomic(x) && !is.array(x) && is.null(dim(x)) && length(x) >= 1L &&
      (is.numeric(x) || is.logical(x))) {
    if (name %in% .int_array_1d_names) x <- .as_int_if_whole(x)
    return(as.array(x))
  }
  if (is.list(x) && !is.data.frame(x) && !inherits(x, "python.builtin.object")) {
    nms <- names(x)
    x <- lapply(x, .as_array_1d, name = name)
    names(x) <- nms
  }
  x
}

# R matrices/arrays are column-major. Pass them to PySCF as C-contiguous
# (row-major) NumPy arrays, which is what PySCF's C routines assume.
# `name` is the Python argument or attribute name, if known.
.as_py_arg <- function(x, name = "") {
  # a converted method (R/methods.R) goes back to Python as the method itself
  if (inherits(x, "pyscf_method")) return(attr(x, "py_method"))
  if (nzchar(name) && name %in% .array_1d_names) x <- .as_array_1d(x, name)
  if (is.array(x) && (is.numeric(x) || is.complex(x) || is.logical(x))) {
    return(.numpy()$ascontiguousarray(x))
  }
  # plain R lists (e.g. a pair of alpha/beta matrices): convert the elements
  if (is.list(x) && !is.data.frame(x) &&
      !inherits(x, "python.builtin.object") && length(x) > 0L) {
    nms <- names(x)
    x <- lapply(x, .as_py_arg)
    names(x) <- nms
  }
  x
}

.to_py_args <- function(args, int_args = character()) {
  if (!length(args)) return(args)
  nms <- names(args)
  if (is.null(nms)) nms <- rep("", length(args))
  for (i in seq_along(args)) {
    if (is.null(args[[i]])) next
    if (nzchar(nms[i]) && nms[i] %in% int_args) {
      args[[i]] <- .as_int_if_whole(args[[i]])
    }
    args[[i]] <- .as_py_arg(args[[i]], nms[i])
  }
  args
}

# Arguments that the caller of a wrapper actually supplied (formals that
# were given, plus anything in `...`). Formals left at their R default are
# not passed, so Python applies its own defaults.
.supplied_args <- function(dots = TRUE) {
  # sys.parent() (not -1) so that this also works when the call is
  # evaluated lazily as a promise inside another function.
  env <- parent.frame()
  frame <- sys.parent()
  fn <- sys.function(frame)
  mc <- match.call(fn, sys.call(frame), expand.dots = FALSE,
                   envir = parent.frame(2L))
  nms <- setdiff(as.character(names(mc)[-1L]), c("", "..."))
  args <- if (length(nms)) mget(nms, envir = env) else list()
  if (dots && "..." %in% names(formals(fn))) {
    args <- c(args, eval(quote(list(...)), env))
  }
  args
}

# Call module.name(**args) in Python.
.pyscf_call <- function(module, name, args, int_args = character()) {
  f <- reticulate::py_get_attr(.pyscf_module(module), name)
  do.call(f, .to_py_args(args, int_args))
}

.py_attr_is_int <- function(obj, name) {
  f <- .cache[["attr_is_int"]]
  if (is.null(f)) {
    f <- reticulate::py_eval(
      "lambda o, n: (lambda v: isinstance(v, int) and not isinstance(v, bool))(getattr(o, n, None))",
      convert = TRUE)
    assign("attr_is_int", f, envir = .cache)
  }
  isTRUE(f(obj, name))
}

# Set attributes on a PySCF object (like Python's obj.set(**attrs)).
# A whole-number double is sent as int when the attribute currently holds
# an int; unknown attribute names give a warning (they are still set).
.pyscf_set <- function(obj, attrs) {
  if (!length(attrs)) return(obj)
  nms <- names(attrs)
  if (is.null(nms) || any(!nzchar(nms))) {
    stop("All attributes passed through '...' must be named.", call. = FALSE)
  }
  for (nm in nms) {
    val <- attrs[[nm]]
    if (!reticulate::py_has_attr(obj, nm)) {
      warning(sprintf("'%s' is not an attribute of %s; setting it anyway.",
                      nm, class(obj)[1L]), call. = FALSE)
    } else if (.py_attr_is_int(obj, nm)) {
      val <- .as_int_if_whole(val)
    }
    reticulate::py_set_attr(obj, nm, .as_py_arg(val, nm))
  }
  obj
}
