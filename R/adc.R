# Algebraic diagrammatic construction (ADC) for ionization and excited states
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module adc: Algebraic diagrammatic construction (ADC) for ionization and excited states
#'
#' The Python module \code{pyscf.adc} itself is loaded with \code{pyscf_import("adc")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.adc} has an R wrapper named \code{adc_<Python name>} (4 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{adc_ADC}}, \code{\link{adc_ADC2FNO}} and \code{\link{adc_RADC}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{adc_ADC}}}{Ground state calculations.}
#'   \item{\code{\link{adc_ADC2FNO}}}{Unrestricted ADC-based frozen natural orbital (FNO) generator.}
#'   \item{\code{\link{adc_RADC}}}{Ground state calculations.}
#'   \item{\code{\link{adc_UADC}}}{Ground state calculations.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("adc.dfadc")}: \code{dfadc}, \code{radc}, \code{radc_amplitudes}, \code{radc_ao2mo}, \code{radc_ea}, \code{radc_ee}, \code{radc_fno}, \code{radc_ip}, \code{radc_ip_cvs}, \code{uadc}, \code{uadc_amplitudes}, \code{uadc_ao2mo}, \code{uadc_ea}, \code{uadc_ee}, \code{uadc_fno}, \code{uadc_ip}, \code{uadc_ip_cvs}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.adc
#' @noMd
NULL

