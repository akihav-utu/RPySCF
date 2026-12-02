# Moller-Plesset perturbation theory
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module mp: Moller-Plesset perturbation theory
#'
#' The Python module \code{pyscf.mp} itself is loaded with \code{pyscf_import("mp")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.mp} has an R wrapper named \code{mp_<Python name>} (5 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{mp_GMP2}}, \code{\link{mp_MP2}} and \code{\link{mp_RMP2}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{mp_GMP2}}}{Generalized (spin-orbital) MP2.}
#'   \item{\code{\link{mp_MP2}}}{Second-order Moller-Plesset perturbation theory (MP2).}
#'   \item{\code{\link{mp_RMP2}}}{Restricted MP2.}
#'   \item{\code{\link{mp_ROMP2}}}{density-fitted ROMP2 with semi-canonicalized ROHF orbitals.}
#'   \item{\code{\link{mp_UMP2}}}{Unrestricted MP2.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("mp.cabs")}: \code{cabs}, \code{dfgmp2}, \code{dfmp2}, \code{dfromp2}, \code{dfump2}, \code{gmp2}, \code{mp2}, \code{romp2}, \code{ump2}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.mp
#' @noMd
NULL

#' Generalized (spin-orbital) MP2 (\code{pyscf.mp.GMP2})
#'
#' Creates a generalized (spin-orbital) MP2 object; a non-GHF SCF object is first converted to GHF. A density-fitted SCF object gives the density-fitted GMP2. Run it with \code{$kernel()}; the correlation energy (Hartree) is then in \code{$e_corr}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mp.GMP2}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mp.GMP2}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mp")$GMP2(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mp.gmp2.GMP2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mp.gmp2.GMP2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$density_fit}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$kernel}, \code{$make_fno}, \code{$nuc_grad_method}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for MP2 PES}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy(t2, eris)}}{MP2 energy including the first-order singles (T1) contribution}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Computes the GMP2 correlation energy and t2 amplitudes without storing them (only \code{$t1} is set to zeros) and returns a list of the energy and the t2 array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Runs MP2, stores \code{$e_hf}, \code{$e_corr} (with \code{$e_corr_ss}, \code{$e_corr_os}) and \code{$t2}, and returns a list of the correlation energy and the t2 amplitudes (\code{NULL} if \code{with_t2 = FALSE}).}
#'   \item{\code{$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL)}}{Not implemented for generalized-spin MP2: always raises a NotImplementedError (frozen natural orbitals are available from \code{\link{mp_RMP2}} and \code{\link{mp_UMP2}}).}
#'   \item{\code{$make_rdm1(t2 = NULL, ao_repr = FALSE, with_frozen = TRUE)}}{One-particle density matrix in the molecular spin-orbital representation (the occupied-virtual blocks from the orbital response contribution are not included)}
#'   \item{\code{$make_rdm2(t2 = NULL, ao_repr = FALSE)}}{Two-particle density matrix in the molecular spin-orbital representation}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Update non-canonical MP2 amplitudes (T1 and T2)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. For non-canonical MP2, converge threshold for MP2 correlation energy.  Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. For non-canonical MP2, converge threshold for norm(t2).  Default value is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. For non-canonical MP2, max number of MP2 iterations.  Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the MP2 iterations. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_os}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_singles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_ss}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_t1}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mp}} for an overview of all \code{mp} wrappers; \code{pyscf_import("mp")$GMP2} for direct access to the Python object.
#' @noMd
#' @export
mp_GMP2 <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.mp", "GMP2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Second-order Moller-Plesset perturbation theory (MP2) (\code{pyscf.mp.MP2})
#'
#' Creates an MP2 object matching the SCF type: \code{\link{mp_UMP2}} for UHF, \code{\link{mp_GMP2}} for GHF, otherwise \code{\link{mp_RMP2}}. Run it with \code{$kernel()}; the correlation energy (Hartree) is then in \code{$e_corr}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mp.MP2}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mp.MP2}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mp")$MP2(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (AOs in rows; alpha and beta matrices for UHF) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Orbital occupation numbers used instead of \code{mf$mo_occ}: a numeric vector, or alpha and beta vectors (e.g. a 2-row matrix) for UHF. \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mp.mp2.RMP2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mp.mp2.RMP2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$ao2mo}, \code{$density_fit}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$kernel}, \code{$nuc_grad_method}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for MP2 PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy(t2, eris)}}{MP2 energy including the first-order singles (T1) contribution}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Computes the MP2 correlation energy and t2 amplitudes without storing them (only \code{$t1} is set to zeros) and returns a list of the energy and the t2 array (occ x occ x vir x vir).}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Runs MP2, stores \code{$e_hf}, \code{$e_corr} (with \code{$e_corr_ss}, \code{$e_corr_os}) and \code{$t2}, and returns a list of the correlation energy and the t2 amplitudes (\code{NULL} if \code{with_t2 = FALSE}).}
#'   \item{\code{$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL)}}{Frozen natural orbitals}
#'   \item{\code{$make_rdm1(t2 = NULL, eris = NULL, ao_repr = FALSE, with_frozen = TRUE)}}{Spin-traced one-particle density matrix}
#'   \item{\code{$make_rdm2(t2 = NULL, eris = NULL, ao_repr = FALSE)}}{Spin-traced two-particle density matrix in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Update non-canonical MP2 amplitudes (T1 and T2)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. For non-canonical MP2, converge threshold for MP2 correlation energy.  Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. For non-canonical MP2, converge threshold for norm(t2).  Default value is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. For non-canonical MP2, max number of MP2 iterations.  Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the MP2 iterations. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_os}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_singles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_ss}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_t1}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mp}} for an overview of all \code{mp} wrappers; \code{pyscf_import("mp")$MP2} for direct access to the Python object.
#' @noMd
#' @export
mp_MP2 <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.mp", "MP2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Restricted MP2 (\code{pyscf.mp.RMP2})
#'
#' Creates a restricted MP2 object (density-fitted if the SCF object uses density fitting) for an RHF or RKS object; UHF and GHF objects give an error. For ROHF the ROMP2 object is returned, or \code{\link{mp_UMP2}} if \code{mo_coeff} or \code{mo_occ} is given. Run it with \code{$kernel()}; the correlation energy (Hartree) is then in \code{$e_corr}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mp.RMP2}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mp.RMP2}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mp")$RMP2(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mp.mp2.RMP2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mp.mp2.RMP2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$ao2mo}, \code{$density_fit}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$kernel}, \code{$nuc_grad_method}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for MP2 PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy(t2, eris)}}{MP2 energy including the first-order singles (T1) contribution}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Computes the MP2 correlation energy and t2 amplitudes without storing them (only \code{$t1} is set to zeros) and returns a list of the energy and the t2 array (occ x occ x vir x vir).}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Runs MP2, stores \code{$e_hf}, \code{$e_corr} (with \code{$e_corr_ss}, \code{$e_corr_os}) and \code{$t2}, and returns a list of the correlation energy and the t2 amplitudes (\code{NULL} if \code{with_t2 = FALSE}).}
#'   \item{\code{$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL)}}{Frozen natural orbitals}
#'   \item{\code{$make_rdm1(t2 = NULL, eris = NULL, ao_repr = FALSE, with_frozen = TRUE)}}{Spin-traced one-particle density matrix}
#'   \item{\code{$make_rdm2(t2 = NULL, eris = NULL, ao_repr = FALSE)}}{Spin-traced two-particle density matrix in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Update non-canonical MP2 amplitudes (T1 and T2)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. For non-canonical MP2, converge threshold for MP2 correlation energy.  Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. For non-canonical MP2, converge threshold for norm(t2).  Default value is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. For non-canonical MP2, max number of MP2 iterations.  Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the MP2 iterations. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_os}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_singles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_ss}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_t1}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mp}} for an overview of all \code{mp} wrappers; \code{pyscf_import("mp")$RMP2} for direct access to the Python object.
#' @noMd
#' @export
mp_RMP2 <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.mp", "RMP2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' density-fitted ROMP2 with semi-canonicalized ROHF orbitals (\code{pyscf.mp.ROMP2})
#'
#' density-fitted ROMP2 with semi-canonicalized ROHF orbitals R interface to the Python object \code{pyscf.mp.ROMP2}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mp.ROMP2} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mp")$ROMP2(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Not supported: any value other than \code{NULL} raises an error, because the ROHF orbitals are always semicanonicalized. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Not supported: any value other than \code{NULL} raises an error, because the ROHF orbitals are always semicanonicalized. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mp.romp2.ROMP2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mp.romp2.ROMP2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$ao2mo}, \code{$density_fit}, \code{$dump_flags}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$kernel}, \code{$nuc_grad_method}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$Gradients(...)}}{Returns a UMP2 gradient object (\code{pyscf.grad.ump2.Gradients}), but its \code{$kernel()} fails for ROMP2 in PySCF 2.15.0 (error in an array operation), so ROMP2 nuclear gradients are not available.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for MP2 PES}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy(t2, eris)}}{UMP2 energy including the first-order singles (T1) contribution}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{HF energy of the ROHF reference}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$get_nocc()}}{Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Computes the ROMP2 correlation energy (doubles plus singles correction) and t2 amplitudes in the current orbitals without storing them, and returns a list of the energy and the t2 arrays (alpha-alpha, alpha-beta, beta-beta).}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Semi-canonicalizes the ROHF orbitals (storing \code{$mo_coeff}, \code{$mo_energy}, \code{$mo_occ}, \code{$fock_semi}), runs MP2 with the singles correction, and returns a list of the correlation energy and the alpha-alpha, alpha-beta, beta-beta t2 arrays. Supplied orbitals are ignored with a warning.}
#'   \item{\code{$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL, eris = NULL)}}{Frozen natural orbitals}
#'   \item{\code{$make_rdm1(t2 = NULL, ao_repr = FALSE, with_frozen = TRUE)}}{One-particle spin density matrices dm1a, dm1b in MO basis}
#'   \item{\code{$make_rdm2(t2 = NULL, ao_repr = FALSE)}}{Two-particle spin density matrices dm2aa, dm2ab, dm2bb in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t2, eris)}}{Update non-canonical MP2 amplitudes (T1 and T2)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{include_singles}}{bool. Whether to include the second-order singles correction. Default value is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_os}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_singles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_ss}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_t1}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mp.ROMP2} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' density-fitted ROMP2 with semi-canonicalized ROHF orbitals
#'
#' Saved results
#'
#'     e_corr : float
#'         ROMP2 correlation correction (doubles + singles)
#'     e_corr_ss/os : float
#'         Same-spin and opposite-spin component of the doubles correlation
#'         energy (the singles correction is not included in either component)
#'     e_corr_singles : float
#'         Second-order singles correction of the semi-canonical formalism
#'     e_tot : float
#'         Total ROMP2 energy (HF + correlation)
#'     t2 :
#'         T amplitudes t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'
#' Attributes:
#'     include_singles : bool
#'         Whether to include the second-order singles correction.
#'         Default value is TRUE.
#'     with_df : DF object
#'         Density fitting object used for the 3-center integrals.
#' }
#' @seealso \code{\link{pyscf.mp}} for an overview of all \code{mp} wrappers; \code{pyscf_import("mp")$ROMP2} for direct access to the Python object.
#' @noMd
#' @export
mp_ROMP2 <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.mp", "ROMP2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Unrestricted MP2 (\code{pyscf.mp.UMP2})
#'
#' Creates an unrestricted MP2 object (density-fitted if the SCF object uses density fitting); a non-UHF object is first converted to UHF. Run it with \code{$kernel()}; the correlation energy (Hartree) is then in \code{$e_corr}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mp.UMP2}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mp.UMP2}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mp")$UMP2(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients used instead of \code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Orbital occupation numbers (alpha and beta vectors) used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mp.ump2.UMP2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mp.ump2.UMP2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$ao2mo}, \code{$density_fit}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$kernel}, \code{$nuc_grad_method}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for MP2 PES}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy(t2, eris)}}{UMP2 energy including the first-order singles (T1) contribution}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_nmo()}}{Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$get_nocc()}}{Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Computes the UMP2 correlation energy and t2 amplitudes without storing them (only \code{$t1} is set to zeros) and returns a list of the energy and the t2 arrays (alpha-alpha, alpha-beta, beta-beta).}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)}}{Runs MP2, stores \code{$e_hf}, \code{$e_corr} (with \code{$e_corr_ss}, \code{$e_corr_os}) and \code{$t2}, and returns a list of the correlation energy and the t2 amplitudes (\code{NULL} if \code{with_t2 = FALSE}).}
#'   \item{\code{$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL, eris = NULL)}}{Frozen natural orbitals}
#'   \item{\code{$make_rdm1(t2 = NULL, ao_repr = FALSE, with_frozen = TRUE)}}{One-particle spin density matrices dm1a, dm1b in MO basis}
#'   \item{\code{$make_rdm2(t2 = NULL, ao_repr = FALSE)}}{Two-particle spin density matrices dm2aa, dm2ab, dm2bb in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Update non-canonical MP2 amplitudes (T1 and T2)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. For non-canonical MP2, converge threshold for MP2 correlation energy.  Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. For non-canonical MP2, converge threshold for norm(t2).  Default value is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. For non-canonical MP2, max number of MP2 iterations.  Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the MP2 iterations. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are excluded from MP2 amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in MP2 calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_os}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_singles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_ss}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_t1}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mp}} for an overview of all \code{mp} wrappers; \code{pyscf_import("mp")$UMP2} for direct access to the Python object.
#' @noMd
#' @export
mp_UMP2 <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.mp", "UMP2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
