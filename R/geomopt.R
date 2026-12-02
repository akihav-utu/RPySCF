# Geometry optimization
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module geomopt: Geometry optimization
#'
#' The Python module \code{pyscf.geomopt} itself is loaded with \code{pyscf_import("geomopt")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.geomopt} has an R wrapper named \code{geomopt_<Python name>} (2 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of returned PySCF objects are called with \code{$}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{geomopt_as_pyscf_method}}}{Creat an wrapper for the given scan_function, to make it work as a pyscf gradients scanner.}
#'   \item{\code{\link{geomopt_optimize}}}{Optimize the geometry with geomeTRIC (or PyBerny if geomeTRIC is missing).}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("geomopt.addons")}: \code{addons}, \code{berny_solver}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.geomopt
#' @noMd
NULL

#' Creat an wrapper for the given scan_function, to make it work as a pyscf gradients scanner (\code{pyscf.geomopt.as_pyscf_method})
#'
#' Creat an wrapper for the given scan_function, to make it work as a pyscf gradients scanner. The wrapper can be passed to \code{optimize}. R interface to the Python object \code{pyscf.geomopt.as_pyscf_method}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.geomopt.as_pyscf_method} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param scan_function [mol] => (e_tot, grad)
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.geomopt.as_pyscf_method} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Creat an wrapper for the given scan_function, to make it work as a
#' pyscf gradients scanner. The wrapper can be passed to optimize.
#'
#' Args:
#'     scan_function : [mol] => (e_tot, grad)
#'
#' Examples::
#' > mol <- gto_M(atom = "H; H 1 1.2", basis = "ccpvdz")
#' > scan_fn <- scf_RHF(mol)$nuc_grad_method()$as_scanner()
#' > m <- geomopt_as_pyscf_method(mol, scan_fn)
#' > pyscf_import("geomopt.berny_solver")$kernel(m)
#' }
#' @seealso \code{\link{pyscf.geomopt}} for an overview of all \code{geomopt} wrappers; \code{pyscf_import("geomopt")$as_pyscf_method} for direct access to the Python object.
#' @noMd
#' @export
geomopt_as_pyscf_method <- function(mol, scan_function) {
  .pyscf_call("pyscf.geomopt", "as_pyscf_method", .supplied_args())
}

#' Optimize the geometry with geomeTRIC (or PyBerny if geomeTRIC is missing) (\code{pyscf.geomopt.optimize})
#'
#' Optimizes the molecular geometry for the given method and returns a new \code{Mole} object with the optimized geometry. It uses the geomeTRIC library if installed, otherwise pyberny; further arguments (e.g. \code{maxsteps}, \code{constraints}, \code{callback} or convergence parameters) are passed to that solver. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.geomopt.optimize}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.geomopt.optimize}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method The method whose energy is minimized: an SCF or post-SCF object with nuclear gradients (e.g. from \code{\link{scf_RHF}} or \code{\link{dft_RKS}}), a gradients object, or a gradients scanner. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.geomopt}} for an overview of all \code{geomopt} wrappers; \code{pyscf_import("geomopt")$optimize} for direct access to the Python object.
#' @noMd
#' @export
geomopt_optimize <- function(method, ...) {
  .pyscf_call("pyscf.geomopt", "optimize", .supplied_args())
}
