# Multireference perturbation theory (NEVPT2)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module mrpt: Multireference perturbation theory (NEVPT2)
#'
#' The Python module \code{pyscf.mrpt} itself is loaded with \code{pyscf_import("mrpt")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.mrpt} has an R wrapper named \code{mrpt_<Python name>} (3 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{mrpt_NEVPT}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{mrpt_NEVPT}}}{Strongly contracted NEVPT2.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{mrpt_sc_nevpt}}, \code{\link{mrpt_NEVPT2}}}{Deprecated.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("mrpt.caspt2")}: \code{caspt2}, \code{dfnevpt2}, \code{nevpt2}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.mrpt
#' @noMd
NULL

#' Strongly contracted NEVPT2 (\code{pyscf.mrpt.NEVPT})
#'
#' Strongly contracted NEVPT2 R interface to the Python object \code{pyscf.mrpt.NEVPT}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mrpt.NEVPT} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mc}, \code{root}, \code{density_fit} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mrpt")$NEVPT(mc, root, density_fit)$set(...)}.
#' Whole numbers given for \code{root} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc A converged CASCI or CASSCF object, e.g. \code{mcscf_CASSCF(mf, 4, 4)$run()}; its orbitals, CI vector and settings are copied into the NEVPT2 object. [Taken from pyscf help prose]
#' @param root int. To control which state to compute if multiple roots or state-average wfn were calculated in CASCI/CASSCF. PySCF default: \code{0L}.
#' @param density_fit Logical. Has an effect only when \code{mc} is a density-fitted CASSCF/CASCI object whose SCF object also uses density fitting (e.g. from \code{\link{mcscf_DFCASSCF}}, or from \code{\link{mcscf_CASSCF}} applied to a density-fitted SCF object): \code{TRUE} then builds the NEVPT2 integrals from these 3-index integrals if PySCF finds enough memory, \code{FALSE} uses exact 4-index integrals. The memory check needs Linux or the Python package psutil; without it the exact integrals are always used. A density-fitted \code{mc} built on a non-DF SCF object makes \code{$kernel()} fail whatever the value. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mrpt.nevpt2.NEVPT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mrpt.nevpt2.NEVPT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$canonicalize}, \code{$dump_flags}, \code{$get_hcore}, \code{$get_veff}, \code{$h1e_for_cas} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L)}}{Calls \code{$canonicalize()} of the underlying CASCI/CASSCF object and returns a list of the canonicalized orbital coefficients, the CI vector and the orbital energies.}
#'   \item{\code{$compress_approx(maxM = 500L, nevptsolver = NULL, tol = 1e-07, stored_integral = FALSE)}}{SC-NEVPT2 with compressed perturber}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$for_dmrg()}}{Some preprocess for dmrg-nevpt}
#'   \item{\code{$get_hcore()}}{Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the underlying mean-field object as a matrix in the AO basis.}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Returns the J - K/2 matrix (AO basis) from \code{$get_veff()} of the underlying CASCI/CASSCF object (default density: the doubly occupied core orbitals).}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{Returns a list of the effective one-electron Hamiltonian of the active space (ncas x ncas matrix) and the core energy, from \code{$h1e_for_cas()} of the underlying CASCI/CASSCF object.}
#'   \item{\code{$kernel()}}{Kernel function is the main driver of a method}
#'   \item{\code{$load_ci(root = NULL)}}{Hack me to load CI wfn from disk}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{root}}{int. To control which state to compute if multiple roots or state-average wfn were calculated in CASCI/CASSCF. (Installed default: \code{0}.)}
#'   \item{\code{compressed_mps}}{bool. compressed MPS perturber method for DMRG-SC-NEVPT2. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalized}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{density_fit}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_cas}}{Active-space (CAS) energy of the reference in Hartree, copied from \code{mc$e_cas}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{Total energy (Hartree) of the CASCI/CASSCF reference, copied from \code{mc$e_tot}. \code{$kernel()} does not change it; it returns the NEVPT2 correlation energy (also stored as \code{e_corr}), so the NEVPT2 total energy is \code{e_tot + e_corr}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{extrasym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ncas}}{(Installed default: \code{4}.)}
#'   \item{\code{ncore}}{(Installed default: \code{3}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mrpt.NEVPT} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Strongly contracted NEVPT2
#'
#' Attributes:
#'     root : int
#'         To control which state to compute if multiple roots or state-average
#'         wfn were calculated in CASCI/CASSCF
#'     compressed_mps : bool
#'         compressed MPS perturber method for DMRG-SC-NEVPT2
#'
#' Examples:
#'
#' > mf <- gto_M("N 0 0 0; N 0 0 1.4", basis = "6-31g")$apply(scf_RHF)$run()
#' > mc <- mcscf_CASSCF(mf, 4L, 4L)$run()
#' > mrpt_NEVPT(mc)$kernel()
#' -0.14058324991532101
#' }
#' @seealso \code{\link{pyscf.mrpt}} for an overview of all \code{mrpt} wrappers; \code{pyscf_import("mrpt")$NEVPT} for direct access to the Python object.
#' @noMd
#' @export
mrpt_NEVPT <- function(mc, root = 0L, density_fit = TRUE, ...) {
  obj <- .pyscf_call("pyscf.mrpt", "NEVPT", .supplied_args(dots = FALSE),
              int_args = c("root"))
  .pyscf_set(obj, list(...))
}

#' Deprecated (\code{pyscf.mrpt.sc_nevpt})
#'
#' Deprecated: computes the strongly contracted NEVPT2 correlation energy (Hartree) of a CASCI/CASSCF object by running \code{\link{mrpt_NEVPT}(mc)$kernel()}, and returns it. A deprecation warning is issued. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mrpt.sc_nevpt}.
#' The same Python object is also available as \code{NEVPT2} (R: \code{mrpt_NEVPT2}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mrpt.sc_nevpt}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{verbose} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc A converged CASCI or CASSCF object, e.g. from \code{\link{mcscf_CASSCF}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ci Ignored (only triggers a warning); for excited states use \code{\link{mrpt_NEVPT}} with its \code{root} argument. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param verbose Not used: the function does not pass it on; the NEVPT2 calculation uses the verbosity of \code{mc}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mrpt}} for an overview of all \code{mrpt} wrappers; \code{pyscf_import("mrpt")$sc_nevpt} for direct access to the Python object.
#' @noMd
#' @export
mrpt_sc_nevpt <- function(mc, ci = NULL, verbose = NULL) {
  .pyscf_call("pyscf.mrpt", "sc_nevpt", .supplied_args(),
              int_args = c("verbose"))
}

#' @rdname mrpt_sc_nevpt
#' @export
mrpt_NEVPT2 <- function(mc, ci = NULL, verbose = NULL) {
  .pyscf_call("pyscf.mrpt", "NEVPT2", .supplied_args(),
              int_args = c("verbose"))
}
