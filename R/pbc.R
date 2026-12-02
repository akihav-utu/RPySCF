# Periodic boundary conditions (top level only)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module pbc: Periodic boundary conditions (top level only)
#'
#' The Python module \code{pyscf.pbc} itself is loaded with \code{pyscf_import("pbc")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.pbc} has an R wrapper named \code{pbc_<Python name>} (1 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of returned PySCF objects are called with \code{$}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{pbc_M}}}{This is a shortcut to build up Cell object.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("pbc.ao2mo")}: \code{ao2mo}, \code{cc}, \code{ci}, \code{df}, \code{dft}, \code{gto}, \code{lib}, \code{mp}, \code{scf}, \code{symm}, \code{tdscf}, \code{tools}, \code{x2c}.
#'
#' @section Constants:
#' Module-level constants, read as \code{pyscf_import("pbc")$NAME}: \code{DEBUG}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.pbc
#' @noMd
NULL

#' This is a shortcut to build up Cell object (\code{pyscf.pbc.M})
#'
#' This is a shortcut to build up Cell object. R interface to the Python object \code{pyscf.pbc.M}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.pbc.M} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.pbc.M} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' This is a shortcut to build up Cell object.
#'
#' Examples:
#'
#' > library(RPySCF)
#' > cell <- pbc_M(a = diag(3) * 4, atom = "He 1 1 1", basis = "6-31g")
#' }
#' @seealso \code{\link{pyscf.pbc}} for an overview of all \code{pbc} wrappers; \code{pyscf_import("pbc")$M} for direct access to the Python object.
#' @noMd
#' @export
pbc_M <- function(...) {
  .pyscf_call("pyscf.pbc", "M", .supplied_args())
}
