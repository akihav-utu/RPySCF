# Electron-phonon matrix elements
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module eph: Electron-phonon matrix elements
#'
#' The Python module \code{pyscf.eph} itself is loaded with \code{pyscf_import("eph")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.eph} has an R wrapper named \code{eph_<Python name>} (1 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{eph_EPH}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{eph_EPH}}}{EPH for restricted Hartree Fock.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("eph.rhf")}: \code{rhf}, \code{rks}, \code{uhf}, \code{uks}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.eph
#' @noMd
NULL

#' EPH for restricted Hartree Fock (\code{pyscf.eph.EPH})
#'
#' Creates an electron-phonon coupling object (based on the analytical Hessian) for an RHF, UHF, RKS or UKS object (e.g. from \code{\link{scf_RHF}} or \code{\link{dft_RKS}}); ROHF and ROKS objects are not rejected but handled by the RHF version, and other SCF types (e.g. GHF) give an error. \code{$kernel()} computes the vibrational modes and returns a list of the electron-phonon matrix and the frequencies. Further named arguments (\code{cutoff_frequency} in cm^-1, \code{keep_imag_frequency}) are passed to the constructor. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.eph.EPH}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.eph.EPH}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("eph")$EPH(mf)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.eph.rhf.EPH} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.eph.rhf.EPH} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$gen_hop}, \code{$get_dispersion}, \code{$get_eph}, \code{$get_gcp}, \code{$get_mode}, \code{$hcore_generator}, \code{$hess_elec}, \code{$hess_nuc}, \code{$kernel}, \code{$make_h1}, \code{$vnuc_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$solve_mo1} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$gen_hop(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, verbose = NULL)}}{Returns \code{list(h_op, hdiag)}: an R function giving the product of the full RHF Hessian with a displacement vector of length 3*natm (pass a numpy array, e.g. \code{reticulate::np_array(x)}), and the diagonal of the partial Hessian.}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL)}}{Returns the dispersion-correction Hessian as an natm x natm x 3 x 3 array, all zero when no dispersion is set (\code{$disp} of the SCF object); D3/D4 need the optional pyscf-dispersion package.}
#'   \item{\code{$get_eph(mo1, omega, vec, mo_rep)}}{Returns the electron-phonon coupling matrices as an array (modes x AOs x AOs, or MOs if \code{mo_rep = TRUE}) from the orbital response \code{mo1} and the normal modes \code{omega}, \code{vec} of \code{$get_mode()}.}
#'   \item{\code{$get_gcp(gcp = NULL)}}{Returns the geometrical counterpoise (gCP) Hessian correction as an natm x natm x 3 x 3 array, all zero when no gCP is requested; a gCP correction needs the optional pyscf-dispersion package.}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the second derivatives of core Hamiltonian}
#'   \item{\code{$get_mode(mol = NULL, de = NULL)}}{Diagonalizes the mass-weighted Hessian \code{de} (default: \code{$de} stored by \code{$kernel()}; fails if neither exists) and returns a list of the frequencies above \code{$cutoff_frequency} (atomic units) and the normal-mode matrix (3 natm x modes).}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of two 0-based atom indices giving the second derivative of the core Hamiltonian with respect to those atoms' coordinates, a 3 x 3 x nao x nao array.}
#'   \item{\code{$hess(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo1 = NULL, mo_e1 = NULL, h1ao = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Computes the electronic part of the RHF Hessian, solving the coupled-perturbed equations unless \code{mo1}, \code{mo_e1} and \code{h1ao} are given, and returns it as an natm x natm x 3 x 3 array.}
#'   \item{\code{$hess_nuc(mol = NULL, atmlst = NULL)}}{Returns the nuclear-repulsion contribution to the Hessian as an natm x natm x 3 x 3 array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo_rep = FALSE)}}{Computes the Hessian, the normal modes and the electron-phonon coupling, stores \code{$de}, \code{$omega}, \code{$vec} and \code{$eph}, and returns a list of the coupling array (modes x AOs x AOs, MOs if \code{mo_rep = TRUE}) and the mode frequencies.}
#'   \item{\code{$make_h1(mo_coeff, mo_occ, chkfile = NULL, atmlst = NULL, verbose = NULL)}}{Returns a list with one entry per atom of the first-order (nuclear-derivative) Fock matrices in the AO basis, each a 3 x nao x nao array, for orbitals \code{mo_coeff} and occupations \code{mo_occ}.}
#'   \item{\code{$partial_hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Partial derivative}
#'   \item{\code{$solve_mo1(mo_energy, mo_coeff, mo_occ, h1ao, fx = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Solve the first order equation}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$vnuc_generator(mol)}}{Returns a function that, for a 0-based atom index, gives the nuclear-coordinate derivative of that nucleus's attraction potential as an array (3 x AOs x AOs) for molecule \code{mol}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{cutoff_frequency}}{float or int. cutoff frequency in cm-1. Default is 80. (Installed default: \code{80}.)}
#'   \item{\code{keep_imag_frequency}}{bool. Whether to keep imaginary frequencies in the output.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @seealso \code{\link{pyscf.eph}} for an overview of all \code{eph} wrappers; \code{pyscf_import("eph")$EPH} for direct access to the Python object.
#' @noMd
#' @export
eph_EPH <- function(mf, ...) {
  obj <- .pyscf_call("pyscf.eph", "EPH", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
