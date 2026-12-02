#' PySCF Python modules
#'
#' These objects are the PySCF Python modules themselves, imported with
#' \pkg{reticulate}. Every attribute of the Python module is available with
#' its original name through `$`, so Python code translates line by line:
#'
#' | Python | R |
#' |---|---|
#' | `from pyscf import gto, scf` | `library(RPySCF)` |
#' | `mol = gto.M(atom='H 0 0 0; H 0 0 0.74')` | `mol <- gto$M(atom = "H 0 0 0; H 0 0 0.74")` |
#' | `mf = scf.RHF(mol)` | `mf <- scf$RHF(mol)` |
#' | `e = mf.kernel()` | `e <- mf$kernel()` |
#' | `mf.mo_energy` | `mf$mo_energy` |
#'
#' The modules are loaded lazily: Python starts only when a module is first
#' used. Results are converted to R automatically (NumPy arrays become R
#' matrices or arrays, tuples and lists become R lists).
#'
#' Methods and attributes of the returned PySCF objects (`mol$intor(...)`,
#' `mf$max_cycle <- 100`) convert R numbers and matrices automatically; see
#' [pyscf_conversion]. Module-level functions such as `gto$M` do not.
#'
#' Calling the module functions directly passes R values to Python unchanged. Note
#' that an R number such as `1` is a double and becomes a Python `float`;
#' write `1L` where PySCF expects an `int` (`charge`, `spin`, `verbose`,
#' `max_cycle`, ...). The generated wrappers such as [gto_M()] and
#' [scf_RHF()] do this conversion for you.
#'
#' PySCF uses 0-based indices (atoms, shells, orbitals); they are not
#' shifted when crossing into R (see [pyscf_indices] for conversion
#' helpers). PySCF objects are references: modifying
#' `mol$basis` changes the Python object in place, and `mol$build()` must
#' be called afterwards, exactly as in Python.
#'
#' The modules [gto] and [scf] have their own overview pages (`?gto`,
#' `?scf`) listing all their wrapper functions by topic. Wrappers for 27
#' further PySCF modules (`dft_RKS()`, `cc_CCSD()`, ...) are listed in
#' [pyscf_wrapped_modules]. Submodules (for example `scf.hf`, `gto.basis`)
#' and unwrapped modules (for example `lib`) are loaded with [pyscf_import()].
#' `pyscf.df` is deliberately not exported as `df`, because that would mask
#' [stats::df()]. See `vignette("translating-pyscf", package = "RPySCF")`
#' for a guide to translating PySCF Python code into R.
#'
#' @format Python module objects (class `python.builtin.module`).
#' @name pyscf_modules
#' @aliases pyscf lib
#' @seealso [gto], [scf], [pyscf_import()]
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto$M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0L)
#' mf <- scf$RHF(mol)
#' mf$kernel()
#' pyscf$`__version__`
NULL

#' @rdname pyscf_modules
#' @usage pyscf
#' @export
pyscf <- NULL

# documented in R/gto.R (generated overview page ?gto)
#' @export
gto <- NULL

# documented in R/scf.R (generated overview page ?scf)
#' @export
scf <- NULL

#' @rdname pyscf_modules
#' @usage lib
#' @export
lib <- NULL

.pyscf_load_error <- function(e) {
  stop(
    "The Python module 'pyscf' could not be imported.\n",
    "Point reticulate to a Python that has PySCF installed, e.g.\n",
    "  Sys.setenv(RETICULATE_PYTHON = \"/path/to/python\")  # before loading RPySCF\n",
    "or install it into the current Python with\n",
    "  reticulate::py_install(\"pyscf\")\n",
    "Original error: ", conditionMessage(e),
    call. = FALSE
  )
}

