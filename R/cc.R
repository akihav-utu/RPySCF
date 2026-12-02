# Coupled-cluster methods
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module cc: Coupled-cluster methods
#'
#' The Python module \code{pyscf.cc} itself is loaded with \code{pyscf_import("cc")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.cc} has an R wrapper named \code{cc_<Python name>} (13 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{cc_BCCD}}, \code{\link{cc_CCSD}} and \code{\link{cc_CCSDT}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{cc_BCCD}}}{Brueckner coupled-cluster doubles (BCCD).}
#'   \item{\code{\link{cc_CCSD}}}{restricted CCSD.}
#'   \item{\code{\link{cc_CCSDT}}}{RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations.}
#'   \item{\code{\link{cc_CCSDTQ}}}{RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations.}
#'   \item{\code{\link{cc_FNOCCSD}}}{Frozen natural orbital CCSD.}
#'   \item{\code{\link{cc_GCCSD}}}{Generalized (spin-orbital) CCSD.}
#'   \item{\code{\link{cc_QCISD}}}{restricted QCISD.}
#'   \item{\code{\link{cc_RCCSD}}}{restricted CCSD.}
#'   \item{\code{\link{cc_RCCSDT}}}{RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations.}
#'   \item{\code{\link{cc_RCCSDTQ}}}{RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations.}
#'   \item{\code{\link{cc_RQCISD}}}{restricted QCISD.}
#'   \item{\code{\link{cc_UCCSD}}}{Unrestricted CCSD.}
#'   \item{\code{\link{cc_UCCSDT}}}{UHF-CCSDT with symmetry-unique T3 storage: - t3_aaa, t3_bbb:  i < j < k, a < b < c -...}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("cc.addons")}: \code{addons}, \code{bccd}, \code{ccsd}, \code{ccsd_lambda}, \code{ccsd_rdm}, \code{dfccsd}, \code{dfuccsd}, \code{eom_gccsd}, \code{eom_rccsd}, \code{eom_uccsd}, \code{gccsd}, \code{gccsd_rdm}, \code{gintermediates}, \code{qcisd}, \code{rccsd}, \code{rccsdt}, \code{rccsdt_highm}, \code{rccsdtq}, \code{rccsdtq_highm}, \code{rintermediates}, \code{uccsd}, \code{uccsd_rdm}, \code{uccsdt}, \code{uccsdt_highm}, \code{uintermediates}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.cc
#' @noMd
NULL

#' Brueckner coupled-cluster doubles (BCCD) (\code{pyscf.cc.BCCD})
#'
#' Creates a Brueckner coupled-cluster (BCCD) object: a CCSD object (as from \code{\link{cc_CCSD}}) whose \code{$kernel()} first runs CCSD with \code{conv_tol} 1e-3 and then rotates the orbitals in an outer loop until the T1 amplitudes vanish. \code{$kernel()} returns the total energy (Hartree); the orbitals of the underlying SCF object are modified. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.cc.BCCD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.cc.BCCD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{u}, \code{conv_tol_normu}, \code{max_cycle}, \code{diis}, \code{canonicalization} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$BCCD(mf, frozen, u, conv_tol_normu, max_cycle, diis, canonicalization)$set(...)}.
#' Whole numbers given for \code{frozen}, \code{max_cycle} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param u Initial orbital transformation (unitary) matrix of the Brueckner loop; for an unrestricted reference an array of alpha and beta matrices. \code{NULL} builds it from the CCSD T1 amplitudes. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @param conv_tol_normu Numeric. Convergence threshold of the Brueckner loop: it stops when the norm of the T1 amplitudes is below this value. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-05}.
#' @param max_cycle int. max number of iterations.  Default is 50. PySCF default: \code{20L}.
#' @param diis Logical. Whether to use DIIS extrapolation of the accumulated orbital rotation, with the T1 amplitudes as error vector. [Taken from pyscf help prose]. PySCF default: \code{TRUE}.
#' @param canonicalization Logical. Whether to semi-canonicalize the final Brueckner orbitals (diagonalize the occupied-occupied and virtual-virtual Fock blocks of the active orbitals). [Taken from pyscf help prose]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.BCCD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.BCCD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMEESinglet}, \code{$EOMEESpinFlip}, \code{$EOMEETriplet}, \code{$EOMIP}, \code{$Gradients}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_d1_diagnostic}, \code{$get_d2_diagnostic}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$kernel}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work; of \code{$get_t1_diagnostic} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEA_Ta(...)}}{Class for EOM EACCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes the lowest excitation energies over singlet, triplet and spin-flip states.}
#'   \item{\code{$EOMEESinglet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESinglet}) for this coupled-cluster object; its \code{$kernel()} computes singlet excitation energies.}
#'   \item{\code{$EOMEESpinFlip(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESpinFlip}) for this coupled-cluster object; its \code{$kernel()} computes spin-flip excitation energies.}
#'   \item{\code{$EOMEETriplet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEETriplet}) for this coupled-cluster object; its \code{$kernel()} computes triplet excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$EOMIP_Ta(...)}}{Class for EOM IPCCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the CCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD over singlet, triplet and spin-flip states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{CCSD correlation energy}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for singlet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for triplet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-flip EOM-EE-CCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$get_d1_diagnostic(t1 = NULL)}}{Returns the D1 diagnostic (Janssen and Nielsen, 1998) of the T1 amplitudes (default: \code{t1}): the largest singular value of the T1 matrix, as a number.}
#'   \item{\code{$get_d2_diagnostic(t2 = NULL)}}{Returns the D2 diagnostic (Nielsen and Janssen, 1999) of the T2 amplitudes (default: \code{t2}) as a number: the square root of the largest eigenvalue of the occupied or virtual T2 contraction (defined for closed shells).}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$get_t1_diagnostic(t1 = NULL)}}{Returns the t1 amplitude norm, normalized by number of correlated electrons}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel()}}{Runs Brueckner CCSD: a loosely converged CCSD (\code{conv_tol} 1e-3) followed by orbital rotations until the T1 amplitudes vanish; updates \code{mo_coeff} of the object and of its mean-field object, \code{t1}, \code{t2}, and returns the total energy.}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the CCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} (same shapes as \code{t1}, \code{t2}).}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. Neither \code{$kernel()} nor \code{$dump_chk()} writes to it for a BCCD object. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$BCCD} for direct access to the Python object.
#' @noMd
#' @export
cc_BCCD <- function(mf, frozen = NULL, u = NULL, conv_tol_normu = 1e-05,
                    max_cycle = 20L, diis = TRUE, canonicalization = TRUE,
                    ...) {
  obj <- .pyscf_call("pyscf.cc", "BCCD", .supplied_args(dots = FALSE),
              int_args = c("frozen", "max_cycle"))
  .pyscf_set(obj, list(...))
}

