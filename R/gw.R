# GW approximation
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module gw: GW approximation
#'
#' The Python module \code{pyscf.gw} itself is loaded with \code{pyscf_import("gw")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.gw} has an R wrapper named \code{gw_<Python name>} (1 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{gw_GW}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{gw_GW}}}{GW approximation (frequency integration 'ac', 'cd' or 'exact').}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("gw.gw_ac")}: \code{gw_ac}, \code{gw_cd}, \code{gw_exact}, \code{ugw_ac}, \code{utils}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.gw
#' @noMd
NULL

#' GW approximation (frequency integration 'ac', 'cd' or 'exact') (\code{pyscf.gw.GW})
#'
#' Creates a G0W0 object for quasiparticle energies; \code{freq_int} selects the class (GWAC, GWCD or GWExact). \code{"ac"} and \code{"cd"} work with RHF and RKS objects, \code{"exact"} only with RKS objects (its \code{$kernel()} fails for RHF). GHF/GKS objects give an error, and so do UHF/UKS objects with \code{"cd"} or \code{"exact"}; with \code{"ac"} PySCF 2.15.0 returns the restricted GWAC class for UHF/UKS objects, whose \code{$kernel()} then fails. Run it with \code{$kernel()}; the quasiparticle energies (Hartree) are then in \code{$mo_energy}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gw.GW}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gw.GW}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{freq_int}, \code{frozen}, \code{tdmf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("gw")$GW(mf, freq_int, frozen, tdmf)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param freq_int Character (case-insensitive). Frequency treatment: \code{"ac"} (analytic continuation), \code{"cd"} (contour deformation) or \code{"exact"} (full RPA excitations). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"ac"}.
#' @param frozen Frozen orbitals: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals. \code{NULL} keeps all orbitals active. In PySCF 2.15.0 only \code{freq_int = "ac"} supports frozen orbitals (\code{$kernel()} gives an error for \code{"cd"} and \code{"exact"}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param tdmf Used only with \code{freq_int = "exact"}: a TDDFT/RPA object of the same Kohn-Sham \code{mf} supplying the excitation energies and vectors. \code{NULL} makes \code{$kernel()} create and run \code{\link{tdscf_dRPA}} with all occupied-virtual states. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.gw.gw_ac.GWAC} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.gw.gw_ac.GWAC} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_nmo}, \code{$get_nocc} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transform density-fitting integral from AO to MO}
#'   \item{\code{$dump_flags()}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$energy_tot()}}{Compute GW total energy according to Galitskii-Migdal formula}
#'   \item{\code{$get_ef(mo_energy = NULL)}}{Get Fermi level}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$get_sigma_exchange(mo_coeff)}}{Get exchange self-energy (EXX)}
#'   \item{\code{$initialize_df(auxbasis = NULL)}}{Initialize density fitting}
#'   \item{\code{$kernel()}}{Do one-shot GW calculation using analytical continuation}
#'   \item{\code{$loop_ao2mo(mo_coeff = NULL, ijslice = NULL, blksize = NULL)}}{Transform density-fitting integral from AO to MO by block}
#'   \item{\code{$make_gf(omega, eta = 0.0, mode = "dyson")}}{Get G0W0 Green's function by AC fitting}
#'   \item{\code{$make_rdm1(ao_repr = FALSE, mode = "linear")}}{Get GW density matrix from G(it=0)}
#'   \item{\code{$setup_evaluation_grid(fallback_freqs = NULL, fallback_wts = NULL)}}{Set up self-energy grid, aka freqs2, aka gw$freqs}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{Lpq}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ac}}{(Installed default: \code{"pade"}.)}
#'   \item{\code{ac_idx}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ac_iw_cutoff}}{(Installed default: \code{5.0}.)}
#'   \item{\code{ac_pade_npts}}{(Installed default: \code{18}.)}
#'   \item{\code{ac_pade_step_ratio}}{Ratio of the final to the initial step size of the frequency points used in the Pade approximation of the analytic continuation (\code{ac = "pade"}); default 2/3. For an SCF object with smearing \code{$kernel()} sets it to 5/6. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ac_pes_disp}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{ac_pes_maxiter}}{(Installed default: \code{200}.)}
#'   \item{\code{ac_pes_mmax}}{(Installed default: \code{6}.)}
#'   \item{\code{acobj}}{(Installed default: \code{NULL}.)}
#'   \item{\code{auxbasis}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ef}}{(Installed default: \code{NULL}.)}
#'   \item{\code{eta}}{(Installed default: \code{0.005}.)}
#'   \item{\code{freqs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{fullsigma}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nw}}{(Installed default: \code{100}.)}
#'   \item{\code{nw2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{orbs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{orbs_frz}}{(Installed default: \code{NULL}.)}
#'   \item{\code{outcore}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{qpe_linearized}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{qpe_max_iter}}{(Installed default: \code{100}.)}
#'   \item{\code{qpe_tol}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{rdm}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{segsize}}{(Installed default: \code{100}.)}
#'   \item{\code{sigmaI}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{vhf_df}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{vk}}{(Installed default: \code{NULL}.)}
#'   \item{\code{vxc}}{(Installed default: \code{NULL}.)}
#'   \item{\code{writefile}}{(Installed default: \code{0}.)}
#'   \item{\code{wts}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.gw}} for an overview of all \code{gw} wrappers; \code{pyscf_import("gw")$GW} for direct access to the Python object.
#' @noMd
#' @export
gw_GW <- function(mf, freq_int = "ac", frozen = NULL, tdmf = NULL, ...) {
  obj <- .pyscf_call("pyscf.gw", "GW", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
