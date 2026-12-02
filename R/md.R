# Molecular dynamics
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module md: Molecular dynamics
#'
#' The Python module \code{pyscf.md} itself is loaded with \code{pyscf_import("md")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.md} has an R wrapper named \code{md_<Python name>} (2 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{md_NVE}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{md_NVE}}}{Velocity Verlet algorithm.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{md_set_seed}}}{Sets the seed for the random number generator used by the md module.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("md.distributions")}: \code{distributions}, \code{integrators}.
#'
#' @section Constants:
#' Module-level constants, read as \code{pyscf_import("md")$NAME}: \code{SEED}, \code{rng}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.md
#' @noMd
NULL

#' Velocity Verlet algorithm (\code{pyscf.md.NVE})
#'
#' Velocity Verlet algorithm R interface to the Python object \code{pyscf.md.NVE}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.md.NVE} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("md")$NVE(method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method lib$GradScanner or grad$rhf$GradientsBase instance, or
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.md.integrators.VelocityVerlet} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.md.integrators.VelocityVerlet} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_input} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$compute_kinetic_energy()}}{Compute the kinetic energy of the current frame}
#'   \item{\code{$dump_input(verbose = NULL)}}{Writes the time step \code{$dt}, the number of steps and the initial velocities \code{$veloc} to the output and returns \code{NULL}; \code{$veloc} must be set (it is \code{NULL} before \code{$kernel()}).}
#'   \item{\code{$kernel(veloc = NULL, steps = NULL, dump_flags = TRUE, verbose = NULL)}}{Runs the molecular dynamics simulation}
#'   \item{\code{$temperature()}}{Returns the temperature of the system}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{accel}}{ndarray. Current acceleration for the simulation. Values are given in atomic units (Bohr/a.u.^2). Dimensions is (natm, 3) such as [[x1, y1, z1], [x2, y2, z2], [x3, y3, z3]]. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{data_output}}{(Installed default: \code{NULL}.)}
#'   \item{\code{dt}}{(Installed default: \code{10}.)}
#'   \item{\code{ekin}}{(Installed default: \code{NULL}.)}
#'   \item{\code{epot}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frames}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_anyway}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{steps}}{(Installed default: \code{1}.)}
#'   \item{\code{time}}{(Installed default: \code{0}.)}
#'   \item{\code{trajectory_output}}{(Installed default: \code{NULL}.)}
#'   \item{\code{veloc}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.md.NVE} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Velocity Verlet algorithm
#'
#' Args:
#'     method : lib$GradScanner or grad$rhf$GradientsBase instance, or
#'     has nuc_grad_method method.
#'         Method by which to compute the energy gradients and energies
#'         in order to propagate the equations of motion. Realistically,
#'         it can be any callable object such that it returns the energy
#'         and potential energy gradient when given a mol.
#'
#' Attributes:
#'     accel : ndarray
#'         Current acceleration for the simulation. Values are given
#'         in atomic units (Bohr/a.u.^2). Dimensions is (natm, 3) such as
#'
#'          [[x1, y1, z1],
#'          [x2, y2, z2],
#'          [x3, y3, z3]]
#' }
#' @seealso \code{\link{pyscf.md}} for an overview of all \code{md} wrappers; \code{pyscf_import("md")$NVE} for direct access to the Python object.
#' @noMd
#' @export
md_NVE <- function(method, ...) {
  obj <- .pyscf_call("pyscf.md", "NVE", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Sets the seed for the random number generator used by the md module (\code{pyscf.md.set_seed})
#'
#' Sets the seed for the random number generator used by the md module R interface to the Python object \code{pyscf.md.set_seed}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.md.set_seed} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param seed Integer seed. Replaces the random number generator \code{md$rng} of the molecular dynamics module (\code{md <- pyscf_import("md")}) by a new NumPy generator with this seed. Functions with the default \code{rng = md$rng}, such as \code{md$distributions$MaxwellBoltzmannVelocity} (initial velocities), keep the generator that existed when the module was imported; pass \code{rng = md$rng} to them for reproducible results. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.md.set_seed} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Sets the seed for the random number generator used by the md module
#' }
#' @seealso \code{\link{pyscf.md}} for an overview of all \code{md} wrappers; \code{pyscf_import("md")$set_seed} for direct access to the Python object.
#' @noMd
#' @export
md_set_seed <- function(seed) {
  .pyscf_call("pyscf.md", "set_seed", .supplied_args())
}
