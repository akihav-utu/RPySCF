# Configuration interaction (CISD)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module ci: Configuration interaction (CISD)
#'
#' The Python module \code{pyscf.ci} itself is loaded with \code{pyscf_import("ci")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.ci} has an R wrapper named \code{ci_<Python name>} (6 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{ci_CISD}}, \code{\link{ci_GCISD}} and \code{\link{ci_QCISD}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{ci_CISD}}}{restricted CISD.}
#'   \item{\code{\link{ci_GCISD}}}{Generalized (spin-orbital) CISD.}
#'   \item{\code{\link{ci_QCISD}}}{restricted QCISD.}
#'   \item{\code{\link{ci_RCISD}}}{Restricted CISD.}
#'   \item{\code{\link{ci_RQCISD}}}{restricted QCISD.}
#'   \item{\code{\link{ci_UCISD}}}{Unrestricted CISD.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("ci.cisd")}: \code{cisd}, \code{gcisd}, \code{ucisd}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.ci
#' @noMd
NULL

#' restricted CISD (\code{pyscf.ci.CISD})
#'
#' restricted CISD R interface to the Python object \code{pyscf.ci.CISD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ci.CISD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$CISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}; the first columns, as many as there are positive entries in \code{mo_occ}, are the occupied orbitals. The integrals and the Fock matrix (rebuilt from the density of \code{mo_coeff} and \code{mo_occ}) are transformed into these orbitals, so they need not be canonical: rotations among the occupied (or among the virtual) orbitals leave the correlation energy unchanged. For a UHF \code{mf}: a list of two matrices (alpha, beta) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 occupied, 0 virtual) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it also gives the density from which the Fock matrix is built. For a UHF \code{mf}: a 2-row matrix (alpha, beta; entries 1 or 0) like \code{mf$mo_occ} of \code{\link{scf_UHF}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.ci.cisd.RCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.ci.cisd.RCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$amplitudes_to_cisdvec}, \code{$ao2mo}, \code{$cisd}, \code{$cisdvec_to_amplitudes}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$nuc_grad_method} reconstructed from the PySCF source code and tested to work; of \code{$from_fcivec}, \code{$to_fcivec} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_cisdvec(c0, c1, c2)}}{Packs the reference coefficient \code{c0}, singles \code{c1} (occupied x virtual matrix) and doubles \code{c2} (occ x occ x vir x vir array) into one CISD vector; the inverse of \code{$cisdvec_to_amplitudes()}.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CISD PES}
#'   \item{\code{$cisd(ci0 = NULL, eris = NULL)}}{Solves the CISD equations (like \code{$kernel()}), stores \code{$e_hf}, \code{$converged}, \code{$e_corr} and \code{$ci}, and returns a list of the correlation energy and the CI vector.}
#'   \item{\code{$cisdvec_to_amplitudes(civec, nmo = NULL, nocc = NULL, copy = TRUE)}}{Unpacks a CISD vector into a list of the reference coefficient (number), singles (occupied x virtual matrix) and doubles (occ x occ x vir x vir array), using \code{$nmo} and \code{$nocc} by default.}
#'   \item{\code{$contract(civec, eris)}}{Application of CISD hamiltonian onto civec}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(ci = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$from_fcivec(fcivec, norb = NULL, nelec = NULL)}}{Extract CISD coefficients from FCI coefficients}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL, nroots = 1L, diag = NULL)}}{MP2 energy and MP2 initial guess(es) for CISD coefficients}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$kernel(ci0 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_diagonal(eris)}}{Return diagonal of CISD hamiltonian in Slater determinant basis}
#'   \item{\code{$make_rdm1(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Spin-traced one-particle density matrix in MO basis (the occupied-virtual blocks from the orbital response contribution are not included)}
#'   \item{\code{$make_rdm2(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Spin-traced two-particle density matrix in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$to_fcivec(cisdvec, norb = NULL, nelec = NULL, frozen = NULL)}}{Convert CISD coefficients to FCI coefficients}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$trans_rdm1(cibra, ciket, nmo = NULL, nocc = NULL)}}{Spin-traced one-particle transition density matrix in MO basis}
#'   \item{\code{$vector_size()}}{The size of the vector which was returned from \code{amplitudes_to_cisdvec}}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_space}}{int. Davidson diagonalization space size.  Default is 12. (Installed default: \code{12}.)}
#'   \item{\code{direct}}{bool. AO-direct CISD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0.001}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{nroots}}{(Installed default: \code{1}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ci.CISD} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' restricted CISD
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to
#'         Mole$max_memory
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9.
#'     max_cycle : int
#'         max number of iterations.  Default is 50.
#'     max_space : int
#'         Davidson diagonalization space size.  Default is 12.
#'     direct : bool
#'         AO-direct CISD. Default is FALSE.
#'     async_io : bool
#'         Allow for asynchronous function execution. Default is TRUE.
#'     frozen : int or list
#'         If integer is given, the inner-most orbitals are frozen from CI
#'         amplitudes.  Given the orbital indices (0-based) in a list, both
#'         occupied and virtual orbitals can be frozen in CI calculation.
#'
#'         > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
#'         > mf <- scf_RHF(mol)$run()
#'         > # freeze 2 core orbitals
#'         > myci <- ci_CISD(mf)$set(frozen = 2L)$run()
#'         > # freeze 2 core orbitals and 3 high lying unoccupied orbitals
#'         > myci$set(frozen = c(0L, 1L, 16L, 17L, 18L))$run()
#'
#' Saved results
#'
#'     converged : bool
#'         CISD converged or not
#'     e_corr : float
#'         CISD correlation correction
#'     e_tot : float
#'         Total CCSD energy (HF + correlation)
#'     ci :
#'         CI wavefunction coefficients
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$CISD} for direct access to the Python object.
#' @noMd
#' @export
ci_CISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "CISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Generalized (spin-orbital) CISD (\code{pyscf.ci.GCISD})
#'
#' Creates a generalized (spin-orbital) CISD object; a non-GHF SCF object is first converted to GHF. Density-fitted SCF objects are not supported. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.ci.GCISD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.ci.GCISD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$GCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.ci.gcisd.GCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.ci.gcisd.GCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$amplitudes_to_cisdvec}, \code{$ao2mo}, \code{$cisd}, \code{$cisdvec_to_amplitudes}, \code{$contract}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$from_fcivec}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$make_diagonal}, \code{$nuc_grad_method}, \code{$to_fcivec} reconstructed from the PySCF source code and tested to work; of \code{$spatial2spin}, \code{$spin2spatial} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Returns an RCISD gradient object (\code{pyscf.grad.cisd.Gradients}), but for GCISD its \code{$kernel()} fails in PySCF 2.15.0 (array shape mismatch), so GCISD nuclear gradients are not available.}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_cisdvec(c0, c1, c2)}}{Packs the reference coefficient \code{c0}, spin-orbital singles \code{c1} (occupied x virtual matrix) and doubles \code{c2} (occ x occ x vir x vir array) into one GCISD vector; the inverse of \code{$cisdvec_to_amplitudes()}.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CISD PES}
#'   \item{\code{$cisd(ci0 = NULL, eris = NULL)}}{Solves the CISD equations (like \code{$kernel()}), stores \code{$e_hf}, \code{$converged}, \code{$e_corr} and \code{$ci}, and returns a list of the correlation energy and the CI vector.}
#'   \item{\code{$cisdvec_to_amplitudes(civec, nmo = NULL, nocc = NULL, copy = TRUE)}}{Unpacks a GCISD vector into a list of the reference coefficient, spin-orbital singles (occupied x virtual matrix) and doubles (occ x occ x vir x vir array), using \code{$nmo} and \code{$nocc} by default.}
#'   \item{\code{$contract(civec, eris)}}{Applies the Hamiltonian minus the HF energy to a GCISD vector, using integrals \code{eris} from \code{$ao2mo()}, and returns the resulting vector.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(ci = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$from_fcivec(fcivec, nelec, orbspin, frozen = NULL)}}{Projects an FCI vector (alpha-string x beta-string matrix) with \code{nelec} electrons onto the GCISD space and returns the GCISD vector; \code{orbspin} gives the spin (0 alpha, 1 beta) of each spin orbital.}
#'   \item{\code{$from_rcisdvec(civec, nocc = NULL, orbspin = NULL)}}{Convert the (spin-separated) CISD coefficient vector to GCISD coefficient vector}
#'   \item{\code{$from_ucisdvec(civec, nocc = NULL, orbspin = NULL)}}{Convert the (spin-separated) CISD coefficient vector to GCISD coefficient vector}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL, nroots = 1L, diag = NULL)}}{MP2 energy and MP2 initial guess(es) for CISD coefficients}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$kernel(ci0 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_diagonal(eris)}}{Returns the diagonal of the GCISD Hamiltonian as a vector (first element: electronic HF energy without nuclear repulsion), used as the Davidson preconditioner; \code{eris} comes from \code{$ao2mo()}.}
#'   \item{\code{$make_rdm1(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{One-particle density matrix in the molecular spin-orbital representation (the occupied-virtual blocks from the orbital response contribution are not included)}
#'   \item{\code{$make_rdm2(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Two-particle density matrix in the molecular spin-orbital representation}
#'   \item{\code{$nuc_grad_method()}}{Returns an RCISD gradient object (\code{pyscf.grad.cisd.Gradients}), but for GCISD its \code{$kernel()} fails in PySCF 2.15.0 (array shape mismatch), so GCISD nuclear gradients are not available.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$spatial2spin(tx, orbspin = NULL)}}{Convert T1/T2 of spatial orbital representation to T1/T2 of spin-orbital representation}
#'   \item{\code{$spin2spatial(tx, orbspin = NULL)}}{Convert T1/T2 in spin-orbital basis to T1/T2 in spatial orbital basis}
#'   \item{\code{$to_fcivec(cisdvec, nelec, orbspin, frozen = NULL)}}{Expands a GCISD vector with \code{nelec} electrons into an FCI vector (alpha-string x beta-string matrix); \code{orbspin} gives the spin (0 alpha, 1 beta) of each spin orbital.}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$to_ucisdvec(civec, orbspin = NULL)}}{Convert the GCISD coefficient vector to UCISD coefficient vector}
#'   \item{\code{$trans_rdm1(cibra, ciket, nmo = NULL, nocc = NULL)}}{One-particle transition density matrix in the molecular spin-orbital representation}
#'   \item{\code{$vector_size()}}{The size of the vector which was returned from \code{amplitudes_to_cisdvec}}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_space}}{int. Davidson diagonalization space size.  Default is 12. (Installed default: \code{12}.)}
#'   \item{\code{direct}}{bool. AO-direct CISD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0.001}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{nroots}}{(Installed default: \code{1}.)}
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$GCISD} for direct access to the Python object.
#' @noMd
#' @export
ci_GCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "GCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' restricted QCISD (\code{pyscf.ci.QCISD})
#'
#' restricted QCISD R interface to the Python object \code{pyscf.ci.QCISD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ci.QCISD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$QCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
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
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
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
#' Docstring of \code{pyscf.ci.QCISD} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' restricted QCISD
#'
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$QCISD} for direct access to the Python object.
#' @noMd
#' @export
ci_QCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "QCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Restricted CISD (\code{pyscf.ci.RCISD})
#'
#' Creates a restricted CISD object; a non-RHF SCF object is first converted to RHF (e.g. from \code{\link{scf_RHF}}). For a density-fitted SCF object a warning is printed and the normal (non-DF) RCISD is used. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.ci.RCISD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.ci.RCISD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$RCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}. \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Numeric vector. Orbital occupation numbers used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.ci.cisd.RCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.ci.cisd.RCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$amplitudes_to_cisdvec}, \code{$ao2mo}, \code{$cisd}, \code{$cisdvec_to_amplitudes}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$nuc_grad_method} reconstructed from the PySCF source code and tested to work; of \code{$from_fcivec}, \code{$to_fcivec} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_cisdvec(c0, c1, c2)}}{Packs the reference coefficient \code{c0}, singles \code{c1} (occupied x virtual matrix) and doubles \code{c2} (occ x occ x vir x vir array) into one CISD vector; the inverse of \code{$cisdvec_to_amplitudes()}.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CISD PES}
#'   \item{\code{$cisd(ci0 = NULL, eris = NULL)}}{Solves the CISD equations (like \code{$kernel()}), stores \code{$e_hf}, \code{$converged}, \code{$e_corr} and \code{$ci}, and returns a list of the correlation energy and the CI vector.}
#'   \item{\code{$cisdvec_to_amplitudes(civec, nmo = NULL, nocc = NULL, copy = TRUE)}}{Unpacks a CISD vector into a list of the reference coefficient (number), singles (occupied x virtual matrix) and doubles (occ x occ x vir x vir array), using \code{$nmo} and \code{$nocc} by default.}
#'   \item{\code{$contract(civec, eris)}}{Application of CISD hamiltonian onto civec}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(ci = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$from_fcivec(fcivec, norb = NULL, nelec = NULL)}}{Extract CISD coefficients from FCI coefficients}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL, nroots = 1L, diag = NULL)}}{MP2 energy and MP2 initial guess(es) for CISD coefficients}
#'   \item{\code{$get_nmo()}}{Returns the number of active (not frozen) molecular orbitals as an integer.}
#'   \item{\code{$get_nocc()}}{Returns the number of active (not frozen) occupied molecular orbitals as an integer.}
#'   \item{\code{$kernel(ci0 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_diagonal(eris)}}{Return diagonal of CISD hamiltonian in Slater determinant basis}
#'   \item{\code{$make_rdm1(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Spin-traced one-particle density matrix in MO basis (the occupied-virtual blocks from the orbital response contribution are not included)}
#'   \item{\code{$make_rdm2(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Spin-traced two-particle density matrix in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$to_fcivec(cisdvec, norb = NULL, nelec = NULL, frozen = NULL)}}{Convert CISD coefficients to FCI coefficients}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$trans_rdm1(cibra, ciket, nmo = NULL, nocc = NULL)}}{Spin-traced one-particle transition density matrix in MO basis}
#'   \item{\code{$vector_size()}}{The size of the vector which was returned from \code{amplitudes_to_cisdvec}}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_space}}{int. Davidson diagonalization space size.  Default is 12. (Installed default: \code{12}.)}
#'   \item{\code{direct}}{bool. AO-direct CISD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0.001}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{nroots}}{(Installed default: \code{1}.)}
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$RCISD} for direct access to the Python object.
#' @noMd
#' @export
ci_RCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "RCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' restricted QCISD (\code{pyscf.ci.RQCISD})
#'
#' restricted QCISD R interface to the Python object \code{pyscf.ci.RQCISD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ci.RQCISD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$RQCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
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
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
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
#' Docstring of \code{pyscf.ci.RQCISD} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' restricted QCISD
#'
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$RQCISD} for direct access to the Python object.
#' @noMd
#' @export
ci_RQCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "RQCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Unrestricted CISD (\code{pyscf.ci.UCISD})
#'
#' Creates an unrestricted CISD object; a non-UHF SCF object is first converted to UHF (e.g. from \code{\link{scf_UHF}}). For a density-fitted SCF object a warning is printed and the normal (non-DF) UCISD is used. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.ci.UCISD}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.ci.UCISD}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ci")$UCISD(mf, frozen, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. PySCF default: \code{NULL}.
#' @param mo_coeff Molecular orbital coefficients used instead of \code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \code{NULL} takes \code{mf$mo_coeff}, running \code{mf} first if it has no orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Orbital occupation numbers (alpha and beta vectors) used instead of \code{mf$mo_occ}; \code{NULL} takes \code{mf$mo_occ}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.ci.ucisd.UCISD} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.ci.ucisd.UCISD} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$amplitudes_to_cisdvec}, \code{$ao2mo}, \code{$cisd}, \code{$cisdvec_to_amplitudes}, \code{$contract}, \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$get_e_hf}, \code{$get_nmo}, \code{$get_nocc}, \code{$make_diagonal}, \code{$nuc_grad_method} reconstructed from the PySCF source code and tested to work; of \code{$from_fcivec}, \code{$to_fcivec} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$Gradients(...)}}{Creates the nuclear-gradient object for this method, as \code{$nuc_grad_method()} does; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$amplitudes_to_cisdvec(c0, c1, c2)}}{Packs the reference coefficient \code{c0}, singles \code{c1} (list of alpha and beta matrices) and doubles \code{c2} (list of alpha-alpha, alpha-beta, beta-beta arrays) into one UCISD vector.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Transforms the two-electron integrals to the molecular orbitals \code{mo_coeff} (default: the active orbitals of the object) and returns an ERIs object with the needed integral blocks as fields (e.g. \code{$ovov}, or \code{$pppp} for CCSDT/CCSDTQ) and \code{$fock}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for CISD PES}
#'   \item{\code{$cisd(ci0 = NULL, eris = NULL)}}{Solves the CISD equations (like \code{$kernel()}), stores \code{$e_hf}, \code{$converged}, \code{$e_corr} and \code{$ci}, and returns a list of the correlation energy and the CI vector.}
#'   \item{\code{$cisdvec_to_amplitudes(civec, nmo = NULL, nocc = NULL, copy = TRUE)}}{Unpacks a UCISD vector into a list of the reference coefficient, singles (list of alpha and beta matrices) and doubles (list of alpha-alpha, alpha-beta, beta-beta arrays), using \code{$nmo} and \code{$nocc} by default.}
#'   \item{\code{$contract(civec, eris)}}{Applies the Hamiltonian minus the HF energy to a UCISD vector, using integrals \code{eris} from \code{$ao2mo()}, and returns the resulting vector.}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)}
#'   \item{\code{$density_fit()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$dump_chk(ci = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \code{frozen} setting to the HDF5 file named in \code{chkfile} and returns \code{NULL}; if \code{chkfile} is empty, nothing is written and the object is returned.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$from_fcivec(fcivec, nmo = NULL, nocc = NULL)}}{Extract CISD coefficients from FCI coefficients}
#'   \item{\code{$get_e_hf(mo_coeff = NULL)}}{Returns the Hartree-Fock reference energy in Hartree: \code{e_tot} of the converged mean-field object, or the HF energy recomputed for the orbitals \code{mo_coeff} when other orbitals are given.}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_init_guess(eris = NULL, nroots = 1L, diag = NULL)}}{MP2 energy and MP2 initial guess(es) for CISD coefficients}
#'   \item{\code{$get_nmo()}}{Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$get_nocc()}}{Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a list of two integers.}
#'   \item{\code{$kernel(ci0 = NULL, eris = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_diagonal(eris)}}{Returns the diagonal of the UCISD Hamiltonian as a vector (first element: electronic HF energy without nuclear repulsion), used as the Davidson preconditioner; \code{eris} comes from \code{$ao2mo()}.}
#'   \item{\code{$make_rdm1(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{One-particle spin density matrices dm1a, dm1b in MO basis (the occupied-virtual blocks due to the orbital response contribution are not included)}
#'   \item{\code{$make_rdm2(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)}}{Two-particle spin density matrices dm2aa, dm2ab, dm2bb in MO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$to_fcivec(cisdvec, nmo = NULL, nocc = NULL)}}{Convert CISD coefficients to FCI coefficients}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$trans_rdm1(cibra, ciket, nmo = NULL, nocc = NULL)}}{One-particle spin density matrices dm1a, dm1b in MO basis (the occupied-virtual blocks due to the orbital response contribution are not included)}
#'   \item{\code{$vector_size()}}{The size of the vector which was returned from \code{amplitudes_to_cisdvec}}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  Default is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_space}}{int. Davidson diagonalization space size.  Default is 12. (Installed default: \code{12}.)}
#'   \item{\code{direct}}{bool. AO-direct CISD. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{async_io}}{bool. Allow for asynchronous function execution. Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{int or list. If integer is given, the inner-most orbitals are frozen from CI amplitudes.  Given the orbital indices (0-based) in a list, both occupied and virtual orbitals can be frozen in CI calculation. See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} does not write to it; \code{$dump_chk()} writes the correlation energy and the CI vector (group \code{"cisd"}; \code{"ccsd"} for QCISD). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_corr}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_hf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{emp2}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0.001}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{nroots}}{(Installed default: \code{1}.)}
#' }
#' @seealso \code{\link{pyscf.ci}} for an overview of all \code{ci} wrappers; \code{pyscf_import("ci")$UCISD} for direct access to the Python object.
#' @noMd
#' @export
ci_UCISD <- function(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.ci", "UCISD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
