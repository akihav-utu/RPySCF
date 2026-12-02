# Analytical nuclear Hessians
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module hessian: Analytical nuclear Hessians
#'
#' The Python module \code{pyscf.hessian} itself is loaded with \code{pyscf_import("hessian")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.hessian} has an R wrapper named \code{hessian_<Python name>} (3 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{hessian_RHF}} and \code{\link{hessian_UHF}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{hessian_RHF}}}{Non-relativistic restricted Hartree-Fock hessian.}
#'   \item{\code{\link{hessian_UHF}}}{Non-relativistic UHF hessian.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{hessian_hess_nuc}}}{Nuclear-repulsion contribution to the Hessian.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("hessian.dispersion")}: \code{dispersion}, \code{gcp}, \code{rhf}, \code{rks}, \code{uhf}, \code{uks}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.hessian
#' @noMd
NULL

#' Nuclear-repulsion contribution to the Hessian (\code{pyscf.hessian.hess_nuc})
#'
#' Computes the second derivatives of the nuclear repulsion energy with respect to the nuclear coordinates (Hartree/Bohr^2). Returns an array of dimension natm x natm x 3 x 3 (atoms, atoms, x/y/z, x/y/z), restricted to the atoms in \code{atmlst} if given. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.hessian.hess_nuc}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.hessian.hess_nuc}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atmlst Integer vector of atom indices (0-based), e.g. \code{c(0L, 2L)}; if given, only the blocks for these atoms are returned (a double vector such as \code{c(0, 2)} gives an error). For a single atom use \code{array(0L)} to keep the four dimensions. If NULL, all atoms are included. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.hessian}} for an overview of all \code{hessian} wrappers; \code{pyscf_import("hessian")$hess_nuc} for direct access to the Python object.
#' @noMd
#' @export
hessian_hess_nuc <- function(mol, atmlst = NULL) {
  .pyscf_call("pyscf.hessian", "hess_nuc", .supplied_args())
}