# PySCF's scratch directory (lib.param.TMPDIR). Every SCF object creates a
# checkpoint file there at construction; it is removed only when the Python
# object is garbage collected or Python exits, and reticulate does not shut
# Python down when R exits. With the default (the system temp directory) the
# files are left behind. They are redirected into R's per-session tempdir(),
# which R deletes at exit. A directory chosen by the user (PYSCF_TMPDIR or a
# PySCF config file) is kept; options(RPySCF.tmpdir = FALSE) switches this
# off and options(RPySCF.tmpdir = "<dir>") selects another directory.
.pyscf_set_tmpdir <- function() {
  if (isTRUE(.cache[["tmpdir_done"]])) return(invisible(FALSE))
  assign("tmpdir_done", TRUE, envir = .cache)
  opt <- getOption("RPySCF.tmpdir", TRUE)
  if (isFALSE(opt)) return(invisible(FALSE))
  target <- if (is.character(opt) && length(opt) == 1L) opt else tempdir()
  param <- reticulate::import("pyscf.lib.parameters", convert = TRUE)
  if (!is.character(opt)) {
    os_path <- reticulate::import("os.path", convert = TRUE)
    tf <- reticulate::import("tempfile", convert = TRUE)
    current <- os_path$realpath(param$TMPDIR)
    if (!identical(current, os_path$realpath(tf$gettempdir())))
      return(invisible(FALSE))   # chosen by the user: keep it
  }
  dir.create(target, showWarnings = FALSE, recursive = TRUE)
  reticulate::py_set_attr(param, "TMPDIR", normalizePath(target))
  invisible(TRUE)
}

.onLoad <- function(libname, pkgname) {
  # Declare the Python dependencies. This does not start Python. reticulate
  # uses the declaration only when it has to create a managed environment,
  # i.e. when no other Python (RETICULATE_PYTHON, use_python(), ...) is set.
  # PySCF is pinned to 2.15.0, the version the help pages are generated
  # from: PyPI has no macOS arm64 (Apple silicon) wheel of PySCF 2.15.1, so
  # an unpinned request would try, and fail, to compile 2.15.1 from source.
  try(reticulate::py_require(c("pyscf==2.15.0", "numpy")), silent = TRUE)

  delay <- list(on_load = .pyscf_set_tmpdir, on_error = .pyscf_load_error)
  pyscf <<- reticulate::import("pyscf", delay_load = delay)
  gto <<- reticulate::import("pyscf.gto", delay_load = delay)
  scf <<- reticulate::import("pyscf.scf", delay_load = delay)
  lib <<- reticulate::import("pyscf.lib", delay_load = delay)
}

#' Import a PySCF submodule
#'
#' Imports any PySCF submodule, for those not exported as R objects
#' (see [pyscf_modules]).
#'
#' @param module Name of the submodule, with or without the leading
#'   `"pyscf."`, e.g. `"dft"`, `"gto.basis"` or `"pyscf.scf.hf"`.
#' @param convert Logical; convert results to R objects automatically
#'   (see [reticulate::import()]).
#' @param delay_load Logical; delay loading until the module is first used.
#' @return A Python module object.
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' dft <- pyscf_import("dft")
#' hf <- pyscf_import("scf.hf")
pyscf_import <- function(module, convert = TRUE, delay_load = FALSE) {
  stopifnot(is.character(module), length(module) == 1L, nzchar(module))
  if (!grepl("^pyscf(\\.|$)", module)) module <- paste0("pyscf.", module)
  if (isTRUE(delay_load))
    delay_load <- list(on_load = .pyscf_set_tmpdir)
  mod <- reticulate::import(module, convert = convert, delay_load = delay_load)
  if (isFALSE(delay_load)) .pyscf_set_tmpdir()
  mod
}

#' Check whether PySCF can be used
#'
#' @return `pyscf_available()` returns `TRUE` if Python and the `pyscf`
#'   module can be loaded. `pyscf_version()` returns the PySCF version
#'   string.
#' @export
#' @examples
#' pyscf_available()
pyscf_available <- function() {
  isTRUE(tryCatch(reticulate::py_module_available("pyscf"),
                  error = function(e) FALSE))
}

#' @rdname pyscf_available
#' @export
pyscf_version <- function() {
  reticulate::py_to_r(reticulate::py_get_attr(pyscf, "__version__"))
}