#' restricted CCSD (\code{pyscf.cc.CCSD})
#'
#' restricted CCSD R interface to the Python object \code{pyscf.cc.CCSD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.CCSD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$CCSD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. For a UHF \code{mf}: a list of two matrices (alpha, beta) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. For a UHF \code{mf}: a 2-row matrix (alpha, beta; entries 1 or 0) like \code{mf$mo_occ} of \code{\link{scf_UHF}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.ccsd.CCSD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.ccsd.CCSD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMEESinglet}, \code{$EOMEESpinFlip}, \code{$EOMEETriplet}, \code{$EOMIP}, \code{$Gradients}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_d1_diagnostic}, \code{$get_d2_diagnostic}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work; of \code{$get_t1_diagnostic} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEA_Ta(...)}}{Class for EOM EACCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes the lowest excitation energies over singlet, triplet and spin-flip states.}
#'   \item{\code{$EOMEESinglet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESinglet}) for this coupled-cluster object; its \code{$kernel()} computes singlet excitation energies.}
#'   \item{\code{$EOMEESpinFlip(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESpinFlip}) for this coupled-cluster object; its \code{$kernel()} computes spin-flip excitation energies.}
#'   \item{\code{$EOMEETriplet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEETriplet}) for this coupled-cluster object; its \code{$kernel()} computes triplet excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$EOMIP_Ta(...)}}{Class for EOM IPCCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the CCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD over singlet, triplet and spin-flip states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{CCSD correlation energy}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for singlet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for triplet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-flip EOM-EE-CCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$get_d1_diagnostic(t1 = NULL)}}{Returns the D1 diagnostic (Janssen and Nielsen, 1998) of the T1 amplitudes (default: \code{t1}): the largest singular value of the T1 matrix, as a number.}
#'   \item{\code{$get_d2_diagnostic(t2 = NULL)}}{Returns the D2 diagnostic (Nielsen and Janssen, 1999) of the T2 amplitudes (default: \code{t2}) as a number: the square root of the largest eigenvalue of the occupied or virtual T2 contraction (defined for closed shells).}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$get_t1_diagnostic(t1 = NULL)}}{Returns the t1 amplitude norm, normalized by number of correlated electrons}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the CCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} (same shapes as \code{t1}, \code{t2}).}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.CCSD} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' restricted CCSD
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory
#'     conv_tol : float
#'         converge threshold.  Default is 1e-7.
#'     conv_tol_normt : float
#'         converge threshold for norm(t1,t2).  Default is 1e-5.
#'     max_cycle : int
#'         max number of iterations.  Default is 50.
#'     diis_space : int
#'         DIIS space size.  Default is 6.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 0.
#'     iterative_damping : float
#'         The self consistent damping parameter.
#'     direct : bool
#'         AO-direct CCSD. Default is FALSE.
#'     async_io : bool
#'         Allow for asynchronous function execution. Default is TRUE.
#'     incore_complete : bool
#'         Avoid all I/O (also for DIIS). Default is FALSE.
#'     level_shift : float
#'         A shift on virtual orbital energies to stabilize the CCSD iteration
#'     frozen : int or list
#'         If integer is given, the inner-most orbitals are frozen from CC
#'         amplitudes.  Given the orbital indices (0-based) in a list, both
#'         occupied and virtual orbitals can be frozen in CC calculation.
#'
#'         > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'         > mf <- scf_RHF(mol)$run()
#'         > # freeze 2 core orbitals
#'         > mycc <- cc_CCSD(mf)$set(frozen = 2L)$run()
#'         > # auto-generate the number of core orbitals to be frozen (1 in this case)
#'         > mycc <- cc_CCSD(mf)$set_frozen()$run()
#'         > # freeze 2 core orbitals and 3 high lying unoccupied orbitals
#'         > mycc$set(frozen = c(0L, 1L, 16L, 17L, 18L))$run()
#'
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the CCSD iteration converged
#'     e_corr : float
#'         CCSD correlation correction
#'     e_tot : float
#'         Total CCSD energy (HF + correlation)
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'     l1, l2 :
#'         Lambda amplitudes l1[i,a], l2[i,j,a,b]  (i,j in occ, a,b in virt)
#'     cycles : int
#'         The number of iteration cycles performed
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$CCSD} for direct access to the Python object.
#' @noMd
#' @export
cc_CCSD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "CCSD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations (\code{pyscf.cc.CCSDT})
#'
#' Creates a CCSDT (coupled cluster with full triples, T1-dressed formalism) object for an SCF object: \code{\link{cc_RCCSDT}} for RHF/ROHF-type references, \code{\link{cc_UCCSDT}} for UHF (ROHF is converted to UHF); GHF is not supported. Run it with \code{$kernel()}. [Taken from pyscf help prose] R interface to the Python object \code{pyscf.cc.CCSDT}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.cc.CCSDT}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{compact_tamps} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$CCSDT(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (AOs in rows; alpha and beta matrices for UHF) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Orbital occupation numbers used instead of \code{mf$mo_occ}: a numeric vector, or alpha and beta vectors (e.g. a 2-row matrix) for UHF. \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param compact_tamps Logical. If \code{TRUE}, the T3 amplitudes are stored only for unique occupied-index combinations (i <= j <= k); if \code{FALSE}, the implementation storing the full amplitude arrays is used. [Taken from pyscf help prose]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.rccsdt.RCCSDT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.rccsdt.RCCSDT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$ccsdt}, \code{$ccsdt_q}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_einsum_backend}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(tamps)}}{Convert T-amplitudes to a vector form, storing only symmetry-unique elements (triangular components)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$build_unique_tamps_map()}}{Build the mapping for the symmetry-unique part of the T-amplitudes}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ccsdt(tamps = NULL, eris = NULL)}}{Runs the coupled-cluster iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1, T2, T3 amplitudes, plus T4 for \code{\link{cc_RCCSDTQ}}) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ccsdt_q(tamps = NULL, eris = NULL)}}{Computes the CCSDT[Q] and CCSDT(Q) perturbative quadruples corrections from \code{tamps} (default: the stored amplitudes) and returns them as \code{list(e_q_bracket, e_q_paren)}; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (\code{tamps}) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns the object; if \code{chkfile} is empty, nothing is written.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(tamps, eris = NULL)}}{CC correlation energy for an RHF reference}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Initialize CC T-amplitudes for an RHF reference}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(tamps = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$memory_estimate_log()}}{Estimate the memory cost}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CC calculation}
#'   \item{\code{$run_diis(tamps, istep, normt, de, adiis)}}{Returns the amplitude list \code{tamps} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_einsum_backend(backend)}}{Sets \code{einsum_backend} (\code{"numpy"}, \code{"pyscf"} or \code{"pytblis"}, which falls back to numpy without the optional pytblis library) for later calculations and returns \code{NULL}; unknown names fail only when a calculation runs.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$setup_tri2block()}}{Build the map used to unpack and accumulate between the triangular-stored T3 and the block of full T3 tensor}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$tamps_full2tri(tamps_full)}}{Convert full T amplitudes to their triangular-stored form}
#'   \item{\code{$tamps_tri2full(tamps_tri)}}{Convert triangular-stored T amplitudes to their full tensor form}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$update_amps_(tamps, eris)}}{Update RCCSDT amplitudes in place, with T3 amplitudes stored in triangular form}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the amplitude vector over all excitation levels n = 1, ..., \code{cc_order} (3 for CCSDT, 4 for CCSDTQ), the sum of choose(nocc + n - 1, n) * nvir^n (occupied indices stored as unique combinations).}
#'   \item{\code{$vector_to_amplitudes(vector)}}{Reconstruct T-amplitudes from a vector, expanding the stored unique elements into the full tensor}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blksize}}{(Installed default: \code{8}.)}
#'   \item{\code{blksize_oooo}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oovv}}{(Installed default: \code{4}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cc_order}}{(Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{do_diis_max_t}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{einsum_backend}}{(Installed default: \code{"numpy"}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unique_tamps_map}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$CCSDT} for direct access to the Python object.
#' @noMd
#' @export
cc_CCSDT <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                     compact_tamps = TRUE, ...) {
  obj <- .pyscf_call("pyscf.cc", "CCSDT", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations (\code{pyscf.cc.CCSDTQ})
#'
#' Creates a restricted CCSDTQ (coupled cluster with full triples and quadruples) object for an RHF object (as \code{\link{cc_RCCSDTQ}}); UHF, ROHF and GHF references are not supported. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.cc.CCSDTQ}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.cc.CCSDTQ}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{compact_tamps} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$CCSDTQ(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param compact_tamps Logical. If \code{TRUE}, the T4 amplitudes are stored only for unique occupied-index combinations (i <= j <= k <= l); if \code{FALSE}, the implementation storing the full amplitude arrays is used. [Taken from pyscf help prose]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.rccsdtq.RCCSDTQ} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.rccsdtq.RCCSDTQ} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$ccsdt}, \code{$ccsdt_q}, \code{$ccsdtq}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_einsum_backend}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(tamps)}}{Convert T-amplitudes to a vector form, storing only symmetry-unique elements (triangular components)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$build_unique_tamps_map()}}{Build the mapping for the symmetry-unique part of the T-amplitudes}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ccsdt(tamps = NULL, eris = NULL)}}{Runs the coupled-cluster iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1, T2, T3 amplitudes, plus T4 for \code{\link{cc_RCCSDTQ}}) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ccsdt_q(tamps = NULL, eris = NULL)}}{Computes the CCSDT[Q] and CCSDT(Q) perturbative quadruples corrections from \code{tamps} (default: the stored amplitudes) and returns them as \code{list(e_q_bracket, e_q_paren)}; the object is not changed.}
#'   \item{\code{$ccsdtq(tamps = NULL, eris = NULL)}}{Runs the CCSDTQ iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1 to T4 amplitudes) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (\code{tamps}) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns the object; if \code{chkfile} is empty, nothing is written.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(tamps, eris = NULL)}}{CC correlation energy for an RHF reference}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Initialize CC T-amplitudes for an RHF reference}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(tamps = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$memory_estimate_log()}}{Estimate the memory cost}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CC calculation}
#'   \item{\code{$run_diis(tamps, istep, normt, de, adiis)}}{Returns the amplitude list \code{tamps} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_einsum_backend(backend)}}{Sets \code{einsum_backend} (\code{"numpy"}, \code{"pyscf"} or \code{"pytblis"}, which falls back to numpy without the optional pytblis library) for later calculations and returns \code{NULL}; unknown names fail only when a calculation runs.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$setup_tri2block()}}{Build the map used to unpack and accumulate between the triangular-stored T3 and the block of full T3 tensor}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$tamps_full2tri(tamps_full)}}{Convert full T amplitudes to their triangular-stored form}
#'   \item{\code{$tamps_tri2full(tamps_tri)}}{Convert triangular-stored T amplitudes to their full tensor form}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$update_amps_(tamps, eris)}}{Update RCCSDTQ amplitudes in place, with T4 amplitudes stored in triangular form}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the amplitude vector over all excitation levels n = 1, ..., \code{cc_order} (3 for CCSDT, 4 for CCSDTQ), the sum of choose(nocc + n - 1, n) * nvir^n (occupied indices stored as unique combinations).}
#'   \item{\code{$vector_to_amplitudes(vector)}}{Reconstruct T-amplitudes from a vector, expanding the stored unique elements into the full tensor}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blksize}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oooo}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oovv}}{(Installed default: \code{4}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cc_order}}{(Installed default: \code{4}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{do_diis_max_t}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{einsum_backend}}{(Installed default: \code{"numpy"}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unique_tamps_map}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$CCSDTQ} for direct access to the Python object.
#' @noMd
#' @export
cc_CCSDTQ <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                      compact_tamps = TRUE, ...) {
  obj <- .pyscf_call("pyscf.cc", "CCSDTQ", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Frozen natural orbital CCSD (\code{pyscf.cc.FNOCCSD})
#'
#' Frozen natural orbital CCSD R interface to the Python object \code{pyscf.cc.FNOCCSD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.FNOCCSD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{thresh}, \code{pct_occ}, \code{nvir_act}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$FNOCCSD(mf, thresh, pct_occ, nvir_act, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param thresh float. Threshold on NO occupation numbers. Default is 1e-6 (very conservative). PySCF default: \code{1e-06}.
#' @param pct_occ float. Percentage of total occupation number. Default is NULL. If present, overrides \code{thresh}. PySCF default: \code{NULL}.
#' @param nvir_act int. Number of virtual NOs to keep. Default is NULL. If present, overrides \code{thresh} and \code{pct_occ}. PySCF default: \code{NULL}.
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.ccsd.CCSD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.ccsd.CCSD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMEESinglet}, \code{$EOMEESpinFlip}, \code{$EOMEETriplet}, \code{$EOMIP}, \code{$Gradients}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_d1_diagnostic}, \code{$get_d2_diagnostic}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work; of \code{$get_t1_diagnostic} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEA_Ta(...)}}{Class for EOM EACCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes the lowest excitation energies over singlet, triplet and spin-flip states.}
#'   \item{\code{$EOMEESinglet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESinglet}) for this coupled-cluster object; its \code{$kernel()} computes singlet excitation energies.}
#'   \item{\code{$EOMEESpinFlip(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESpinFlip}) for this coupled-cluster object; its \code{$kernel()} computes spin-flip excitation energies.}
#'   \item{\code{$EOMEETriplet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEETriplet}) for this coupled-cluster object; its \code{$kernel()} computes triplet excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$EOMIP_Ta(...)}}{Class for EOM IPCCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the CCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD over singlet, triplet and spin-flip states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{CCSD correlation energy}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for singlet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for triplet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-flip EOM-EE-CCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$get_d1_diagnostic(t1 = NULL)}}{Returns the D1 diagnostic (Janssen and Nielsen, 1998) of the T1 amplitudes (default: \code{t1}): the largest singular value of the T1 matrix, as a number.}
#'   \item{\code{$get_d2_diagnostic(t2 = NULL)}}{Returns the D2 diagnostic (Nielsen and Janssen, 1999) of the T2 amplitudes (default: \code{t2}) as a number: the square root of the largest eigenvalue of the occupied or virtual T2 contraction (defined for closed shells).}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$get_t1_diagnostic(t1 = NULL)}}{Returns the t1 amplitude norm, normalized by number of correlated electrons}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the CCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} (same shapes as \code{t1}, \code{t2}).}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{delta_emp2}}{MP2 correction for the virtual orbitals left out by the frozen natural orbitals (Hartree): the MP2 correlation energy with all virtual orbitals minus that in the truncated natural-orbital space, computed when the object is created. It is not included in \code{e_corr} or \code{e_tot}; the corrected energy is \code{e_tot + delta_emp2}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.FNOCCSD} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Frozen natural orbital CCSD
#'
#' Attributes:
#'     thresh : float
#'         Threshold on NO occupation numbers. Default is 1e-6 (very conservative).
#'     pct_occ : float
#'         Percentage of total occupation number. Default is NULL. If present, overrides thresh.
#'     nvir_act : int
#'         Number of virtual NOs to keep. Default is NULL. If present, overrides thresh and pct_occ.
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$FNOCCSD} for direct access to the Python object.
#' @noMd
#' @export
cc_FNOCCSD <- function(mf, thresh = 1e-06, pct_occ = NULL, nvir_act = NULL,
                       frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "FNOCCSD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Generalized (spin-orbital) CCSD (\code{pyscf.cc.GCCSD})
#'
#' Creates a generalized (spin-orbital) CCSD object; a non-GHF SCF object is first converted to GHF (e.g. from \code{\link{scf_RHF}} or \code{\link{scf_GHF}}). Density-fitted SCF objects are not supported. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.cc.GCCSD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.cc.GCCSD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$GCCSD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.gccsd.GCCSD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.gccsd.GCCSD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMIP}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$energy}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work; of \code{$amplitudes_from_rccsd}, \code{$spatial2spin}, \code{$spin2spatial} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_gccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEA_Ta(...)}}{Class for EOM EACCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_gccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes spin-orbital excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_gccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$EOMIP_Ta(...)}}{Class for EOM IPCCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$amplitudes_from_ccsd(t1, t2)}}{Convert spatial orbital T1,T2 to spin-orbital T1,T2}
#'   \item{\code{$amplitudes_from_rccsd(t1, t2, orbspin = NULL)}}{Convert spatial orbital T1,T2 to spin-orbital T1,T2}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs the spin-orbital \code{t1} and antisymmetric \code{t2} into one numeric vector of length \code{$vector_size()} (unique i > j, a > b elements of T2); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)}}{Ground-state unrestricted (U)CCSD}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the GCCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs spin-orbital EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-orbital EOM-EE-CCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1, t2, eris)}}{Returns the GCCSD correlation energy (a number) for the amplitudes \code{t1}, \code{t2} and the MO integrals \code{eris} from \code{$ao2mo()}.}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_gccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_gccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_gccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the spin-orbital MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs spin-orbital EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the GCCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} (same shapes as \code{t1}, \code{t2}).}
#'   \item{\code{$spatial2spin(tx, orbspin = NULL)}}{Convert T1/T2 of spatial orbital representation to T1/T2 of spin-orbital representation}
#'   \item{\code{$spin2spatial(tx, orbspin = NULL)}}{Convert T1/T2 in spin-orbital basis to T1/T2 in spatial orbital basis}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one spin-orbital CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed spin-orbital amplitude vector, nocc*nvir + (nocc(nocc - 1)/2)(nvir(nvir - 1)/2).}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)} with the full antisymmetric spin-orbital \code{t2}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-06}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$GCCSD} for direct access to the Python object.
#' @noMd
#' @export
cc_GCCSD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "GCCSD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' restricted QCISD (\code{pyscf.cc.QCISD})
#'
#' restricted QCISD R interface to the Python object \code{pyscf.cc.QCISD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.QCISD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$QCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.qcisd.QCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.qcisd.QCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$kernel}, \code{$nuc_grad_method}, \code{$qcisd_t}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(...)}}{Not available for QCISD objects: raises a NotImplementedError (use \code{$kernel()} to run QCISD).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{QCISD correlation energy}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$qcisd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the QCISD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one QCISD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.QCISD} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' restricted QCISD
#'
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$QCISD} for direct access to the Python object.
#' @noMd
#' @export
cc_QCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "QCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' restricted CCSD (\code{pyscf.cc.RCCSD})
#'
#' restricted CCSD R interface to the Python object \code{pyscf.cc.RCCSD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.RCCSD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$RCCSD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.ccsd.CCSD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.ccsd.CCSD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMEESinglet}, \code{$EOMEESpinFlip}, \code{$EOMEETriplet}, \code{$EOMIP}, \code{$Gradients}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_d1_diagnostic}, \code{$get_d2_diagnostic}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work; of \code{$get_t1_diagnostic} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEA_Ta(...)}}{Class for EOM EACCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes the lowest excitation energies over singlet, triplet and spin-flip states.}
#'   \item{\code{$EOMEESinglet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESinglet}) for this coupled-cluster object; its \code{$kernel()} computes singlet excitation energies.}
#'   \item{\code{$EOMEESpinFlip(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEESpinFlip}) for this coupled-cluster object; its \code{$kernel()} computes spin-flip excitation energies.}
#'   \item{\code{$EOMEETriplet(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMEETriplet}) for this coupled-cluster object; its \code{$kernel()} computes triplet excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_rccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$EOMIP_Ta(...)}}{Class for EOM IPCCSD(T)*(a) method by Matthews and Stanton}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the CCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD over singlet, triplet and spin-flip states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{CCSD correlation energy}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for singlet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-CCSD for triplet excited states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_rccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-flip EOM-EE-CCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$get_d1_diagnostic(t1 = NULL)}}{Returns the D1 diagnostic (Janssen and Nielsen, 1998) of the T1 amplitudes (default: \code{t1}): the largest singular value of the T1 matrix, as a number.}
#'   \item{\code{$get_d2_diagnostic(t2 = NULL)}}{Returns the D2 diagnostic (Nielsen and Janssen, 1999) of the T2 amplitudes (default: \code{t2}) as a number: the square root of the largest eigenvalue of the occupied or virtual T2 contraction (defined for closed shells).}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$get_t1_diagnostic(t1 = NULL)}}{Returns the t1 amplitude norm, normalized by number of correlated electrons}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the CCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} (same shapes as \code{t1}, \code{t2}).}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.RCCSD} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' restricted CCSD
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory
#'     conv_tol : float
#'         converge threshold.  Default is 1e-7.
#'     conv_tol_normt : float
#'         converge threshold for norm(t1,t2).  Default is 1e-5.
#'     max_cycle : int
#'         max number of iterations.  Default is 50.
#'     diis_space : int
#'         DIIS space size.  Default is 6.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 0.
#'     iterative_damping : float
#'         The self consistent damping parameter.
#'     direct : bool
#'         AO-direct CCSD. Default is FALSE.
#'     async_io : bool
#'         Allow for asynchronous function execution. Default is TRUE.
#'     incore_complete : bool
#'         Avoid all I/O (also for DIIS). Default is FALSE.
#'     level_shift : float
#'         A shift on virtual orbital energies to stabilize the CCSD iteration
#'     frozen : int or list
#'         If integer is given, the inner-most orbitals are frozen from CC
#'         amplitudes.  Given the orbital indices (0-based) in a list, both
#'         occupied and virtual orbitals can be frozen in CC calculation.
#'
#'         > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'         > mf <- scf_RHF(mol)$run()
#'         > # freeze 2 core orbitals
#'         > mycc <- cc_CCSD(mf)$set(frozen = 2L)$run()
#'         > # auto-generate the number of core orbitals to be frozen (1 in this case)
#'         > mycc <- cc_CCSD(mf)$set_frozen()$run()
#'         > # freeze 2 core orbitals and 3 high lying unoccupied orbitals
#'         > mycc$set(frozen = c(0L, 1L, 16L, 17L, 18L))$run()
#'
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the CCSD iteration converged
#'     e_corr : float
#'         CCSD correlation correction
#'     e_tot : float
#'         Total CCSD energy (HF + correlation)
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'     l1, l2 :
#'         Lambda amplitudes l1[i,a], l2[i,j,a,b]  (i,j in occ, a,b in virt)
#'     cycles : int
#'         The number of iteration cycles performed
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$RCCSD} for direct access to the Python object.
#' @noMd
#' @export
cc_RCCSD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "RCCSD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations (\code{pyscf.cc.RCCSDT})
#'
#' RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations. T1-dressed formalism is used, where the T1 amplitudes are absorbed into the Fock matrix and ERIs. R interface to the Python object \code{pyscf.cc.RCCSDT}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.RCCSDT} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{compact_tamps} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$RCCSDT(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param compact_tamps Logical. \code{TRUE} stores the triples amplitudes T3 only for the unique occupied index combinations i <= j <= k, which saves memory; \code{FALSE} stores the full T3 array. Both give the same energy. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.rccsdt.RCCSDT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.rccsdt.RCCSDT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$ccsdt}, \code{$ccsdt_q}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_einsum_backend}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(tamps)}}{Convert T-amplitudes to a vector form, storing only symmetry-unique elements (triangular components)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$build_unique_tamps_map()}}{Build the mapping for the symmetry-unique part of the T-amplitudes}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ccsdt(tamps = NULL, eris = NULL)}}{Runs the coupled-cluster iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1, T2, T3 amplitudes, plus T4 for \code{\link{cc_RCCSDTQ}}) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ccsdt_q(tamps = NULL, eris = NULL)}}{Computes the CCSDT[Q] and CCSDT(Q) perturbative quadruples corrections from \code{tamps} (default: the stored amplitudes) and returns them as \code{list(e_q_bracket, e_q_paren)}; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (\code{tamps}) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns the object; if \code{chkfile} is empty, nothing is written.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(tamps, eris = NULL)}}{CC correlation energy for an RHF reference}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Initialize CC T-amplitudes for an RHF reference}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(tamps = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$memory_estimate_log()}}{Estimate the memory cost}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CC calculation}
#'   \item{\code{$run_diis(tamps, istep, normt, de, adiis)}}{Returns the amplitude list \code{tamps} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_einsum_backend(backend)}}{Sets \code{einsum_backend} (\code{"numpy"}, \code{"pyscf"} or \code{"pytblis"}, which falls back to numpy without the optional pytblis library) for later calculations and returns \code{NULL}; unknown names fail only when a calculation runs.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$setup_tri2block()}}{Build the map used to unpack and accumulate between the triangular-stored T3 and the block of full T3 tensor}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$tamps_full2tri(tamps_full)}}{Convert full T amplitudes to their triangular-stored form}
#'   \item{\code{$tamps_tri2full(tamps_tri)}}{Convert triangular-stored T amplitudes to their full tensor form}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$update_amps_(tamps, eris)}}{Update RCCSDT amplitudes in place, with T3 amplitudes stored in triangular form}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the amplitude vector over all excitation levels n = 1, ..., \code{cc_order} (3 for CCSDT, 4 for CCSDTQ), the sum of choose(nocc + n - 1, n) * nvir^n (occupied indices stored as unique combinations).}
#'   \item{\code{$vector_to_amplitudes(vector)}}{Reconstruct T-amplitudes from a vector, expanding the stored unique elements into the full tensor}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blksize}}{(Installed default: \code{8}.)}
#'   \item{\code{blksize_oooo}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oovv}}{(Installed default: \code{4}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cc_order}}{(Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{do_diis_max_t}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{einsum_backend}}{(Installed default: \code{"numpy"}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unique_tamps_map}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.RCCSDT} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' RHF-CCSDT with T3 amplitudes stored only for the i <= j <= k index combinations.
#' T1-dressed formalism is used, where the T1 amplitudes are absorbed into the Fock matrix and ERIs.
#'
#' Ref:
#' J. Chem. Phys. 142, 064108 (2015); DOI:10.1063/1.4907278
#' Chem. Phys. Lett. 228, 233 (1994); DOI:10.1016/0009-2614(94)00898-1
#'
#' Attributes such as conv_tol, max_cycle, diis_space, diis_start_cycle,
#' iterative_damping, incore_complete, level_shift, and frozen can be configured in
#' the same way as in CCSD. Additional attributes are:
#'
#'     do_diis_max_t : bool
#'         Whether to use DIIS for the highest-order amplitudes to accelerate convergence.
#'         Note that enabling DIIS will increase memory consumption.
#'     blksize, blksize_oovv, blksize_oooo :
#'         Batch sizes used to reduce the memory footprint during tensor contractions.
#'     einsum_backend : string
#'         Selects a more efficient einsum backend, such as pytblis or PySCF
#'         built-in einsum. By default, numpy$einsum is used.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the CCSDT iteration converged
#'     e_corr : float
#'         CCSDT correlation correction
#'     e_tot : float
#'         Total CCSDT energy (HF + correlation)
#'     cycles : int
#'         Number of iteration cycles performed.
#'     t1, t2 :
#'         T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)
#'     t3 :
#'         An array of shape (compressed_occ, nvir, nvir, nvir) for T3 amplitudes.
#'         The occupied-orbital dimension is stored in a compressed form for the
#'         i <= j <= k index combinations. The compressed tensor can be expanded to
#'         the full tensor by x$tamps_tri2full(t3)
#'     tamps :
#'         A tuple (t1, t2, t3) containing the RCCSDT cluster amplitudes.
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$RCCSDT} for direct access to the Python object.
#' @noMd
#' @export
cc_RCCSDT <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                      compact_tamps = TRUE, ...) {
  obj <- .pyscf_call("pyscf.cc", "RCCSDT", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations (\code{pyscf.cc.RCCSDTQ})
#'
#' RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations. T1-dressed formalism is used, where the T1 amplitudes are absorbed into the Fock matrix and ERIs. R interface to the Python object \code{pyscf.cc.RCCSDTQ}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.RCCSDTQ} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{compact_tamps} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$RCCSDTQ(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param compact_tamps Logical. \code{TRUE} stores the quadruples amplitudes T4 only for the unique occupied index combinations i <= j <= k <= l, which saves memory; \code{FALSE} stores the full T4 array. Both give the same energy. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.rccsdtq.RCCSDTQ} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.rccsdtq.RCCSDTQ} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$ccsdt}, \code{$ccsdt_q}, \code{$ccsdtq}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_einsum_backend}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(tamps)}}{Convert T-amplitudes to a vector form, storing only symmetry-unique elements (triangular components)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$build_unique_tamps_map()}}{Build the mapping for the symmetry-unique part of the T-amplitudes}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ccsdt(tamps = NULL, eris = NULL)}}{Runs the coupled-cluster iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1, T2, T3 amplitudes, plus T4 for \code{\link{cc_RCCSDTQ}}) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ccsdt_q(tamps = NULL, eris = NULL)}}{Computes the CCSDT[Q] and CCSDT(Q) perturbative quadruples corrections from \code{tamps} (default: the stored amplitudes) and returns them as \code{list(e_q_bracket, e_q_paren)}; the object is not changed.}
#'   \item{\code{$ccsdtq(tamps = NULL, eris = NULL)}}{Runs the CCSDTQ iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1 to T4 amplitudes) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (\code{tamps}) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns the object; if \code{chkfile} is empty, nothing is written.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(tamps, eris = NULL)}}{CC correlation energy for an RHF reference}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Initialize CC T-amplitudes for an RHF reference}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(tamps = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$memory_estimate_log()}}{Estimate the memory cost}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CC calculation}
#'   \item{\code{$run_diis(tamps, istep, normt, de, adiis)}}{Returns the amplitude list \code{tamps} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_einsum_backend(backend)}}{Sets \code{einsum_backend} (\code{"numpy"}, \code{"pyscf"} or \code{"pytblis"}, which falls back to numpy without the optional pytblis library) for later calculations and returns \code{NULL}; unknown names fail only when a calculation runs.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$setup_tri2block()}}{Build the map used to unpack and accumulate between the triangular-stored T3 and the block of full T3 tensor}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$tamps_full2tri(tamps_full)}}{Convert full T amplitudes to their triangular-stored form}
#'   \item{\code{$tamps_tri2full(tamps_tri)}}{Convert triangular-stored T amplitudes to their full tensor form}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$update_amps_(tamps, eris)}}{Update RCCSDTQ amplitudes in place, with T4 amplitudes stored in triangular form}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the amplitude vector over all excitation levels n = 1, ..., \code{cc_order} (3 for CCSDT, 4 for CCSDTQ), the sum of choose(nocc + n - 1, n) * nvir^n (occupied indices stored as unique combinations).}
#'   \item{\code{$vector_to_amplitudes(vector)}}{Reconstruct T-amplitudes from a vector, expanding the stored unique elements into the full tensor}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blksize}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oooo}}{(Installed default: \code{4}.)}
#'   \item{\code{blksize_oovv}}{(Installed default: \code{4}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cc_order}}{(Installed default: \code{4}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{do_diis_max_t}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{einsum_backend}}{(Installed default: \code{"numpy"}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unique_tamps_map}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.RCCSDTQ} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' RHF-CCSDTQ with T4 amplitudes stored only for the i <= j <= k <= l index combinations.
#' T1-dressed formalism is used, where the T1 amplitudes are absorbed into the Fock matrix and ERIs.
#'
#' Ref:
#' J. Chem. Phys. 142, 064108 (2015); DOI:10.1063/1.4907278
#' Chem. Phys. Lett. 228, 233 (1994); DOI:10.1016/0009-2614(94)00898-1
#'
#' Attributes such as conv_tol, max_cycle, diis_space, diis_start_cycle,
#' iterative_damping, incore_complete, level_shift, and frozen can be configured in
#' the same way as in CCSD. Additional attributes are:
#'
#'     do_diis_max_t : bool
#'         Whether to use DIIS to accelerate convergence. Note that enabling DIIS
#'         will increase memory consumption.
#'     blksize, blksize_oovv, blksize_oooo :
#'         Batch sizes used to reduce the memory footprint during tensor contractions.
#'     einsum_backend : string
#'         Selects a more efficient einsum backend, such as pytblis or PySCF
#'         built-in einsum. By default, numpy$einsum is used.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the CCSDT iteration converged
#'     e_corr : float
#'         CCSDT correlation correction
#'     e_tot : float
#'         Total CCSDT energy (HF + correlation)
#'     cycles : int
#'         Number of iteration cycles performed.
#'     t1, t2, t3 :
#'         T amplitudes t1[i,a], t2[i,j,a,b], t3[i,j,k,a,b,c]
#'     t4 :
#'         An array of shape (compressed_occ, nvir, nvir, nvir, nvir) for T4 amplitudes.
#'         The occupied-orbital dimension is stored in a compressed form for the
#'         i <= j <= k <= l index combinations. The compressed tensor can be expanded to
#'         the full tensor by x$tamps_tri2full(t4)
#'     tamps :
#'         A tuple (t1, t2, t3, t4) containing the RCCSDTQ cluster amplitudes.
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$RCCSDTQ} for direct access to the Python object.
#' @noMd
#' @export
cc_RCCSDTQ <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                       compact_tamps = TRUE, ...) {
  obj <- .pyscf_call("pyscf.cc", "RCCSDTQ", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' restricted QCISD (\code{pyscf.cc.RQCISD})
#'
#' restricted QCISD R interface to the Python object \code{pyscf.cc.RQCISD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.RQCISD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$RQCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.qcisd.QCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.qcisd.QCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$kernel}, \code{$nuc_grad_method}, \code{$qcisd_t}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{t1} and \code{t2} into one numeric vector of length \code{$vector_size()} (T2 stored by its unique symmetric pair elements); \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(...)}}{Not available for QCISD objects: raises a NotImplementedError (use \code{$kernel()} to run QCISD).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{QCISD correlation energy}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the MP2 first-order amplitudes and returns \code{list(emp2, t1, t2)}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$qcisd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the QCISD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one QCISD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed amplitude vector, nocc*nvir + nov*(nov + 1)/2 with nov = nocc*nvir.}
#'   \item{\code{$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(t1, t2)}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.RQCISD} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' restricted QCISD
#'
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$RQCISD} for direct access to the Python object.
#' @noMd
#' @export
cc_RQCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "RQCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Unrestricted CCSD (\code{pyscf.cc.UCCSD})
#'
#' Creates an unrestricted CCSD object; a non-UHF SCF object is first converted to UHF (e.g. from \code{\link{scf_UHF}}). A density-fitted SCF object gives the density-fitted UCCSD. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.cc.UCCSD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.cc.UCCSD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$UCCSD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients used instead of \code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Orbital occupation numbers (alpha and beta vectors) used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.uccsd.UCCSD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.uccsd.UCCSD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$EOMEA}, \code{$EOMEE}, \code{$EOMEESpinFlip}, \code{$EOMEESpinKeep}, \code{$EOMIP}, \code{$Gradients}, \code{$amplitudes_from_rccsd}, \code{$amplitudes_to_vector}, \code{$ao2mo}, \code{$ccsd_t}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$init_amps}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_frozen}, \code{$solve_lambda}, \code{$spin_square}, \code{$uccsd_t}, \code{$update_amps}, \code{$vector_size}, \code{$vector_to_amplitudes} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$EOMEA(...)}}{Returns a new EOM-EA-CCSD object (Python class \code{pyscf.cc.eom_uccsd.EOMEA}) for this coupled-cluster object; its \code{$kernel()} computes electron-attachment energies.}
#'   \item{\code{$EOMEE(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_uccsd.EOMEE}) for this coupled-cluster object; its \code{$kernel()} computes the lowest excitation energies over spin-conserving and spin-flip states.}
#'   \item{\code{$EOMEESpinFlip(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_uccsd.EOMEESpinFlip}) for this coupled-cluster object; its \code{$kernel()} computes spin-flip excitation energies.}
#'   \item{\code{$EOMEESpinKeep(...)}}{Returns a new EOM-EE-CCSD object (Python class \code{pyscf.cc.eom_uccsd.EOMEESpinKeep}) for this coupled-cluster object; its \code{$kernel()} computes spin-conserving excitation energies.}
#'   \item{\code{$EOMIP(...)}}{Returns a new EOM-IP-CCSD object (Python class \code{pyscf.cc.eom_uccsd.EOMIP}) for this coupled-cluster object; its \code{$kernel()} computes ionization energies.}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$amplitudes_from_rccsd(t1, t2)}}{Converts restricted (RCCSD) amplitudes \code{t1}, \code{t2} to the unrestricted form and returns \code{list(list(t1, t1), list(t2aa, t2, t2aa))}, where t2aa is t2 minus t2 with its two virtual indices swapped.}
#'   \item{\code{$amplitudes_to_vector(t1, t2, out = NULL)}}{Packs \code{list(t1a, t1b)} and \code{list(t2aa, t2ab, t2bb)} into one numeric vector of length \code{$vector_size()}; \code{$vector_to_amplitudes()} reverses it.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)}}{Ground-state unrestricted (U)CCSD}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the UCCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs unrestricted EOM-EA-CCSD and returns a list of the \code{nroots} lowest electron-attachment energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs EOM-EE-UCCSD over spin-conserving and spin-flip states and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$energy(t1 = NULL, t2 = NULL, eris = NULL)}}{UCCSD correlation energy}
#'   \item{\code{$eomea_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_uccsd.EOMEA} for this coupled-cluster object, the same as \code{$EOMEA()}.}
#'   \item{\code{$eomee_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-conserving EOM-EE-UCCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_uccsd.EOMEE} for this coupled-cluster object, the same as \code{$EOMEE()}.}
#'   \item{\code{$eomip_method()}}{Returns a new EOM-CCSD object of Python class \code{pyscf.cc.eom_uccsd.EOMIP} for this coupled-cluster object, the same as \code{$EOMIP()}.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Runs spin-flip EOM-EE-UCCSD and returns a list of the \code{nroots} lowest excitation energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$get_nocc()}}{Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$init_amps(eris = NULL)}}{Computes the UMP2 first-order amplitudes and returns \code{list(emp2, list(t1a, t1b), list(t2aa, t2ab, t2bb))}; the MP2 correlation energy is also stored in \code{emp2}.}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Runs unrestricted EOM-IP-CCSD and returns a list of the \code{nroots} lowest ionization energies and their eigenvectors (a single number and vector when \code{nroots} = 1).}
#'   \item{\code{$kernel(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in spin-orbital basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CCSD calculation}
#'   \item{\code{$run_diis(t1, t2, istep, normt, de, adiis)}}{Returns \code{list(t1, t2)} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Solves the UCCSD Lambda equations, stores \code{l1}, \code{l2} and \code{converged_lambda} in the object and returns \code{list(l1, l2)} with the same spin-block structure as \code{t1}, \code{t2}.}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Returns \code{list(S^2, 2S+1)} from the unrelaxed UCCSD one- and two-particle density matrices, solving the Lambda equations first if \code{l1} is not set.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$uccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Computes the UCCSD(T) perturbative triples correction from \code{t1}, \code{t2} (default: the stored amplitudes) and returns it as a number; the object is not changed.}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one UCCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(list(t1a, t1b), list(t2aa, t2ab, t2bb))}; the object is not changed.}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the packed UCCSD amplitude vector: the alpha and beta singles, the unique i > j, a > b same-spin doubles and all alpha-beta doubles.}
#'   \item{\code{$vector_to_amplitudes(vector, nmo = NULL, nocc = NULL)}}{Unpacks a vector made by \code{$amplitudes_to_vector()} into \code{list(list(t1a, t1b), list(t2aa, t2ab, t2bb))}.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{float. converge threshold for norm(t1,t2).  Default is 1e-5. (Installed default: \code{1e-06}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  Default is 6. (Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{iterative_damping}}{float. The self consistent damping parameter. (Installed default: \code{1.0}.)}
#'   \item{\code{direct}}{bool. AO-direct CCSD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{level_shift}}{float. A shift on virtual orbital energies to stabilize the CCSD iteration. (Installed default: \code{0}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{t2}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$UCCSD} for direct access to the Python object.
#' @noMd
#' @export
cc_UCCSD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.cc", "UCCSD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' UHF-CCSDT with symmetry-unique T3 storage: - t3_aaa, t3_bbb:  i < j < k, a < b < c -... (\code{pyscf.cc.UCCSDT})
#'
#' UHF-CCSDT with symmetry-unique T3 storage: - t3_aaa, t3_bbb:  i < j < k, a < b < c - t3_aab, t3_bba:  i < j, a < b R interface to the Python object \code{pyscf.cc.UCCSDT}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.cc.UCCSDT} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ}, \code{compact_tamps} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("cc")$UCCSDT(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CC amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CC calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Alpha and beta orbital coefficients used instead of those of \code{mf} (converted to UHF if needed): a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}} (a list of two matrices fails); per spin, the first columns (as many as positive entries of \code{mo_occ}) are occupied. The integrals and Fock matrices are transformed into these orbitals, so rotations among occupied (or among virtual) orbitals of one spin leave the correlation energy unchanged. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Alpha and beta occupation numbers (1 or 0) used instead of \code{mf$mo_occ}: a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}} or a list of two 1-d arrays. The numbers of positive entries are the numbers of occupied alpha and beta orbitals (the first columns of \code{mo_coeff}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param compact_tamps Logical. \code{TRUE} stores the T3 amplitudes only for the symmetry-unique index combinations (same-spin blocks i < j < k, a < b < c; mixed-spin blocks i < j, a < b), which saves memory; \code{FALSE} stores the full T3 arrays of the four spin blocks. Both give the same energy. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.cc.uccsdt.UCCSDT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.cc.uccsdt.UCCSDT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$ccsd}, \code{$ccsd_t}, \code{$ccsdt}, \code{$ccsdt_q}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$eaccsd}, \code{$eeccsd}, \code{$eomea_method}, \code{$eomee_ccsd_singlet}, \code{$eomee_ccsd_triplet}, \code{$eomee_method}, \code{$eomip_method}, \code{$eomsf_ccsd}, \code{$get_e_hf}, \code{$get_init_guess}, \code{$get_nmo}, \code{$get_nocc}, \code{$ipccsd}, \code{$nuc_grad_method}, \code{$run_diis}, \code{$set_einsum_backend}, \code{$set_frozen}, \code{$setup_tri2block}, \code{$solve_lambda}, \code{$update_amps}, \code{$vector_size} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_vector(tamps)}}{Convert T-amplitudes to a vector form, storing only symmetry-unique elements (triangular components)}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CCSD PES}
#'   \item{\code{$build_unique_tamps_map()}}{Build the mapping for the symmetry-unique part of the T-amplitudes}
#'   \item{\code{$ccsd(t1 = NULL, t2 = NULL, eris = NULL)}}{Runs the CCSD iterations (from \code{t1}, \code{t2} or the MP2 guess), stores \code{e_corr}, \code{t1}, \code{t2}, \code{converged} and returns \code{list(e_corr, t1, t2)}. Fails on CCSDT and CCSDTQ objects (use \code{$ccsdt()}, \code{$ccsdtq()}).}
#'   \item{\code{$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. QCISD objects provide \code{$qcisd_t()} and \code{\link{cc_RCCSDT}} objects \code{$ccsdt_q()} instead.}
#'   \item{\code{$ccsdt(tamps = NULL, eris = NULL)}}{Runs the UCCSDT iterations (from \code{tamps} if given, else the MP2 guess), stores \code{e_corr}, \code{tamps} (list of T1, T2 and T3 spin blocks) and \code{converged} in the object and returns \code{list(e_corr, tamps)}.}
#'   \item{\code{$ccsdt_q(tamps, eris = NULL)}}{Not implemented for UCCSDT: raises a NotImplementedError.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (\code{tamps}) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns the object; if \code{chkfile} is empty, nothing is written.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$energy(tamps, eris = NULL)}}{CC correlation energy for an RHF reference}
#'   \item{\code{$eomea_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()}.}
#'   \item{\code{$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError. For \code{\link{cc_UCCSD}} use \code{$eomee_ccsd()} or \code{$eomsf_ccsd()}.}
#'   \item{\code{$eomee_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomip_method()}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL)}}{Returns the initial amplitudes of \code{$init_amps()} without the MP2 energy: \code{list(t1, t2)} for CCSD-type objects, a one-element list holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ objects.}
#'   \item{\code{$get_nmo()}}{Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$get_nocc()}}{Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$init_amps(eris = NULL)}}{Initialize CC T-amplitudes for a UHF reference}
#'   \item{\code{$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$kernel(tamps = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)}}{Un-relaxed 1-particle density matrix in MO space}
#'   \item{\code{$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)}}{2-particle density matrix in MO space}
#'   \item{\code{$memory_estimate_log()}}{Estimate the memory cost}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$restore_from_diis_(diis_file, inplace = TRUE)}}{Reuse an existed DIIS object in the CC calculation (UHF case)}
#'   \item{\code{$run_diis(tamps, istep, normt, de, adiis)}}{Returns the amplitude list \code{tamps} after a DIIS extrapolation with \code{adiis} when \code{istep} >= \code{diis_start_cycle} and abs(\code{de}) < \code{diis_start_energy_diff}; otherwise, or when \code{adiis} is \code{NULL}, unchanged.}
#'   \item{\code{$set_einsum_backend(backend)}}{Sets \code{einsum_backend} (\code{"numpy"}, \code{"pyscf"} or \code{"pytblis"}, which falls back to numpy without the optional pytblis library) for later calculations and returns \code{NULL}; unknown names fail only when a calculation runs.}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$setup_tri2block()}}{Returns a list of 16 index maps and logical masks (6-fold and 2-fold symmetry, for alpha and beta occupied and virtual indices) used to unpack the compact triangular T3 amplitudes; the object is not changed.}
#'   \item{\code{$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)}}{Not implemented for this class: raises a NotImplementedError.}
#'   \item{\code{$tamps_full2tri(tamps_full)}}{Convert full T amplitudes to their triangular-stored form (UHF case)}
#'   \item{\code{$tamps_rhf2uhf(tamps_rhf)}}{Convert T amplitudes from an RCCSDT calculation to a UCCSDT representation}
#'   \item{\code{$tamps_tri2full(tamps_tri)}}{Convert triangular-stored T amplitudes to their full tensor form (UHF case)}
#'   \item{\code{$tamps_uhf2rhf(tamps_uhf)}}{Convert T amplitudes from a UCCSDT calculation to an RCCSDT representation}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$update_amps(t1, t2, eris)}}{Performs one CCSD amplitude-update (Jacobi) step with the MO integrals \code{eris} (from \code{$ao2mo()}) and returns the new amplitudes \code{list(t1, t2)}; the object is not changed. On CCSDT and CCSDTQ objects this inherited CCSD routine fails with their integrals.}
#'   \item{\code{$update_amps_(tamps, eris)}}{Update UCCSDT amplitudes in place, with T3 amplitudes stored in triangular form}
#'   \item{\code{$vector_size(nmo = NULL, nocc = NULL)}}{Returns the length of the amplitude vector over all spin blocks of excitation levels 1 to \code{cc_order} (3 for UCCSDT), counting unique (antisymmetric) index combinations.}
#'   \item{\code{$vector_to_amplitudes(vector)}}{Reconstruct T-amplitudes from a vector, expanding the stored unique elements into the full tensor}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{blksize_o_aaa}}{(Installed default: \code{8}.)}
#'   \item{\code{blksize_o_aab}}{(Installed default: \code{8}.)}
#'   \item{\code{blksize_v_aaa}}{(Installed default: \code{64}.)}
#'   \item{\code{blksize_v_aab}}{(Installed default: \code{64}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cc2}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cc_order}}{(Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the amplitudes (group \code{"ccsd"}; \code{"rccsdt"}, \code{"rccsdtq"} or \code{"uccsdt"} for the higher-order methods). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_normt}}{(Installed default: \code{1e-06}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{converged_lambda}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{6}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_energy_diff}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{direct}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{do_diis_max_t}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{einsum_backend}}{(Installed default: \code{"numpy"}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore_complete}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{iterative_damping}}{(Installed default: \code{1.0}.)}
#'   \item{\code{l1}}{(Installed default: \code{NULL}.)}
#'   \item{\code{l2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unique_tamps_map}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.cc.UCCSDT} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' UHF-CCSDT with symmetry-unique T3 storage:
#'     - t3_aaa, t3_bbb:  i < j < k, a < b < c
#'     - t3_aab, t3_bba:  i < j, a < b
#'
#' T2 amplitudes are stored as t2aa, t2ab, and t2bb, where t2ab has the shape (nocca, nvira, noccb, nvirb).
#' This differs from the convention in cc$uccsd, where t2ab is stored as (nocca, noccb, nvira, nvirb).
#'
#' Equations derived from the GCCSDT equations in Shavitt and Bartlett, Many-Body Methods in Chemistry and Physics:
#' MBPT and Coupled-Cluster Theory, Cambridge University Press (2009). DOI: 10.1017/CBO9780511596834.
#' }
#' @seealso \code{\link{pyscf.cc}} for an overview of all \code{cc} wrappers; \code{pyscf_import("cc")$UCCSDT} for direct access to the Python object.
#' @noMd
#' @export
cc_UCCSDT <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL,
                      compact_tamps = TRUE, ...) {
  obj <- .pyscf_call("pyscf.cc", "UCCSDT", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