#' Non-relativistic restricted Hartree-Fock hessian (\code{pyscf.hessian.RHF})
#'
#' Non-relativistic restricted Hartree-Fock hessian R interface to the Python object \code{pyscf.hessian.RHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.hessian.RHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{scf_method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("hessian")$RHF(scf_method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param scf_method The RHF object (e.g. from \code{\link{scf_RHF}}) whose nuclear Hessian is computed; it becomes \code{$base} of the Hessian object. If it has not been run yet, \code{$kernel()} of the Hessian object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.hessian.rhf.Hessian} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.hessian.rhf.Hessian} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$gen_hop}, \code{$get_dispersion}, \code{$get_gcp}, \code{$hcore_generator}, \code{$hess_elec}, \code{$hess_nuc}, \code{$make_h1} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$solve_mo1} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$gen_hop(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, verbose = NULL)}}{Returns \code{list(h_op, hdiag)}: an R function giving the product of the full RHF Hessian with a displacement vector of length 3*natm (pass a numpy array, e.g. \code{reticulate::np_array(x)}), and the diagonal of the partial Hessian.}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL)}}{Returns the dispersion-correction Hessian as an natm x natm x 3 x 3 array, all zero when no dispersion is set (\code{$disp} of the SCF object); D3/D4 need the optional pyscf-dispersion package.}
#'   \item{\code{$get_gcp(gcp = NULL)}}{Returns the geometrical counterpoise (gCP) Hessian correction as an natm x natm x 3 x 3 array, all zero when no gCP is requested; a gCP correction needs the optional pyscf-dispersion package.}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the second derivatives of core Hamiltonian}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of two 0-based atom indices giving the second derivative of the core Hamiltonian with respect to those atoms' coordinates, a 3 x 3 x nao x nao array.}
#'   \item{\code{$hess(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo1 = NULL, mo_e1 = NULL, h1ao = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Computes the electronic part of the RHF Hessian, solving the coupled-perturbed equations unless \code{mo1}, \code{mo_e1} and \code{h1ao} are given, and returns it as an natm x natm x 3 x 3 array.}
#'   \item{\code{$hess_nuc(mol = NULL, atmlst = NULL)}}{Returns the nuclear-repulsion contribution to the Hessian as an natm x natm x 3 x 3 array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_h1(mo_coeff, mo_occ, chkfile = NULL, atmlst = NULL, verbose = NULL)}}{Returns a list with one entry per atom of the first-order (nuclear-derivative) Fock matrices in the AO basis, each a 3 x nao x nao array, for orbitals \code{mo_coeff} and occupations \code{mo_occ}.}
#'   \item{\code{$partial_hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Partial derivative}
#'   \item{\code{$solve_mo1(mo_energy, mo_coeff, mo_occ, h1ao, fx = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Solve the first order equation}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.hessian.RHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic restricted Hartree-Fock hessian
#' }
#' @seealso \code{\link{pyscf.hessian}} for an overview of all \code{hessian} wrappers; \code{pyscf_import("hessian")$RHF} for direct access to the Python object.
#' @noMd
#' @export
hessian_RHF <- function(scf_method, ...) {
  obj <- .pyscf_call("pyscf.hessian", "RHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic UHF hessian (\code{pyscf.hessian.UHF})
#'
#' Non-relativistic UHF hessian R interface to the Python object \code{pyscf.hessian.UHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.hessian.UHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{scf_method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("hessian")$UHF(scf_method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param scf_method The UHF object (e.g. from \code{\link{scf_UHF}}) whose nuclear Hessian is computed; it becomes \code{$base} of the Hessian object. If it has not been run yet, \code{$kernel()} of the Hessian object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.hessian.uhf.Hessian} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.hessian.uhf.Hessian} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$gen_hop}, \code{$get_dispersion}, \code{$get_gcp}, \code{$hcore_generator}, \code{$hess_elec}, \code{$hess_nuc}, \code{$make_h1}, \code{$partial_hess_elec}, \code{$solve_mo1} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$gen_hop(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, verbose = NULL)}}{Returns \code{list(h_op, hdiag)}: an R function giving the product of the full UHF Hessian with a displacement vector of length 3*natm (pass a numpy array, e.g. \code{reticulate::np_array(x)}), and the diagonal of the partial Hessian.}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL)}}{Returns the dispersion-correction Hessian as an natm x natm x 3 x 3 array, all zero when no dispersion is set (\code{$disp} of the SCF object); D3/D4 need the optional pyscf-dispersion package.}
#'   \item{\code{$get_gcp(gcp = NULL)}}{Returns the geometrical counterpoise (gCP) Hessian correction as an natm x natm x 3 x 3 array, all zero when no gCP is requested; a gCP correction needs the optional pyscf-dispersion package.}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the second derivatives of core Hamiltonian}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of two 0-based atom indices giving the second derivative of the core Hamiltonian with respect to those atoms' coordinates, a 3 x 3 x nao x nao array.}
#'   \item{\code{$hess(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo1 = NULL, mo_e1 = NULL, h1ao = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Computes the electronic part of the UHF Hessian, solving the coupled-perturbed equations unless \code{mo1}, \code{mo_e1} and \code{h1ao} are given, and returns it as an natm x natm x 3 x 3 array.}
#'   \item{\code{$hess_nuc(mol = NULL, atmlst = NULL)}}{Returns the nuclear-repulsion contribution to the Hessian as an natm x natm x 3 x 3 array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_h1(mo_coeff, mo_occ, chkfile = NULL, atmlst = NULL, verbose = NULL)}}{Returns \code{list(alpha, beta)}, each a list with one entry per atom of first-order (nuclear-derivative) Fock matrices in the AO basis (3 x nao x nao arrays).}
#'   \item{\code{$partial_hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Returns the part of the UHF electronic Hessian without orbital response (one-electron and Coulomb/exchange second-derivative terms) as an natm x natm x 3 x 3 array.}
#'   \item{\code{$solve_mo1(mo_energy, mo_coeff, mo_occ, h1ao, fx = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)}}{Solves the UHF coupled-perturbed equations for the perturbations \code{h1ao} (from \code{$make_h1()}) and returns \code{list(mo1, mo_e1)}, each a list of alpha and beta responses with one 3 x ... array per atom.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.hessian.UHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic UHF hessian
#' }
#' @seealso \code{\link{pyscf.hessian}} for an overview of all \code{hessian} wrappers; \code{pyscf_import("hessian")$UHF} for direct access to the Python object.
#' @noMd
#' @export
hessian_UHF <- function(scf_method, ...) {
  obj <- .pyscf_call("pyscf.hessian", "UHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