#' Ground state calculations (\code{pyscf.adc.ADC})
#'
#' Ground state calculations R interface to the Python object \code{pyscf.adc.ADC}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.adc.ADC} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{mo_energy}, \code{f_ov} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("adc")$ADC(mf, frozen, mo_coeff, mo_occ, mo_energy, f_ov)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients used instead of \code{mf$mo_coeff}: for an RHF \code{mf} a matrix (AOs in rows), for a UHF or ROHF \code{mf} a list of two matrices (alpha, beta) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}. Same meaning as in \code{\link{adc_RADC}} (RHF) or \code{\link{adc_UADC}} (UHF, ROHF): orbital energies come from \code{mf} unless \code{frozen} is given, and with an ROHF \code{mf} \code{f_ov} is required as well. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Occupation numbers used instead of \code{mf$mo_occ}: for an RHF \code{mf} a 1-d array (e.g. \code{c(2, 2, 0)}), for a UHF \code{mf} a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}}; ignored for an ROHF \code{mf}. Same meaning as in \code{\link{adc_RADC}} or \code{\link{adc_UADC}}: it does not change the occupied orbitals unless \code{frozen} is given (UHF only). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy Orbital energies (Hartree) of \code{mo_coeff}: for an RHF \code{mf} a 1-d array, for a UHF or ROHF \code{mf} a 2-row matrix or a list of two 1-d arrays. Used only when both \code{frozen} and \code{mo_coeff} are given (entries of frozen orbitals are dropped); otherwise the energies of \code{mf} are used, as in \code{\link{adc_RADC}} and \code{\link{adc_UADC}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param f_ov Only used with an ROHF \code{mf} (ignored for RHF and UHF): list of two matrices, the occupied-virtual blocks of the alpha and beta Fock matrices in the orbitals \code{mo_coeff} (Hartree). Required when \code{mo_coeff} is given (error otherwise); with \code{mo_coeff = NULL} it is computed from the semicanonicalized ROHF orbitals, as in \code{\link{adc_UADC}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.adc.radc.RADC} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.adc.radc.RADC} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$compute_amplitudes}, \code{$compute_dyson_mo}, \code{$compute_energy}, \code{$density_fit}, \code{$dump_flags}, \code{$dump_flags_gs}, \code{$ea_adc}, \code{$ee_adc}, \code{$get_frozen_mask}, \code{$ip_adc}, \code{$ip_cvs_adc}, \code{$kernel_gs}, \code{$make_rdm1}, \code{$make_ref_rdm1}, \code{$transform_integrals} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$analyze()}}{Prints the eigenvector analysis and, if \code{$compute_properties} is \code{TRUE}, the spectroscopic factor or amplitude analysis of the states from the last \code{$kernel()} call (verbose >= 4); returns \code{NULL}.}
#'   \item{\code{$compute_amplitudes(eris)}}{Computes the ADC ground-state amplitudes from integrals \code{eris} (from \code{$transform_integrals()}) and returns a list (t1 list, t2 list, ladder term or \code{NULL}) without changing the object.}
#'   \item{\code{$compute_dyson_mo()}}{Returns the Dyson orbitals of the IP or EA states from the last \code{$kernel()} call as a matrix (AOs x roots). For \code{method_type = \"ee\"} it fails in PySCF 2.15.0 (RecursionError).}
#'   \item{\code{$compute_energy(t2, eris)}}{Returns the MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy from amplitudes \code{t2} and integrals \code{eris}, and prints it at verbose >= 4.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Attaches a new density-fitting object (\code{$with_df}) with auxiliary basis \code{auxbasis} to this object in place and returns it; without \code{auxbasis} the mean-field object must itself be density-fitted, because its auxiliary basis is reused.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_flags_gs(verbose = NULL)}}{Prints the class name and the memory settings (\code{$max_memory}) to the output (verbose >= 4) and returns the ADC object.}
#'   \item{\code{$ea_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} electron-attachment (EA) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ee_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} excitation (EE) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, oscillator strengths, transition-moment arrays (roots x MOs x MOs) and the solver object.}
#'   \item{\code{$get_frozen_mask()}}{Returns a logical vector over all MOs that is \code{FALSE} for the orbitals frozen by \code{$frozen} (a count or 0-based indices) and \code{TRUE} for the active ones.}
#'   \item{\code{$ip_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} ionization (IP) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ip_cvs_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} core-ionized states with core-valence-separated IP-ADC (\code{$ncvs} core orbitals, must be set) from the amplitudes of \code{$kernel_gs()}; returns a list: energies, eigenvectors, spectroscopic factors, amplitudes and the solver object.}
#'   \item{\code{$kernel(nroots = 1L, guess = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$kernel_gs(eris = NULL)}}{Computes the ADC ground-state (MPn) amplitudes and correlation energy without excited states, stores \code{$e_corr}, \code{$t1} and \code{$t2}, and returns them as a list.}
#'   \item{\code{$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns a list of excited-state one-particle density matrices (MOs x MOs, one per root) from the last \code{$kernel()} call; \code{ao_repr = TRUE} gives AO-basis matrices. Fails after \code{$kernel()} of \code{\link{adc_ADC2FNO}} with frozen orbitals in PySCF 2.15.0.}
#'   \item{\code{$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns the ground-state (reference) one-particle density matrix built from the ADC amplitudes as a matrix (MOs x MOs, trace = number of electrons); run \code{$kernel_gs()} or \code{$kernel()} first.}
#'   \item{\code{$transform_integrals()}}{Transforms the in-memory two-electron integrals of the SCF object to the MO blocks needed by ADC and returns an integral object whose blocks (\code{$oooo}, \code{$ovvo}, \code{$ovvv}, ...) are arrays.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{method}}{string. nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2). (Installed default: \code{"adc(2)"}.)}
#'   \item{\code{frozen}}{NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. (Installed default: \code{NULL}.)}
#'   \item{\code{naux}}{int. Number of auxiliary basis functions for density fitting. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_naf}}{bool. Use natural auxiliary functions (NAF) for density fitting. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{thresh_naf}}{float. Threshold for the natural auxiliary functions. Default is 1e-2. (Installed default: \code{0.01}.)}
#'   \item{\code{eris}}{object. Electron repulsion integrals in MO basis. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_heri_eris}}{bool. Save the ERIs in MO basis. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{E}}{(Installed default: \code{NULL}.)}
#'   \item{\code{P}}{(Installed default: \code{NULL}.)}
#'   \item{\code{U}}{(Installed default: \code{NULL}.)}
#'   \item{\code{X}}{(Installed default: \code{NULL}.)}
#'   \item{\code{approx_trans_moments}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blkmin}}{(Installed default: \code{4}.)}
#'   \item{\code{chkfile}}{Name of an HDF5 checkpoint file, copied from the SCF object (\code{mf$chkfile}). ADC objects do not write to it (they have no \code{$dump_chk()} method). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{compute_properties}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{evec_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_space}}{(Installed default: \code{12}.)}
#'   \item{\code{memorymin}}{(Installed default: \code{2000}.)}
#'   \item{\code{method_type}}{(Installed default: \code{"ip"}.)}
#'   \item{\code{ncvs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{scf_energy}}{Reference (SCF) energy in Hartree: \code{mf$e_tot}. Only when \code{frozen} and \code{mo_coeff} are both given (and \code{mo_energy} is not), it is the Hartree-Fock energy recomputed with those orbitals. \code{$kernel_gs()} returns the ground-state correlation energy (also stored as \code{e_corr}); the ground-state total energy is \code{scf_energy + e_corr}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{spec_factor_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{tol_residual}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{with_df}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.adc.ADC} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Ground state calculations
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     method : string
#'         nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2).
#'     frozen : NULL, int or iterables
#'         Specifies frozen orbitals.
#'         If an integer is provided, the lowest-energy orbitals are frozen.
#'         If an iterable is provided, the specified (0-based) orbital indices
#'         are excluded from the calculation.
#'         Note, the frozen attribute is immutable and cannot be modified
#'         after object instantiation.
#'     naux : int
#'         Number of auxiliary basis functions for density fitting. Default is NULL.
#'     if_naf : bool
#'         Use natural auxiliary functions (NAF) for density fitting. Default is FALSE.
#'     thresh_naf : float
#'         Threshold for the natural auxiliary functions. Default is 1e-2.
#'     eris : object
#'         Electron repulsion integrals in MO basis. Default is NULL.
#'     if_heri_eris : bool
#'         Save the ERIs in MO basis. Default is FALSE.
#'
#' Saved results
#'
#'     e_corr : float
#'         MPn correlation correction
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'
#' Examples:
#'     > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'     > mf <- scf_RHF(mol)$run()
#'     > myadc <- adc_UADC(mf)$run()
#' }
#' @seealso \code{\link{pyscf.adc}} for an overview of all \code{adc} wrappers; \code{pyscf_import("adc")$ADC} for direct access to the Python object.
#' @noMd
#' @export
adc_ADC <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                    mo_energy = NULL, f_ov = NULL, ...) {
  obj <- .pyscf_call("pyscf.adc", "ADC", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Unrestricted ADC-based frozen natural orbital (FNO) generator (\code{pyscf.adc.ADC2FNO})
#'
#' Unrestricted ADC-based frozen natural orbital (FNO) generator. The open-shell OSFNO variant follows P. Pokhilko, D. Izmodenov, and A. I. Krylov, J. Chem. Phys. 152, 034105 (2020). See \code{adc$radc_fno$RADC2FNO} for the common FNO attributes. R interface to the Python object \code{pyscf.adc.ADC2FNO}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.adc.ADC2FNO} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{mo_energy}, \code{f_ov} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("adc")$ADC2FNO(mf, frozen, mo_coeff, mo_occ, mo_energy, f_ov)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients of the reference used instead of \code{mf$mo_coeff}: for an RHF \code{mf} a matrix (AOs in rows), for a UHF \code{mf} a list of two matrices (alpha, beta) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}; orbital energies come from \code{mf} unless \code{frozen} is given, as in \code{\link{adc_RADC}} and \code{\link{adc_UADC}}. With an ROHF \code{mf} it requires \code{f_ov} (error otherwise), and the FNO calculation then fails in PySCF 2.15.0, so leave it \code{NULL} for ROHF. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Occupation numbers of the reference used instead of \code{mf$mo_occ}: for an RHF \code{mf} a 1-d array (e.g. \code{c(2, 2, 0)}), which does not change the occupied orbitals; for a UHF \code{mf} a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}}; ignored for an ROHF \code{mf}. The correction step of the FNO procedure always uses \code{mf$mo_occ}, and for a UHF \code{mf} a different occupation pattern gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy Orbital energies (Hartree) of \code{mo_coeff}: for an RHF \code{mf} a 1-d array, for a UHF or ROHF \code{mf} a 2-row matrix or a list of two 1-d arrays. Used only when both \code{frozen} and \code{mo_coeff} are given (entries of frozen orbitals are dropped); otherwise the energies of \code{mf} are used, as in \code{\link{adc_RADC}} and \code{\link{adc_UADC}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param f_ov Only used with an ROHF \code{mf} (ignored for RHF and UHF): list of two matrices, the occupied-virtual blocks of the alpha and beta Fock matrices in the orbitals \code{mo_coeff} (Hartree). It is required when \code{mo_coeff} is given (error otherwise), but that combination then fails in the FNO calculation in PySCF 2.15.0; with \code{mo_coeff = NULL} it is computed from the semicanonicalized ROHF orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.adc.radc_fno.RADC2FNO} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.adc.radc_fno.RADC2FNO} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$compute_amplitudes}, \code{$compute_correction}, \code{$compute_dyson_mo}, \code{$compute_energy}, \code{$density_fit}, \code{$dump_flags}, \code{$dump_flags_gs}, \code{$ea_adc}, \code{$ee_adc}, \code{$get_frozen_mask}, \code{$ip_adc}, \code{$ip_cvs_adc}, \code{$kernel_gs}, \code{$make_fno}, \code{$make_rdm1}, \code{$make_ref_rdm1}, \code{$make_ss_rdm1}, \code{$transform_integrals} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$analyze()}}{Prints the eigenvector analysis and, if \code{$compute_properties} is \code{TRUE}, the spectroscopic factor or amplitude analysis of the states from the last \code{$kernel()} call (verbose >= 4); returns \code{NULL}.}
#'   \item{\code{$compute_amplitudes(eris)}}{Computes the ADC ground-state amplitudes from integrals \code{eris} (from \code{$transform_integrals()}) and returns a list (t1 list, t2 list, ladder term or \code{NULL}) without changing the object.}
#'   \item{\code{$compute_correction(mf, nroots = NULL, eris = NULL, guess = NULL, if_gs = FALSE)}}{Runs a canonical-reference ADC in the current frozen-natural-orbital space and stores the FNO corrections (\code{$delta_e_corr}, and \code{$delta_e} for excited states) on the object; returns \code{NULL}. Call after \code{$make_ss_rdm1()} and \code{$make_fno()}.}
#'   \item{\code{$compute_dyson_mo()}}{Returns the Dyson orbitals of the IP or EA states from the last \code{$kernel()} call as a matrix (AOs x roots). For \code{method_type = \"ee\"} it fails in PySCF 2.15.0 (RecursionError).}
#'   \item{\code{$compute_energy(t2, eris)}}{Returns the MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy from amplitudes \code{t2} and integrals \code{eris}, and prints it at verbose >= 4.}
#'   \item{\code{$correct(e)}}{Additively-corrected excitation energies e + delta_e}
#'   \item{\code{$correct_corr(e)}}{Additively-corrected correlation energy e + delta_e_corr}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Attaches a new density-fitting object (\code{$with_df}) with auxiliary basis \code{auxbasis} to this object in place and returns it; without \code{auxbasis} the mean-field object must itself be density-fitted, because its auxiliary basis is reused.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_flags_gs(verbose = NULL)}}{Prints the class name and the memory settings (\code{$max_memory}) to the output (verbose >= 4) and returns the ADC object.}
#'   \item{\code{$ea_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} electron-attachment (EA) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ee_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} excitation (EE) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, oscillator strengths, transition-moment arrays (roots x MOs x MOs) and the solver object.}
#'   \item{\code{$get_frozen_mask()}}{Returns a logical vector over all MOs that is \code{FALSE} for the orbitals frozen by \code{$frozen} (a count or 0-based indices) and \code{TRUE} for the active ones.}
#'   \item{\code{$ip_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} ionization (IP) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ip_cvs_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} core-ionized states with core-valence-separated IP-ADC (\code{$ncvs} core orbitals, must be set) from the amplitudes of \code{$kernel_gs()}; returns a list: energies, eigenvectors, spectroscopic factors, amplitudes and the solver object.}
#'   \item{\code{$kernel(nroots = 1L, guess = NULL, eris = NULL, thresh = 0.0001, pct_occ = NULL, nvir_act = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$kernel_gs(eris = NULL, thresh = 0.0001, pct_occ = NULL, nvir_act = NULL)}}{Builds ground-state frozen natural orbitals (kept by \code{thresh}, \code{pct_occ} or \code{nvir_act}), sets \code{$frozen}, \code{$mo_coeff} and \code{$mo_energy} to the truncated space, stores the correction \code{$delta_e_corr}, and returns \code{NULL}.}
#'   \item{\code{$make_fno(rdm1_ss, mf, thresh, pct_occ, nvir_act)}}{Diagonalizes the virtual block of the density matrix \code{rdm1_ss}, keeps the natural orbitals selected by \code{thresh}, \code{pct_occ} or \code{nvir_act}, and replaces \code{$mo_coeff}, \code{$mo_energy} and \code{$frozen}; returns \code{NULL}.}
#'   \item{\code{$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns a list of excited-state one-particle density matrices (MOs x MOs, one per root) from the last \code{$kernel()} call; \code{ao_repr = TRUE} gives AO-basis matrices. Fails after \code{$kernel()} of \code{\link{adc_ADC2FNO}} with frozen orbitals in PySCF 2.15.0.}
#'   \item{\code{$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns the ground-state (reference) one-particle density matrix built from the ADC amplitudes as a matrix (MOs x MOs, trace = number of electrons); run \code{$kernel_gs()} or \code{$kernel()} first.}
#'   \item{\code{$make_ss_rdm1(nroots, guess, if_gs = FALSE)}}{Runs a canonical ADC calculation (ground state only if \code{if_gs = TRUE}) and stores the state-specific density matrix \code{$rdm1_ss} (reference density plus that of state \code{$ref_state}) and \code{$e_corr_can}; returns \code{NULL}.}
#'   \item{\code{$transform_integrals()}}{Transforms the in-memory two-electron integrals of the SCF object to the MO blocks needed by ADC and returns an integral object whose blocks (\code{$oooo}, \code{$ovvo}, \code{$ovvv}, ...) are arrays.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{delta_e}}{list of floats. Additive correction to the excitation energies. (Installed default: \code{NULL}.)}
#'   \item{\code{delta_e_corr}}{float. Additive correction to the ground state correlation energy. (Installed default: \code{NULL}.)}
#'   \item{\code{delta_e_qp}}{float. Additive correction to the quasiparticle energies. (Installed default: \code{NULL}.)}
#'   \item{\code{if_ref_qp}}{bool. When TRUE, ref_state counts quasiparticle states in IP/EA calculations, identified by spec. factor larger than is_qp, and delta_e_qp is computed. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{is_qp}}{float. Threshold for the spec. factor to determine whether an IP/EA state is a quasiparticle state. Default value is 0.5. (Installed default: \code{0.5}.)}
#'   \item{\code{e_can}}{list of floats. Canonical ADC excitation energies. (Installed default: \code{NULL}.)}
#'   \item{\code{v_can}}{array. Canonical ADC eigenvectors. (Installed default: \code{NULL}.)}
#'   \item{\code{p_can}}{array. Canonical ADC spec. factor/oscillator strength. (Installed default: \code{NULL}.)}
#'   \item{\code{p_ssfno}}{array. State-specific FNO ADC spec. factor/oscillator strength. (Installed default: \code{NULL}.)}
#'   \item{\code{e_corr_can}}{float. Canonical ADC correlation energy. (Installed default: \code{NULL}.)}
#'   \item{\code{rdm1_ss}}{array. State-specific one-particle reduced density matrix. (Installed default: \code{NULL}.)}
#'   \item{\code{ref_state}}{int. Target state for the state-specific RDM1. ref_state = 0 (default) is the ground state; ref_state = n is the nth root, or the nth quasiparticle state in IP/EA when if_ref_qp is TRUE. (Installed default: \code{NULL}.)}
#'   \item{\code{trans_guess}}{bool. Whether to use the canonical eigenvectors as the initial guess for the FNO ADC calculation. Only for IP and when the number of core-valence separation is 0. Default value is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{E}}{(Installed default: \code{NULL}.)}
#'   \item{\code{P}}{(Installed default: \code{NULL}.)}
#'   \item{\code{U}}{(Installed default: \code{NULL}.)}
#'   \item{\code{X}}{(Installed default: \code{NULL}.)}
#'   \item{\code{approx_trans_moments}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blkmin}}{(Installed default: \code{4}.)}
#'   \item{\code{chkfile}}{Name of an HDF5 checkpoint file, copied from the SCF object (\code{mf$chkfile}). ADC objects do not write to it (they have no \code{$dump_chk()} method). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{compute_properties}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{eris}}{(Installed default: \code{NULL}.)}
#'   \item{\code{evec_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{if_heri_eris}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{if_naf}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{max_space}}{(Installed default: \code{12}.)}
#'   \item{\code{memorymin}}{(Installed default: \code{2000}.)}
#'   \item{\code{method}}{(Installed default: \code{"adc(2)"}.)}
#'   \item{\code{method_type}}{(Installed default: \code{"ip"}.)}
#'   \item{\code{naux}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ncvs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{scf_energy}}{Reference (SCF) energy in Hartree: \code{mf$e_tot}. Only when \code{frozen} and \code{mo_coeff} are both given (and \code{mo_energy} is not), it is the Hartree-Fock energy recomputed with those orbitals. \code{$kernel_gs()} returns the ground-state correlation energy (also stored as \code{e_corr}); the ground-state total energy is \code{scf_energy + e_corr}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{spec_factor_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{thresh_naf}}{(Installed default: \code{0.01}.)}
#'   \item{\code{tol_residual}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{with_df}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.adc.ADC2FNO} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unrestricted ADC-based frozen natural orbital (FNO) generator.
#' The open-shell OSFNO variant follows P. Pokhilko, D. Izmodenov, and
#' A. I. Krylov, J. Chem. Phys. 152, 034105 (2020).
#' See adc$radc_fno$RADC2FNO for the common FNO attributes.
#'
#' Attributes:
#'     if_osfno : bool
#'         Truncate the alpha and beta virtual spaces as natural-orbital pairs
#'         from the SVD of the singlet density, always keeping the virtual
#'         partners of the singly occupied orbitals. Default is FALSE.
#' }
#' @seealso \code{\link{pyscf.adc}} for an overview of all \code{adc} wrappers; \code{pyscf_import("adc")$ADC2FNO} for direct access to the Python object.
#' @noMd
#' @export
adc_ADC2FNO <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                        mo_energy = NULL, f_ov = NULL, ...) {
  obj <- .pyscf_call("pyscf.adc", "ADC2FNO", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Ground state calculations (\code{pyscf.adc.RADC})
#'
#' Ground state calculations R interface to the Python object \code{pyscf.adc.RADC}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.adc.RADC} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{mo_energy} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("adc")$RADC(mf, frozen, mo_coeff, mo_occ, mo_energy)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of molecular orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first nelectron/2 columns are the occupied orbitals. The integrals and dipole matrices are transformed with these orbitals, but the orbital energies stay \code{mf$mo_energy} unless \code{frozen} is also given (see \code{mo_energy}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 or 0) of the columns of \code{mo_coeff}, e.g. \code{mf$mo_occ} or \code{c(2, 2, 0)}. It does not change which orbitals are occupied; it is used only, with \code{frozen}, for the density from which orbital energies are recomputed when \code{mo_coeff} is given without \code{mo_energy}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy 1-d array of orbital energies (Hartree) of the columns of \code{mo_coeff}, e.g. \code{mf$mo_energy}. It is used only when both \code{frozen} and \code{mo_coeff} are given (the entries of frozen orbitals are dropped); otherwise \code{mf$mo_energy} is used, or, with \code{frozen} and \code{mo_coeff} but no \code{mo_energy}, the diagonal of the Fock matrix in these orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.adc.radc.RADC} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.adc.radc.RADC} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$compute_amplitudes}, \code{$compute_dyson_mo}, \code{$compute_energy}, \code{$density_fit}, \code{$dump_flags}, \code{$dump_flags_gs}, \code{$ea_adc}, \code{$ee_adc}, \code{$get_frozen_mask}, \code{$ip_adc}, \code{$ip_cvs_adc}, \code{$kernel_gs}, \code{$make_rdm1}, \code{$make_ref_rdm1}, \code{$transform_integrals} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$analyze()}}{Prints the eigenvector analysis and, if \code{$compute_properties} is \code{TRUE}, the spectroscopic factor or amplitude analysis of the states from the last \code{$kernel()} call (verbose >= 4); returns \code{NULL}.}
#'   \item{\code{$compute_amplitudes(eris)}}{Computes the ADC ground-state amplitudes from integrals \code{eris} (from \code{$transform_integrals()}) and returns a list (t1 list, t2 list, ladder term or \code{NULL}) without changing the object.}
#'   \item{\code{$compute_dyson_mo()}}{Returns the Dyson orbitals of the IP or EA states from the last \code{$kernel()} call as a matrix (AOs x roots). For \code{method_type = \"ee\"} it fails in PySCF 2.15.0 (RecursionError).}
#'   \item{\code{$compute_energy(t2, eris)}}{Returns the MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy from amplitudes \code{t2} and integrals \code{eris}, and prints it at verbose >= 4.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Attaches a new density-fitting object (\code{$with_df}) with auxiliary basis \code{auxbasis} to this object in place and returns it; without \code{auxbasis} the mean-field object must itself be density-fitted, because its auxiliary basis is reused.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_flags_gs(verbose = NULL)}}{Prints the class name and the memory settings (\code{$max_memory}) to the output (verbose >= 4) and returns the ADC object.}
#'   \item{\code{$ea_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} electron-attachment (EA) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ee_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} excitation (EE) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, oscillator strengths, transition-moment arrays (roots x MOs x MOs) and the solver object.}
#'   \item{\code{$get_frozen_mask()}}{Returns a logical vector over all MOs that is \code{FALSE} for the orbitals frozen by \code{$frozen} (a count or 0-based indices) and \code{TRUE} for the active ones.}
#'   \item{\code{$ip_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} ionization (IP) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix, MOs x roots) and the solver object.}
#'   \item{\code{$ip_cvs_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} core-ionized states with core-valence-separated IP-ADC (\code{$ncvs} core orbitals, must be set) from the amplitudes of \code{$kernel_gs()}; returns a list: energies, eigenvectors, spectroscopic factors, amplitudes and the solver object.}
#'   \item{\code{$kernel(nroots = 1L, guess = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$kernel_gs(eris = NULL)}}{Computes the ADC ground-state (MPn) amplitudes and correlation energy without excited states, stores \code{$e_corr}, \code{$t1} and \code{$t2}, and returns them as a list.}
#'   \item{\code{$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns a list of excited-state one-particle density matrices (MOs x MOs, one per root) from the last \code{$kernel()} call; \code{ao_repr = TRUE} gives AO-basis matrices. Fails after \code{$kernel()} of \code{\link{adc_ADC2FNO}} with frozen orbitals in PySCF 2.15.0.}
#'   \item{\code{$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns the ground-state (reference) one-particle density matrix built from the ADC amplitudes as a matrix (MOs x MOs, trace = number of electrons); run \code{$kernel_gs()} or \code{$kernel()} first.}
#'   \item{\code{$transform_integrals()}}{Transforms the in-memory two-electron integrals of the SCF object to the MO blocks needed by ADC and returns an integral object whose blocks (\code{$oooo}, \code{$ovvo}, \code{$ovvv}, ...) are arrays.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{method}}{string. nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2). (Installed default: \code{"adc(2)"}.)}
#'   \item{\code{frozen}}{NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. (Installed default: \code{NULL}.)}
#'   \item{\code{naux}}{int. Number of auxiliary basis functions for density fitting. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_naf}}{bool. Use natural auxiliary functions (NAF) for density fitting. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{thresh_naf}}{float. Threshold for the natural auxiliary functions. Default is 1e-2. (Installed default: \code{0.01}.)}
#'   \item{\code{eris}}{object. Electron repulsion integrals in MO basis. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_heri_eris}}{bool. Save the ERIs in MO basis. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{E}}{(Installed default: \code{NULL}.)}
#'   \item{\code{P}}{(Installed default: \code{NULL}.)}
#'   \item{\code{U}}{(Installed default: \code{NULL}.)}
#'   \item{\code{X}}{(Installed default: \code{NULL}.)}
#'   \item{\code{approx_trans_moments}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blkmin}}{(Installed default: \code{4}.)}
#'   \item{\code{chkfile}}{Name of an HDF5 checkpoint file, copied from the SCF object (\code{mf$chkfile}). ADC objects do not write to it (they have no \code{$dump_chk()} method). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{compute_properties}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{evec_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_space}}{(Installed default: \code{12}.)}
#'   \item{\code{memorymin}}{(Installed default: \code{2000}.)}
#'   \item{\code{method_type}}{(Installed default: \code{"ip"}.)}
#'   \item{\code{ncvs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{scf_energy}}{Reference (SCF) energy in Hartree: \code{mf$e_tot}. Only when \code{frozen} and \code{mo_coeff} are both given (and \code{mo_energy} is not), it is the Hartree-Fock energy recomputed with those orbitals. \code{$kernel_gs()} returns the ground-state correlation energy (also stored as \code{e_corr}); the ground-state total energy is \code{scf_energy + e_corr}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{spec_factor_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{tol_residual}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{with_df}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.adc.RADC} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Ground state calculations
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     method : string
#'         nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2).
#'     frozen : NULL, int or iterables
#'         Specifies frozen orbitals.
#'         If an integer is provided, the lowest-energy orbitals are frozen.
#'         If an iterable is provided, the specified (0-based) orbital indices
#'         are excluded from the calculation.
#'         Note, the frozen attribute is immutable and cannot be modified
#'         after object instantiation.
#'     naux : int
#'         Number of auxiliary basis functions for density fitting. Default is NULL.
#'     if_naf : bool
#'         Use natural auxiliary functions (NAF) for density fitting. Default is FALSE.
#'     thresh_naf : float
#'         Threshold for the natural auxiliary functions. Default is 1e-2.
#'     eris : object
#'         Electron repulsion integrals in MO basis. Default is NULL.
#'     if_heri_eris : bool
#'         Save the ERIs in MO basis. Default is FALSE.
#'
#' Saved results
#'
#'     e_corr : float
#'         MPn correlation correction
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'
#' Examples:
#'     > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'     > mf <- scf_RHF(mol)$run()
#'     > myadc <- adc_RADC(mf)$run()
#' }
#' @seealso \code{\link{pyscf.adc}} for an overview of all \code{adc} wrappers; \code{pyscf_import("adc")$RADC} for direct access to the Python object.
#' @noMd
#' @export
adc_RADC <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                     mo_energy = NULL, ...) {
  obj <- .pyscf_call("pyscf.adc", "RADC", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Ground state calculations (\code{pyscf.adc.UADC})
#'
#' Ground state calculations R interface to the Python object \code{pyscf.adc.UADC}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.adc.UADC} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{mo_energy}, \code{f_ov} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("adc")$UADC(mf, frozen, mo_coeff, mo_occ, mo_energy, f_ov)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. PySCF default: \code{NULL}.
#' @param mo_coeff Alpha and beta molecular orbital coefficients used instead of those of \code{mf}: a list of two matrices (AOs in rows) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}; an RHF \code{mf} is first converted to UHF. With an ROHF \code{mf}, \code{NULL} means the ROHF orbitals are semicanonicalized, while a given \code{mo_coeff} requires \code{f_ov} and, for the orbital energies, \code{frozen} and \code{mo_energy} (e.g. \code{frozen = list(0L, 0L)}); otherwise an error is raised. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Occupation numbers (1 or 0) of the alpha and beta orbitals: a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}} or a list of two 1-d arrays; ignored for an ROHF \code{mf}. Without \code{frozen} the first orbitals (by electron count) are occupied whatever \code{mo_occ} says; with \code{frozen} it decides which remaining orbitals are occupied and gives the density for recomputing orbital energies. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy Alpha and beta orbital energies (Hartree) of \code{mo_coeff}: a 2-row matrix like \code{mf$mo_energy} of \code{\link{scf_UHF}} or a list of two 1-d arrays. Used only when both \code{frozen} and \code{mo_coeff} are given (entries of frozen orbitals are dropped); otherwise the energies of \code{mf} (or of the semicanonicalized ROHF orbitals) are used, or, with \code{frozen} and \code{mo_coeff} but no \code{mo_energy}, the diagonals of the Fock matrices in these orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param f_ov Only used with an ROHF \code{mf}: list of two matrices, the occupied-virtual blocks of the alpha and beta Fock matrices in the orbitals \code{mo_coeff} (nocc_alpha x nvir_alpha and nocc_beta x nvir_beta, Hartree). It is required when \code{mo_coeff} is given (error otherwise); with \code{mo_coeff = NULL} it is computed when the ROHF orbitals are semicanonicalized. Ignored for a UHF \code{mf}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.adc.uadc.UADC} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.adc.uadc.UADC} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$compute_amplitudes}, \code{$compute_dyson_mo}, \code{$compute_energy}, \code{$density_fit}, \code{$dump_flags}, \code{$dump_flags_gs}, \code{$ea_adc}, \code{$ee_adc}, \code{$get_frozen_mask}, \code{$ip_adc}, \code{$ip_cvs_adc}, \code{$kernel_gs}, \code{$make_rdm1}, \code{$make_ref_rdm1}, \code{$semi_canonicalize_orbitals}, \code{$transform_integrals} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$analyze()}}{Prints the eigenvector analysis and, if \code{$compute_properties} is \code{TRUE}, the spectroscopic factor or amplitude analysis of the states from the last \code{$kernel()} call (verbose >= 4); returns \code{NULL}.}
#'   \item{\code{$compute_amplitudes(eris)}}{Computes the unrestricted ADC ground-state amplitudes from integrals \code{eris} (from \code{$transform_integrals()}) and returns a list (t1, t2, ladder terms) of nested spin-block lists without changing the object.}
#'   \item{\code{$compute_dyson_mo()}}{Returns the Dyson orbitals of the IP or EA states from the last \code{$kernel()} call as a list of two matrices (alpha, beta; AOs x roots).}
#'   \item{\code{$compute_energy(t1, t2, eris)}}{Returns the unrestricted MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy from amplitudes \code{t1}, \code{t2} and integrals \code{eris}, and prints it at verbose >= 4.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Attaches a new density-fitting object (\code{$with_df}) with auxiliary basis \code{auxbasis} to this object in place and returns it; without \code{auxbasis} the mean-field object must itself be density-fitted, because its auxiliary basis is reused.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_flags_gs(verbose = NULL)}}{Prints the class name and the memory settings (\code{$max_memory}) to the output (verbose >= 4) and returns the ADC object.}
#'   \item{\code{$ea_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} electron-attachment (EA) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, alpha/beta list of transition amplitudes and the solver object.}
#'   \item{\code{$ee_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} excitation (EE) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, oscillator strengths, alpha/beta list of transition amplitudes and the solver object.}
#'   \item{\code{$get_frozen_mask()}}{Returns a list of two logical vectors (alpha, beta) over the MOs that are \code{FALSE} for orbitals frozen by \code{$frozen} (\code{NULL} or a pair of counts or 0-based index vectors).}
#'   \item{\code{$ip_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} ionization (IP) ADC states from the ground-state amplitudes of \code{$kernel_gs()} and returns a list: energies, eigenvectors, spectroscopic factors, alpha/beta list of transition amplitudes and the solver object.}
#'   \item{\code{$ip_cvs_adc(nroots = 1L, guess = NULL, eris = NULL)}}{Computes \code{nroots} core-ionized states with core-valence-separated IP-ADC (\code{$ncvs} core orbitals, must be set) from the amplitudes of \code{$kernel_gs()}; returns a list: energies, eigenvectors, spectroscopic factors, alpha/beta amplitudes and the solver object.}
#'   \item{\code{$kernel(nroots = 1L, guess = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$kernel_gs(eris = NULL)}}{Computes the ADC ground-state (MPn) amplitudes and correlation energy without excited states, stores \code{$e_corr}, \code{$t1} and \code{$t2}, and returns them as a list.}
#'   \item{\code{$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns the excited-state one-particle density matrices from the last \code{$kernel()} call as a list of two lists (alpha, beta) of MO matrices, one per root; \code{ao_repr = TRUE} gives AO-basis matrices.}
#'   \item{\code{$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)}}{Returns the ground-state (reference) one-particle density matrices built from the ADC amplitudes as a list of two MO matrices (alpha, beta); run \code{$kernel_gs()} or \code{$kernel()} first.}
#'   \item{\code{$semi_canonicalize_orbitals(f, nocc, C)}}{Diagonalizes the occupied-occupied and virtual-virtual blocks (\code{nocc} occupied) of Fock matrix \code{f} and returns a list: rotated coefficients \code{C}, block eigenvalues, the occupied-virtual Fock block and the transformed Fock matrix.}
#'   \item{\code{$transform_integrals()}}{Transforms the in-memory two-electron integrals of the SCF object to the alpha/beta MO blocks needed by ADC and returns an integral object whose blocks (\code{$oooo}, \code{$OOOO}, \code{$ovVO}, ...) are arrays.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{method}}{string. nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2). (Installed default: \code{"adc(2)"}.)}
#'   \item{\code{frozen}}{NULL, int or iterables. Specifies frozen orbitals. If an integer is provided, the lowest-energy orbitals are frozen. If an iterable is provided, the specified (0-based) orbital indices are excluded from the calculation. Note, the \code{frozen} attribute is immutable and cannot be modified after object instantiation. (Installed default: \code{NULL}.)}
#'   \item{\code{naux}}{int. Number of auxiliary basis functions for density fitting. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_naf}}{bool. Use natural auxiliary functions (NAF) for density fitting. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{thresh_naf}}{float. Threshold for the natural auxiliary functions. Default is 1e-2. (Installed default: \code{0.01}.)}
#'   \item{\code{eris}}{object. Electron repulsion integrals in MO basis. Default is NULL. (Installed default: \code{NULL}.)}
#'   \item{\code{if_heri_eris}}{bool. Save the ERIs in MO basis. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{E}}{(Installed default: \code{NULL}.)}
#'   \item{\code{P}}{(Installed default: \code{NULL}.)}
#'   \item{\code{U}}{(Installed default: \code{NULL}.)}
#'   \item{\code{approx_trans_moments}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of an HDF5 checkpoint file, copied from the SCF object (\code{mf$chkfile}). ADC objects do not write to it (they have no \code{$dump_chk()} method). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{compute_properties}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{compute_spin_square}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{evec_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{f_ov}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_space}}{(Installed default: \code{200}.)}
#'   \item{\code{method_type}}{(Installed default: \code{"ip"}.)}
#'   \item{\code{ncvs}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nocc_a}}{(Installed default: \code{5}.)}
#'   \item{\code{nocc_b}}{(Installed default: \code{5}.)}
#'   \item{\code{nvir_a}}{(Installed default: \code{2}.)}
#'   \item{\code{nvir_b}}{(Installed default: \code{2}.)}
#'   \item{\code{scf_energy}}{Reference (SCF) energy in Hartree: \code{mf$e_tot}. Only when \code{frozen} and \code{mo_coeff} are both given (and \code{mo_energy} is not), it is the Hartree-Fock energy recomputed with those orbitals. \code{$kernel_gs()} returns the ground-state correlation energy (also stored as \code{e_corr}); the ground-state total energy is \code{scf_energy + e_corr}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{spec_factor_print_tol}}{(Installed default: \code{0.1}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{tol_residual}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{with_df}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.adc.UADC} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Ground state calculations
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     method : string
#'         nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2).
#'     frozen : NULL, int or iterables
#'         Specifies frozen orbitals.
#'         If an integer is provided, the lowest-energy orbitals are frozen.
#'         If an iterable is provided, the specified (0-based) orbital indices
#'         are excluded from the calculation.
#'         Note, the frozen attribute is immutable and cannot be modified
#'         after object instantiation.
#'     naux : int
#'         Number of auxiliary basis functions for density fitting. Default is NULL.
#'     if_naf : bool
#'         Use natural auxiliary functions (NAF) for density fitting. Default is FALSE.
#'     thresh_naf : float
#'         Threshold for the natural auxiliary functions. Default is 1e-2.
#'     eris : object
#'         Electron repulsion integrals in MO basis. Default is NULL.
#'     if_heri_eris : bool
#'         Save the ERIs in MO basis. Default is FALSE.
#'
#' Saved results
#'
#'     e_corr : float
#'         MPn correlation correction
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'
#' Examples:
#'     > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'     > mf <- scf_RHF(mol)$run()
#'     > myadc <- adc_UADC(mf)$run()
#' }
#' @seealso \code{\link{pyscf.adc}} for an overview of all \code{adc} wrappers; \code{pyscf_import("adc")$UADC} for direct access to the Python object.
#' @noMd
#' @export
adc_UADC <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                     mo_energy = NULL, f_ov = NULL, ...) {
  obj <- .pyscf_call("pyscf.adc", "UADC", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
