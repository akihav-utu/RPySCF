# Multiconfigurational SCF (CASCI and CASSCF)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module mcscf: Multiconfigurational SCF (CASCI and CASSCF)
#'
#' The Python module \code{pyscf.mcscf} itself is loaded with \code{pyscf_import("mcscf")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.mcscf} has an R wrapper named \code{mcscf_<Python name>} (40 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{mcscf_CASCI}}, \code{\link{mcscf_CASSCF}} and \code{\link{mcscf_DFCASCI}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{mcscf_CASCI}}, \code{\link{mcscf_RCASCI}}}{Complete active space configuration interaction (CASCI).}
#'   \item{\code{\link{mcscf_CASSCF}}, \code{\link{mcscf_RCASSCF}}}{Complete active space SCF (CASSCF).}
#'   \item{\code{\link{mcscf_DFCASCI}}}{Density-fitted CASCI.}
#'   \item{\code{\link{mcscf_DFCASSCF}}}{Density-fitted CASSCF.}
#'   \item{\code{\link{mcscf_StateAverageFCISolver}}}{Mixin class that turns an FCI solver into a state-averaged solver.}
#'   \item{\code{\link{mcscf_StateAverageMCSCF}}}{Mixin class for state-averaged CASCI/CASSCF objects.}
#'   \item{\code{\link{mcscf_StateAverageMCSCFSolver}}}{Marker (tag) class that defines no attributes or methods of its own.}
#'   \item{\code{\link{mcscf_StateAverageMixFCISolver}}}{State-averaged solver built from several FCI solvers (e.g.}
#'   \item{\code{\link{mcscf_StateAverageMixFCISolver_solver_args}}}{Container that marks an argument as having one entry per FCI solver.}
#'   \item{\code{\link{mcscf_StateAverageMixFCISolver_state_args}}}{Container that marks an argument as having one entry per electronic state (e.g.}
#'   \item{\code{\link{mcscf_StateSpecificFCISolver}}}{Mixin class that turns an FCI solver into a state-specific solver.}
#'   \item{\code{\link{mcscf_UCASCI}}}{Unrestricted CASCI.}
#'   \item{\code{\link{mcscf_UCASSCF}}}{Unrestricted CASSCF.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{mcscf_approx_hessian}}}{Approximate the orbital hessian with density fitting integrals.}
#'   \item{\code{\link{mcscf_cas_natorb}}}{Natural orbitals in CAS space.}
#'   \item{\code{\link{mcscf_caslst_by_irrep}}}{Given number of active orbitals for each irrep, return the orbital indices of active space.}
#'   \item{\code{\link{mcscf_density_fit}}}{Density fitting for a CASCI or CASSCF object.}
#'   \item{\code{\link{mcscf_get_fock}}}{Generalized Fock matrix in AO representation.}
#'   \item{\code{\link{mcscf_get_spin_square}}}{Computes the expectation value of the total spin squared, <S^2>, from the active-space...}
#'   \item{\code{\link{mcscf_make_natural_orbitals}}}{Make natural orbitals from a general PySCF method object.}
#'   \item{\code{\link{mcscf_make_rdm1}}}{One-particle density matrix in AO representation.}
#'   \item{\code{\link{mcscf_make_rdm12}}}{Computes the spin-traced one- and two-particle density matrices of a spin-restricted...}
#'   \item{\code{\link{mcscf_make_rdm1s}}}{Alpha and beta one-particle density matrices in AO representation.}
#'   \item{\code{\link{mcscf_make_spin_casdm1}}}{Computes the one-particle spin density matrix of the active space from the spin-traced...}
#'   \item{\code{\link{mcscf_map2hf}}}{The overlap between the CASSCF optimized orbitals and the canonical HF orbitals.}
#'   \item{\code{\link{mcscf_newton}}}{Second-order (Newton) solver for a CASSCF object.}
#'   \item{\code{\link{mcscf_project_init_guess}}}{Project the given initial guess to the current CASSCF problem giving using a sequence...}
#'   \item{\code{\link{mcscf_project_init_guess_old}}}{Project the given initial guess to the current CASSCF problem.}
#'   \item{\code{\link{mcscf_select_mo_by_irrep}}}{Obsolete.}
#'   \item{\code{\link{mcscf_sort_mo}}}{Pick orbitals for CAS space.}
#'   \item{\code{\link{mcscf_sort_mo_by_irrep}}}{Given number of active orbitals for each irrep, construct the mo initial guess for CASSCF.}
#'   \item{\code{\link{mcscf_spin_square}}}{Spin square of the UHF-CASSCF wavefunction.}
#'   \item{\code{\link{mcscf_state_average}}}{State average over the energy.}
#'   \item{\code{\link{mcscf_state_average_}}}{Inplace version of state_average.}
#'   \item{\code{\link{mcscf_state_average_mix}}}{State-average CASSCF over multiple FCI solvers.}
#'   \item{\code{\link{mcscf_state_average_mix_}}}{Inplace version of state_average.}
#'   \item{\code{\link{mcscf_state_specific_}}, \code{\link{mcscf_state_specific}}}{For excited state.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("mcscf.addons")}: \code{addons}, \code{casci}, \code{casci_symm}, \code{casci_uhf}, \code{chkfile}, \code{df}, \code{mc1step}, \code{mc1step_symm}, \code{mc1step_uhf}, \code{mc2step}, \code{mc_ao2mo}, \code{newton_casscf}, \code{ucasci}, \code{umc1step}, \code{umc_ao2mo}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.mcscf
#' @noMd
NULL

#' Approximate the orbital hessian with density fitting integrals (\code{pyscf.mcscf.approx_hessian})
#'
#' Approximate the orbital hessian with density fitting integrals R interface to the Python object \code{pyscf.mcscf.approx_hessian}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.approx_hessian} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an CASSCF object
#' @param auxbasis str or basis dict. Same format to the input attribute mol$basis. The default basis 'weigend+etb' means weigend-coulomb-fit basis for light elements and even-tempered basis for heavy elements. PySCF default: \code{NULL}.
#' @param with_df Density-fitting object (e.g. from \code{\link{df_DF}}) whose 3-index integrals are used for the approximate orbital Hessian. With \code{NULL}, the DF object of the SCF object of \code{casscf} is reused if it has one and its auxiliary basis matches \code{auxbasis}, otherwise a new one is built for \code{casscf$mol}. Not used when \code{casscf} is a CASCI object or already uses density fitting (the object is returned unchanged). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return A CASSCF object with approximated JK contraction for orbital hessian
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.approx_hessian} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Approximate the orbital hessian with density fitting integrals
#'
#' Note this function has no effects if the input casscf object is DF-CASSCF.
#' It only modifies the orbital hessian of normal CASSCF object.
#'
#' Args:
#'     casscf : an CASSCF object
#'
#' Kwargs:
#'     auxbasis : str or basis dict
#'         Same format to the input attribute mol$basis.
#'         The default basis 'weigend+etb' means weigend-coulomb-fit basis
#'         for light elements and even-tempered basis for heavy elements.
#'
#' Returns:
#'     A CASSCF object with approximated JK contraction for orbital hessian
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "ccpvdz", verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > mf$scf()
#' > mc <- mcscf_approx_hessian(mcscf_CASSCF(mf, 4L, 4L))
#' -100.06458716530391
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$approx_hessian} for direct access to the Python object.
#' @noMd
#' @export
mcscf_approx_hessian <- function(casscf, auxbasis = NULL, with_df = NULL) {
  .pyscf_call("pyscf.mcscf", "approx_hessian", .supplied_args())
}

#' Natural orbitals in CAS space (\code{pyscf.mcscf.cas_natorb})
#'
#' Natural orbitals in CAS space R interface to the Python object \code{pyscf.mcscf.cas_natorb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.cas_natorb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object (e.g. from \code{\link{mcscf_CASSCF}}) with spin-restricted orbitals (one \code{mo_coeff} matrix); its active orbitals are turned into natural orbitals. Returns a list: orbitals, CI vector in the new orbitals and orbital occupations. A UHF-based object (\code{\link{mcscf_UCASSCF}}) raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Orbital coefficient matrix (AOs in rows) whose active columns are rotated to natural orbitals; \code{NULL} uses \code{casscf$mo_coeff}. A list of two matrices (alpha, beta) raises an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ci Active-space CI vector belonging to \code{mo_coeff}, from which the active one-particle density matrix is built; it is returned transformed to the natural orbitals. \code{NULL} uses \code{casscf$ci}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param sort Logical. If \code{TRUE}, the active natural orbitals are ordered by decreasing occupation across all irreps; if \code{FALSE}, for a molecule with symmetry they are grouped by irrep (decreasing occupation within each irrep). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.cas_natorb} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Natural orbitals in CAS space
#'
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$cas_natorb} for direct access to the Python object.
#' @noMd
#' @export
mcscf_cas_natorb <- function(casscf, mo_coeff = NULL, ci = NULL, sort = FALSE) {
  .pyscf_call("pyscf.mcscf", "cas_natorb", .supplied_args())
}

#' Complete active space configuration interaction (CASCI) (\code{pyscf.mcscf.CASCI})
#'
#' Creates a spin-restricted complete active space configuration interaction (CASCI) object. Depending on the SCF input it returns a density-fitted CASCI (for a density-fitted SCF object), a symmetry-adapted CASCI (for a molecule with point-group symmetry other than C1) or a plain CASCI object; run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.CASCI}.
#' The same Python object is also available as \code{RCASCI} (R: \code{mcscf_RCASCI}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.CASCI}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{ncore} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$CASCI(mf_or_mol, ncas, nelecas, ncore)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}, i.e. keep the attribute of \code{CASCI} (\code{3L}).
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.casci.CASCI} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.casci.CASCI} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$get_fock}, \code{$get_hcore}, \code{$nuc_grad_method}, \code{$sfx2c1e}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$Gradients}, \code{$kernel}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$Gradients(...)}}{Non-relativistic RHF-CASCI gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints active-space natural occupations and orbitals, the largest CI coefficients and Mulliken population and spin analyses (verbose >= 4); returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASCI PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff = NULL, ci0 = NULL, verbose = NULL)}}{Runs the CASCI calculation (same as \code{$kernel()}), storing the results in the object, and returns the list of total energy, active-space energy, CI vector, orbital coefficients and orbital energies.}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$fix_spin_(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the underlying mean-field object as a matrix in the AO basis.}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL, verbose = NULL)}}{CASCI solver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{extrasym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$CASCI} for direct access to the Python object.
#' @noMd
#' @export
mcscf_CASCI <- function(mf_or_mol, ncas, nelecas, ncore = NULL, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "CASCI", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore"))
  .pyscf_set(obj, list(...))
}

#' @rdname mcscf_CASCI
#' @export
mcscf_RCASCI <- function(mf_or_mol, ncas, nelecas, ncore = NULL, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "RCASCI", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore"))
  .pyscf_set(obj, list(...))
}

#' Given number of active orbitals for each irrep, return the orbital indices of active space (\code{pyscf.mcscf.caslst_by_irrep})
#'
#' Given number of active orbitals for each irrep, return the orbital indices of active space R interface to the Python object \code{pyscf.mcscf.caslst_by_irrep}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.caslst_by_irrep} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param mo_coeff Orbital coefficient matrix (AOs in rows, e.g. \code{mf$mo_coeff}) of a molecule built with \code{symmetry = TRUE}; the irrep of each column is determined from the orbitals, and the active orbitals are chosen among these columns by irrep. [Reconstructed based on pyscf source code, tested to work.]
#' @param cas_irrep_nocc list or dict. Number of active orbitals for each irrep.  It can be a dict, eg \{'A1': 2, 'B2': 4\} to indicate the active space size based on irrep names, or \{0: 2, 3: 4\} for irrep Id,  or a list [2, 0, 0, 4] (identical to \{0: 2, 3: 4\}) in which the list index is served as the irrep Id.
#' @param cas_irrep_ncore list or dict. Number of closed shells for each irrep.  It can be a dict, eg \{'A1': 6, 'B2': 4\} to indicate the closed shells based on irrep names, or \{0: 6, 3: 4\} for irrep Id,  or a list [6, 0, 0, 4] (identical to \{0: 6, 3: 4\}) in which the list index is served as the irrep Id.  If cas_irrep_ncore is not given, the program will generate a guess based on the lowest \code{CASCI$ncore} orbitals. PySCF default: \code{NULL}.
#' @param s ndarray. overlap matrix. PySCF default: \code{NULL}.
#' @param base int. 0-based (C-like) or 1-based (Fortran-like) caslst. PySCF default: \code{1L}.
#' @return A list of orbital indices
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.caslst_by_irrep} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Given number of active orbitals for each irrep, return the orbital
#' indices of active space
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#'     cas_irrep_nocc : list or dict
#'         Number of active orbitals for each irrep.  It can be a dict, eg
#'         \{'A1': 2, 'B2': 4\} to indicate the active space size based on
#'         irrep names, or \{0: 2, 3: 4\} for irrep Id,  or a list [2, 0, 0, 4]
#'         (identical to \{0: 2, 3: 4\}) in which the list index is served as
#'         the irrep Id.
#'
#' Kwargs:
#'     cas_irrep_ncore : list or dict
#'         Number of closed shells for each irrep.  It can be a dict, eg
#'         \{'A1': 6, 'B2': 4\} to indicate the closed shells based on
#'         irrep names, or \{0: 6, 3: 4\} for irrep Id,  or a list [6, 0, 0, 4]
#'         (identical to \{0: 6, 3: 4\}) in which the list index is served as
#'         the irrep Id.  If cas_irrep_ncore is not given, the program
#'         will generate a guess based on the lowest CASCI$ncore
#'         orbitals.
#'     s : ndarray
#'         overlap matrix
#'     base : int
#'         0-based (C-like) or 1-based (Fortran-like) caslst
#'
#' Returns:
#'     A list of orbital indices
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "ccpvtz", symmetry = TRUE, verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > mf$kernel()
#' > mc <- mcscf_CASSCF(mf, 12L, 4L)
#' > mcscf_caslst_by_irrep(mc, mf$mo_coeff, list(E1gx = 4L, E1gy = 4L, E1ux = 2L, E1uy = 2L))
#' [5, 7, 8, 10, 11, 14, 15, 20, 25, 26, 31, 32]
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$caslst_by_irrep} for direct access to the Python object.
#' @noMd
#' @export
mcscf_caslst_by_irrep <- function(casscf, mo_coeff, cas_irrep_nocc,
                                  cas_irrep_ncore = NULL, s = NULL, base = 1L) {
  .pyscf_call("pyscf.mcscf", "caslst_by_irrep", .supplied_args(),
              int_args = c("base"))
}

#' Complete active space SCF (CASSCF) (\code{pyscf.mcscf.CASSCF})
#'
#' Creates a spin-restricted complete active space self-consistent field (CASSCF) object. Depending on the SCF input it returns a density-fitted CASSCF (for a density-fitted SCF object), a symmetry-adapted CASSCF (for a molecule with point-group symmetry other than C1) or a plain CASSCF object; run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.CASSCF}.
#' The same Python object is also available as \code{RCASSCF} (R: \code{mcscf_RCASSCF}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.CASSCF}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$CASSCF(mf_or_mol, ncas, nelecas, ncore, frozen)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}, i.e. keep the attribute of \code{CASSCF} (\code{3L}).
#' @param frozen Orbitals excluded from the orbital optimization: an integer n freezes the lowest n orbitals; an integer vector of length > 1 or a list gives the 0-based indices of the frozen orbitals (give a single index i as \code{list(i)}, because a single number is read as n). \code{NULL} freezes nothing. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.mc1step.CASSCF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.mc1step.CASSCF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ah_scheduler}, \code{$analyze}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$gen_g_hop}, \code{$get_fock}, \code{$get_hcore}, \code{$max_stepsize_scheduler}, \code{$mc1step}, \code{$mc2step}, \code{$micro_cycle_scheduler}, \code{$newton}, \code{$nuc_grad_method}, \code{$pack_uniq_var}, \code{$rotate_orb_cc}, \code{$sfx2c1e}, \code{$uniq_var_indices}, \code{$unpack_uniq_var}, \code{$update}, \code{$update_ao2mo}, \code{$update_casdm}, \code{$update_from_chk}, \code{$update_jk_in_ah}, \code{$update_rotate_matrix}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$kernel}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$Gradients(...)}}{Non-relativistic restricted Hartree-Fock gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$ah_scheduler(envs)}}{Placeholder hook for an augmented-Hessian scheduler taking the list of local variables \code{envs}; it does nothing and returns \code{NULL}.}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints active-space natural occupations and orbitals, the largest CI coefficients and Mulliken population and spin analyses (verbose >= 4); returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$approx_hessian(auxbasis = NULL, with_df = NULL)}}{Approximate the orbital Hessian using density fitting integrals}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASSCF PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff, ci0 = NULL, eris = NULL, verbose = NULL, envs = NULL)}}{Solves the CASCI problem for the orbitals \code{mo_coeff} (the CI step of the CASSCF iterations) and returns a list of total energy, active-space energy and CI vector without storing them; it fails if the FCI solver returns several roots.}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the MCSCF object and save it to the specified chkfile}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$fix_spin_(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$gen_g_hop(mo, u, casdm1, casdm2, eris)}}{Returns a list of the orbital gradient (vector), a gradient-update function, a Hessian-vector-product function and the diagonal of the orbital Hessian, for the active-space density matrices \code{casdm1}, \code{casdm2}.}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_grad(mo_coeff = NULL, casdm1_casdm2 = NULL, eris = NULL)}}{Orbital gradients}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the underlying mean-field object as a matrix in the AO basis.}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL, callback = NULL, kern_ = <function>)}}{Runs the CASSCF optimization (one-step algorithm), stores \code{e_tot}, \code{e_cas}, \code{ci}, \code{mo_coeff}, \code{mo_energy} and \code{converged} in the object, and returns the first five as a list.}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$max_stepsize_scheduler(envs)}}{Returns the maximum orbital step for the next macro iteration (\code{max_stepsize} times 0.3 if \code{envs$de} is not negative, else the geometric mean with the previous step) and stores it in \code{$_max_stepsize}.}
#'   \item{\code{$mc1step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Same as \code{$kernel()}: runs the one-step CASSCF optimization and returns the list of total energy, active-space energy, CI vector, orbital coefficients and orbital energies.}
#'   \item{\code{$mc2step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Runs the CASSCF optimization with the two-step algorithm (alternating CI and orbital optimizations), stores the results in the object and returns the same five-element list as \code{$kernel()}.}
#'   \item{\code{$micro_cycle_scheduler(envs)}}{Returns the number of micro iterations for the next macro iteration; with the default configuration (no micro scheduler) this is \code{max_cycle_micro}.}
#'   \item{\code{$newton()}}{Returns a new second-order (Newton) CASSCF object of class \code{pyscf.mcscf.newton_casscf.CASSCF} with the settings of this object and \code{max_cycle_micro = 10}; state averaging is carried over.}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the independent orbital-rotation parameters of the nmo x nmo matrix \code{mat} as a vector (the entries selected by \code{$uniq_var_indices()}).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$rotate_mo(mo, u, log = NULL)}}{Rotate orbitals with the given unitary matrix}
#'   \item{\code{$rotate_orb_cc(mo, fcivec, fcasdm1, fcasdm2, eris, x0_guess = NULL, conv_tol_grad = 0.0001, max_stepsize = NULL, verbose = NULL)}}{Returns a Python generator (step with \code{reticulate::iter_next()}) of orbital-rotation micro iterations yielding the rotation matrix (list of two for UCASSCF), gradient, Hessian-call count and step; \code{fcivec}, \code{fcasdm1}, \code{fcasdm2} are functions.}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$solve_approx_ci(h1, h2, ci0, ecore, e_cas, envs)}}{Solve CI eigenvalue/response problem approximately}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$uniq_var_indices(nmo, ncore, ncas, frozen)}}{Returns an nmo x nmo logical matrix marking the independent orbital rotations (active-core, virtual-core and virtual-active; also active-active if \code{internal_rotation} is \code{TRUE}), excluding \code{frozen} orbitals.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the antisymmetric nmo x nmo matrix built from the vector \code{v} of independent rotation parameters (inverse of \code{$pack_uniq_var()}).}
#'   \item{\code{$update(chkfile = NULL)}}{Loads the CASSCF results saved under \code{mcscf} in \code{chkfile} (default \code{$chkfile}), e.g. \code{e_tot}, \code{mo_coeff} and \code{ci}, into the object and returns the object.}
#'   \item{\code{$update_ao2mo(mo)}}{Obsolete; always raises an error (use \code{$ao2mo()} instead).}
#'   \item{\code{$update_casdm(mo, u, fcivec, e_cas, eris, envs = list())}}{Updates the CI vector approximately for the orbital rotation \code{u} and returns a list of the new active-space one- and two-particle density matrices, the CI gradient and the new CI vector.}
#'   \item{\code{$update_from_chk(chkfile = NULL)}}{Loads the CASSCF results saved under \code{mcscf} in \code{chkfile} (default \code{$chkfile}), e.g. \code{e_tot}, \code{mo_coeff} and \code{ci}, into the object and returns the object.}
#'   \item{\code{$update_jk_in_ah(mo, r, casdm1, eris)}}{Returns a list of the active-row (ncas x nmo) and core-row (ncore x (nmo - ncore)) J/K contributions of the orbital rotation \code{r} to the orbital Hessian-vector product used in the augmented-Hessian step.}
#'   \item{\code{$update_rotate_matrix(dx, u0 = 1L)}}{Returns the orthogonal rotation matrix \code{u0} times the matrix exponential of the antisymmetric matrix unpacked from the rotation-parameter vector \code{dx}.}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ah_conv_tol}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{ah_grad_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{ah_level_shift}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{ah_lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{ah_max_cycle}}{(Installed default: \code{30}.)}
#'   \item{\code{ah_start_cycle}}{(Installed default: \code{3}.)}
#'   \item{\code{ah_start_tol}}{(Installed default: \code{2.5}.)}
#'   \item{\code{ao2mo_level}}{(Installed default: \code{2}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chk_ci}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the molecule and the CASSCF results (orbitals, energies, CI vector; groups \code{"mol"} and \code{"mcscf"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ci_grad_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{ci_response_space}}{(Installed default: \code{4}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{NULL}.)}
#'   \item{\code{extrasym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{internal_rotation}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{kf_interval}}{(Installed default: \code{4}.)}
#'   \item{\code{kf_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{max_cycle_macro}}{(Installed default: \code{50}.)}
#'   \item{\code{max_cycle_micro}}{(Installed default: \code{4}.)}
#'   \item{\code{max_stepsize}}{(Installed default: \code{0.02}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{scale_restoration}}{(Installed default: \code{0.5}.)}
#'   \item{\code{small_rot_tol}}{(Installed default: \code{0.01}.)}
#'   \item{\code{with_dep4}}{(Installed default: \code{FALSE}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$CASSCF} for direct access to the Python object.
#' @noMd
#' @export
mcscf_CASSCF <- function(mf_or_mol, ncas, nelecas, ncore = NULL, frozen = NULL,
                         ...) {
  obj <- .pyscf_call("pyscf.mcscf", "CASSCF", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
  .pyscf_set(obj, list(...))
}

#' @rdname mcscf_CASSCF
#' @export
mcscf_RCASSCF <- function(mf_or_mol, ncas, nelecas, ncore = NULL, frozen = NULL,
                          ...) {
  obj <- .pyscf_call("pyscf.mcscf", "RCASSCF", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
  .pyscf_set(obj, list(...))
}

#' Density fitting for a CASCI or CASSCF object (\code{pyscf.mcscf.density_fit})
#'
#' Returns a density-fitted version of a CASCI/CASSCF object (calls \code{mc$density_fit(auxbasis, with_df)}): the two-electron integrals and the J/K matrices are computed with density-fitting integrals. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.density_fit}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.density_fit}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc A CASCI or CASSCF object, e.g. from \code{\link{mcscf_CASSCF}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param auxbasis Auxiliary basis for density fitting: a basis name (character) or a basis specification in the same format as \code{mol$basis}. If \code{NULL}, a predefined auxiliary basis for the AO basis is used when available, otherwise an even-tempered basis. If the SCF object of \code{mc} is density-fitted with the same (or no requested) auxiliary basis, its DF object is reused. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @param with_df A density-fitting object (e.g. from \code{\link{df_DF}}) that provides the DF integrals. If \code{NULL}, the DF object of the SCF object of \code{mc} is reused when it matches \code{auxbasis}, otherwise a new one is built for \code{mc$mol} with \code{auxbasis}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$density_fit} for direct access to the Python object.
#' @noMd
#' @export
mcscf_density_fit <- function(mc, auxbasis = NULL, with_df = NULL) {
  .pyscf_call("pyscf.mcscf", "density_fit", .supplied_args())
}

#' Density-fitted CASCI (\code{pyscf.mcscf.DFCASCI})
#'
#' Creates a spin-restricted CASCI object that uses density-fitting integrals (symmetry-adapted if the molecule has point-group symmetry other than C1); run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.DFCASCI}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.DFCASCI}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{auxbasis}, \code{ncore} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$DFCASCI(mf_or_mol, ncas, nelecas, auxbasis, ncore)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param auxbasis Auxiliary basis for density fitting: a basis name (character) or a basis specification in the same format as \code{mol$basis}. If \code{NULL}, a predefined auxiliary basis for the AO basis is used when available, otherwise an even-tempered basis. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}, i.e. keep the attribute of \code{DFCASCI} (\code{3L}).
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.df.DFCASCI} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.df.DFCASCI} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$get_fock}, \code{$get_h2eff}, \code{$get_hcore}, \code{$get_jk}, \code{$get_veff}, \code{$nuc_grad_method}, \code{$reset}, \code{$sfx2c1e}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$Gradients}, \code{$kernel}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$Gradients(...)}}{Non-relativistic RHF-CASCI gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints active-space natural occupations and orbitals, the largest CI coefficients and Mulliken population and spin analyses (verbose >= 4); returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASCI PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff = NULL, ci0 = NULL, verbose = NULL)}}{Runs the CASCI calculation (same as \code{$kernel()}), storing the results in the object, and returns the list of total energy, active-space energy, CI vector, orbital coefficients and orbital energies.}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASCI method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns this object unchanged when \code{auxbasis} (by default chosen from the orbital basis) equals its current auxiliary basis, otherwise a copy with a new density-fitting object for \code{auxbasis}.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$fix_spin_(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Returns the two-electron integrals of the active orbitals (default: active columns of \code{$mo_coeff}) computed with density fitting, as a compressed npair x npair matrix with npair = ncas(ncas+1)/2.}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the underlying mean-field object as a matrix in the AO basis.}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Returns a list of the Coulomb and exchange matrices of the AO density matrix \code{dm}, computed with the density-fitting object \code{with_df} (exact integrals if \code{with_df} is unset).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Returns the J - K/2 matrix (AO basis) of the density matrix \code{dm} computed with density fitting; without \code{dm} it uses the doubly occupied core orbitals of \code{$mo_coeff}.}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL, verbose = NULL)}}{CASCI solver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$reset(mol = NULL)}}{Resets the density-fitting object (discarding the cached 3-index integrals) and the CASCI/CASSCF object, optionally for a new molecule \code{mol}, and returns the object itself.}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$undo_df()}}{Remove the DFCASCI/DFCASSCF Mixin}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{extrasym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$DFCASCI} for direct access to the Python object.
#' @noMd
#' @export
mcscf_DFCASCI <- function(mf_or_mol, ncas, nelecas, auxbasis = NULL,
                          ncore = NULL, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "DFCASCI", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore"))
  .pyscf_set(obj, list(...))
}

#' Density-fitted CASSCF (\code{pyscf.mcscf.DFCASSCF})
#'
#' Creates a spin-restricted CASSCF object that uses density-fitting integrals (symmetry-adapted if the molecule has point-group symmetry other than C1); run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.DFCASSCF}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.DFCASSCF}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{auxbasis}, \code{ncore}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$DFCASSCF(mf_or_mol, ncas, nelecas, auxbasis, ncore, frozen)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param auxbasis Auxiliary basis for density fitting: a basis name (character) or a basis specification in the same format as \code{mol$basis}. If \code{NULL}, a predefined auxiliary basis for the AO basis is used when available, otherwise an even-tempered basis. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}, i.e. keep the attribute of \code{DFCASSCF} (\code{3L}).
#' @param frozen Orbitals excluded from the orbital optimization: an integer n freezes the lowest n orbitals; an integer vector of length > 1 or a list gives the 0-based indices of the frozen orbitals (give a single index i as \code{list(i)}, because a single number is read as n). \code{NULL} freezes nothing. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.df.DFCASSCF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.df.DFCASSCF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ah_scheduler}, \code{$analyze}, \code{$ao2mo}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$gen_g_hop}, \code{$get_fock}, \code{$get_h2eff}, \code{$get_hcore}, \code{$get_jk}, \code{$get_veff}, \code{$max_stepsize_scheduler}, \code{$mc1step}, \code{$mc2step}, \code{$micro_cycle_scheduler}, \code{$newton}, \code{$nuc_grad_method}, \code{$pack_uniq_var}, \code{$reset}, \code{$rotate_orb_cc}, \code{$sfx2c1e}, \code{$uniq_var_indices}, \code{$unpack_uniq_var}, \code{$update}, \code{$update_ao2mo}, \code{$update_casdm}, \code{$update_from_chk}, \code{$update_jk_in_ah}, \code{$update_rotate_matrix}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$kernel}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$Gradients(...)}}{Non-relativistic restricted Hartree-Fock gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$ah_scheduler(envs)}}{Placeholder hook for an augmented-Hessian scheduler taking the list of local variables \code{envs}; it does nothing and returns \code{NULL}.}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints active-space natural occupations and orbitals, the largest CI coefficients and Mulliken population and spin analyses (verbose >= 4); returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Returns the density-fitted integral intermediates for the CASSCF orbital optimisation for \code{mo_coeff} (default: the orbitals of the object), as an object with fields \code{$ppaa} and \code{$papa} (HDF5 datasets in a temporary file) and the matrices \code{$j_pc}, \code{$k_pc} and \code{$vhf_c}.}
#'   \item{\code{$approx_hessian(auxbasis = NULL, with_df = NULL)}}{Approximate the orbital Hessian using density fitting integrals}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASSCF PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff, ci0 = NULL, eris = NULL, verbose = NULL, envs = NULL)}}{Solves the CASCI problem for the orbitals \code{mo_coeff} (the CI step of the CASSCF iterations) and returns a list of total energy, active-space energy and CI vector without storing them; it fails if the FCI solver returns several roots.}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to CASSCF method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns this object unchanged when \code{auxbasis} (by default chosen from the orbital basis) equals its current auxiliary basis, otherwise a copy with a new density-fitting object for \code{auxbasis}.}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the MCSCF object and save it to the specified chkfile}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$fix_spin_(shift = 0.2, ss = NULL)}}{Use level shift to control FCI solver spin}
#'   \item{\code{$gen_g_hop(mo, u, casdm1, casdm2, eris)}}{Returns a list of the orbital gradient (vector), a gradient-update function, a Hessian-vector-product function and the diagonal of the orbital Hessian, for the active-space density matrices \code{casdm1}, \code{casdm2}.}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_grad(mo_coeff = NULL, casdm1_casdm2 = NULL, eris = NULL)}}{Orbital gradients}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Returns the two-electron integrals of the active orbitals (default: active columns of \code{$mo_coeff}) computed with density fitting, as a compressed npair x npair matrix with npair = ncas(ncas+1)/2.}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the underlying mean-field object as a matrix in the AO basis.}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Returns a list of the Coulomb and exchange matrices of the AO density matrix \code{dm}, computed with the density-fitting object \code{with_df} (exact integrals if \code{with_df} is unset).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Returns the J - K/2 matrix (AO basis) of the density matrix \code{dm} computed with density fitting; without \code{dm} it uses the doubly occupied core orbitals of \code{$mo_coeff}.}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL, callback = NULL, kern_ = <function>)}}{Runs the CASSCF optimization (one-step algorithm), stores \code{e_tot}, \code{e_cas}, \code{ci}, \code{mo_coeff}, \code{mo_energy} and \code{converged} in the object, and returns the first five as a list.}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$max_stepsize_scheduler(envs)}}{Returns the maximum orbital step for the next macro iteration (\code{max_stepsize} times 0.3 if \code{envs$de} is not negative, else the geometric mean with the previous step) and stores it in \code{$_max_stepsize}.}
#'   \item{\code{$mc1step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Same as \code{$kernel()}: runs the one-step CASSCF optimization and returns the list of total energy, active-space energy, CI vector, orbital coefficients and orbital energies.}
#'   \item{\code{$mc2step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Runs the CASSCF optimization with the two-step algorithm (alternating CI and orbital optimizations), stores the results in the object and returns the same five-element list as \code{$kernel()}.}
#'   \item{\code{$micro_cycle_scheduler(envs)}}{Returns the number of micro iterations for the next macro iteration; with the default configuration (no micro scheduler) this is \code{max_cycle_micro}.}
#'   \item{\code{$newton()}}{Returns a new second-order (Newton) CASSCF object of class \code{pyscf.mcscf.newton_casscf.CASSCF} with the settings of this object and \code{max_cycle_micro = 10}; state averaging is carried over.}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the independent orbital-rotation parameters of the nmo x nmo matrix \code{mat} as a vector (the entries selected by \code{$uniq_var_indices()}).}
#'   \item{\code{$reset(mol = NULL)}}{Resets the density-fitting object (discarding the cached 3-index integrals) and the CASCI/CASSCF object, optionally for a new molecule \code{mol}, and returns the object itself.}
#'   \item{\code{$rotate_mo(mo, u, log = NULL)}}{Rotate orbitals with the given unitary matrix}
#'   \item{\code{$rotate_orb_cc(mo, fcivec, fcasdm1, fcasdm2, eris, x0_guess = NULL, conv_tol_grad = 0.0001, max_stepsize = NULL, verbose = NULL)}}{Returns a Python generator (step with \code{reticulate::iter_next()}) of orbital-rotation micro iterations yielding the rotation matrix (list of two for UCASSCF), gradient, Hessian-call count and step; \code{fcivec}, \code{fcasdm1}, \code{fcasdm2} are functions.}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$solve_approx_ci(h1, h2, ci0, ecore, e_cas, envs)}}{Solve CI eigenvalue/response problem approximately}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$undo_df()}}{Remove the DFCASCI/DFCASSCF Mixin}
#'   \item{\code{$uniq_var_indices(nmo, ncore, ncas, frozen)}}{Returns an nmo x nmo logical matrix marking the independent orbital rotations (active-core, virtual-core and virtual-active; also active-active if \code{internal_rotation} is \code{TRUE}), excluding \code{frozen} orbitals.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the antisymmetric nmo x nmo matrix built from the vector \code{v} of independent rotation parameters (inverse of \code{$pack_uniq_var()}).}
#'   \item{\code{$update(chkfile = NULL)}}{Loads the CASSCF results saved under \code{mcscf} in \code{chkfile} (default \code{$chkfile}), e.g. \code{e_tot}, \code{mo_coeff} and \code{ci}, into the object and returns the object.}
#'   \item{\code{$update_ao2mo(mo)}}{Obsolete; always raises an error (use \code{$ao2mo()} instead).}
#'   \item{\code{$update_casdm(mo, u, fcivec, e_cas, eris, envs = list())}}{Updates the CI vector approximately for the orbital rotation \code{u} and returns a list of the new active-space one- and two-particle density matrices, the CI gradient and the new CI vector.}
#'   \item{\code{$update_from_chk(chkfile = NULL)}}{Loads the CASSCF results saved under \code{mcscf} in \code{chkfile} (default \code{$chkfile}), e.g. \code{e_tot}, \code{mo_coeff} and \code{ci}, into the object and returns the object.}
#'   \item{\code{$update_jk_in_ah(mo, r, casdm1, eris)}}{Returns a list of the active-row (ncas x nmo) and core-row (ncore x (nmo - ncore)) J/K contributions of the orbital rotation \code{r} to the orbital Hessian-vector product used in the augmented-Hessian step.}
#'   \item{\code{$update_rotate_matrix(dx, u0 = 1L)}}{Returns the orthogonal rotation matrix \code{u0} times the matrix exponential of the antisymmetric matrix unpacked from the rotation-parameter vector \code{dx}.}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ah_conv_tol}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{ah_grad_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{ah_level_shift}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{ah_lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{ah_max_cycle}}{(Installed default: \code{30}.)}
#'   \item{\code{ah_start_cycle}}{(Installed default: \code{3}.)}
#'   \item{\code{ah_start_tol}}{(Installed default: \code{2.5}.)}
#'   \item{\code{ao2mo_level}}{(Installed default: \code{2}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chk_ci}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the molecule and the CASSCF results (orbitals, energies, CI vector; groups \code{"mol"} and \code{"mcscf"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ci_grad_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{ci_response_space}}{(Installed default: \code{4}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{NULL}.)}
#'   \item{\code{extrasym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{internal_rotation}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{kf_interval}}{(Installed default: \code{4}.)}
#'   \item{\code{kf_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{max_cycle_macro}}{(Installed default: \code{50}.)}
#'   \item{\code{max_cycle_micro}}{(Installed default: \code{4}.)}
#'   \item{\code{max_stepsize}}{(Installed default: \code{0.02}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{scale_restoration}}{(Installed default: \code{0.5}.)}
#'   \item{\code{small_rot_tol}}{(Installed default: \code{0.01}.)}
#'   \item{\code{with_dep4}}{(Installed default: \code{FALSE}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$DFCASSCF} for direct access to the Python object.
#' @noMd
#' @export
mcscf_DFCASSCF <- function(mf_or_mol, ncas, nelecas, auxbasis = NULL,
                           ncore = NULL, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "DFCASSCF", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
  .pyscf_set(obj, list(...))
}

#' Generalized Fock matrix in AO representation (\code{pyscf.mcscf.get_fock})
#'
#' Generalized Fock matrix in AO representation R interface to the Python object \code{pyscf.mcscf.get_fock}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.get_fock} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object with spin-restricted orbitals (one \code{mo_coeff} matrix); the generalized Fock matrix in the AO basis is built from its core and active density. A UHF-based object (\code{\link{mcscf_UCASSCF}}) raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Orbital coefficient matrix (AOs in rows); \code{NULL} uses \code{casscf$mo_coeff}. A list of two matrices (alpha, beta) raises an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ci Active-space CI vector used for the active density; \code{NULL} uses \code{casscf$ci}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.get_fock} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generalized Fock matrix in AO representation
#'
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$get_fock} for direct access to the Python object.
#' @noMd
#' @export
mcscf_get_fock <- function(casscf, mo_coeff = NULL, ci = NULL) {
  .pyscf_call("pyscf.mcscf", "get_fock", .supplied_args())
}

#' Computes the expectation value of the total spin squared, <S^2>, from the active-space... (\code{pyscf.mcscf.get_spin_square})
#'
#' Computes the expectation value of the total spin squared, <S^2>, from the active-space one- and two-particle density matrices (Eq. 49 of DOI 10.1021/acs.jctc.1c00589). Returns a number. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.get_spin_square}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.get_spin_square}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casdm1 Matrix (ncas x ncas). Spin-traced one-particle density matrix of the active space, e.g. the first element returned by \code{mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param casdm2 Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density matrix of the active space, e.g. the second element returned by \code{mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$get_spin_square} for direct access to the Python object.
#' @noMd
#' @export
mcscf_get_spin_square <- function(casdm1, casdm2) {
  .pyscf_call("pyscf.mcscf", "get_spin_square", .supplied_args())
}

#' Make natural orbitals from a general PySCF method object (\code{pyscf.mcscf.make_natural_orbitals})
#'
#' Make natural orbitals from a general PySCF method object. See Eqn. (1) in Keller et al. [DOI:10.1063/1.4922352] for details. R interface to the Python object \code{pyscf.mcscf.make_natural_orbitals}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.make_natural_orbitals} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_obj Any PySCF method that has the function \code{make_rdm1} with kwarg. \code{ao_repr}. This object can be a restricted OR unrestricted method.
#' @return noons : A 1-D array of the natural orbital occupations (NOONs).
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.make_natural_orbitals} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Make natural orbitals from a general PySCF method object.
#' See Eqn. (1) in Keller et al. [DOI:10.1063/1.4922352] for details.
#'
#'
#' Args:
#'     method_obj : Any PySCF method that has the function make_rdm1 with kwarg
#'         ao_repr. This object can be a restricted OR unrestricted method.
#'
#' Returns:
#'     noons : A 1-D array of the natural orbital occupations (NOONs).
#'
#'     natorbs : A set of natural orbitals made from method_obj.
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$make_natural_orbitals} for direct access to the Python object.
#' @noMd
#' @export
mcscf_make_natural_orbitals <- function(method_obj) {
  .pyscf_call("pyscf.mcscf", "make_natural_orbitals", .supplied_args())
}

#' One-particle density matrix in AO representation (\code{pyscf.mcscf.make_rdm1})
#'
#' One-particle density matrix in AO representation R interface to the Python object \code{pyscf.mcscf.make_rdm1}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.make_rdm1} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param mo_coeff ndarray. Orbital coefficients. If not given, take casscf$mo_coeff. PySCF default: \code{NULL}.
#' @param ci ndarray. CAS space FCI coefficients. If not given, take casscf$ci. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.make_rdm1} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' One-particle density matrix in AO representation
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#' Kwargs:
#'     ci : ndarray
#'         CAS space FCI coefficients. If not given, take casscf$ci.
#'     mo_coeff : ndarray
#'         Orbital coefficients. If not given, take casscf$mo_coeff.
#'
#' Examples:
#'
#' > scipy <- reticulate::import("scipy")
#' > library(RPySCF)
#' > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "sto-3g", verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > res <- mf$scf()
#' > mc <- mcscf_CASSCF(mf, 6L, 6L)
#' > res <- mc$kernel()
#' > natocc <- scipy$linalg$eigh(mcscf_make_rdm1(mc), mf$get_ovlp(), type = 2L)[[1]]
#' > print(natocc)
#' [ 0.0121563   0.0494735   0.0494735   1.95040395  1.95040395  1.98808879
#'   2.          2.          2.          2.        ]
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$make_rdm1} for direct access to the Python object.
#' @noMd
#' @export
mcscf_make_rdm1 <- function(casscf, mo_coeff = NULL, ci = NULL, ...) {
  .pyscf_call("pyscf.mcscf", "make_rdm1", .supplied_args())
}

#' Computes the spin-traced one- and two-particle density matrices of a spin-restricted... (\code{pyscf.mcscf.make_rdm12})
#'
#' Computes the spin-traced one- and two-particle density matrices of a spin-restricted CASCI/CASSCF wave function, including the doubly occupied core orbitals, transformed to the AO basis. Returns a list of the 1-RDM (nao x nao matrix) and the 2-RDM (nao x nao x nao x nao array). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.make_rdm12}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.make_rdm12}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A spin-restricted CASCI or CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}); its \code{fcisolver}, \code{ncas}, \code{nelecas} and \code{ncore} are used. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Matrix (nao x nmo) of spin-restricted MO coefficients used to transform the density matrices to the AO basis; \code{NULL} uses \code{casscf$mo_coeff}. UHF-type (alpha/beta) coefficients are not allowed. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ci CI vector of the active space passed to the FCI solver's \code{$make_rdm12()}; \code{NULL} uses \code{casscf$ci}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$make_rdm12} for direct access to the Python object.
#' @noMd
#' @export
mcscf_make_rdm12 <- function(casscf, mo_coeff = NULL, ci = NULL) {
  .pyscf_call("pyscf.mcscf", "make_rdm12", .supplied_args())
}

#' Alpha and beta one-particle density matrices in AO representation (\code{pyscf.mcscf.make_rdm1s})
#'
#' Alpha and beta one-particle density matrices in AO representation R interface to the Python object \code{pyscf.mcscf.make_rdm1s}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.make_rdm1s} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object (spin-restricted or UHF-based) after a calculation; its alpha and beta one-particle density matrices in the AO basis are returned as a list of two matrices. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Orbital coefficients (a matrix, or for UHF-based objects a list of two matrices); \code{NULL} uses \code{casscf$mo_coeff}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ci Active-space CI vector; \code{NULL} uses \code{casscf$ci}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.make_rdm1s} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Alpha and beta one-particle density matrices in AO representation
#'
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$make_rdm1s} for direct access to the Python object.
#' @noMd
#' @export
mcscf_make_rdm1s <- function(casscf, mo_coeff = NULL, ci = NULL, ...) {
  .pyscf_call("pyscf.mcscf", "make_rdm1s", .supplied_args())
}

#' Computes the one-particle spin density matrix of the active space from the spin-traced... (\code{pyscf.mcscf.make_spin_casdm1})
#'
#' Computes the one-particle spin density matrix of the active space from the spin-traced active-space 1- and 2-RDMs (Eq. 3 of DOI 10.1002/qua.22320). Returns an ncas x ncas matrix. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.make_spin_casdm1}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.make_spin_casdm1}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{spin} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casdm1 Matrix (ncas x ncas). Spin-traced one-particle density matrix of the active space, as returned by the FCI solver's \code{$make_rdm12()}. [Reconstructed based on pyscf source code, tested to work.]
#' @param casdm2 Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density matrix of the active space, as returned by the FCI solver's \code{$make_rdm12()}. [Reconstructed based on pyscf source code, tested to work.]
#' @param spin Numeric. Total spin quantum number S of the state. If \code{NULL}, it is computed from <S^2> (\code{\link{mcscf_get_spin_square}}) as sqrt(<S^2> + 1/4) - 1/2. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param nelec Numeric. Total number of active electrons. If \code{NULL}, it is computed as the trace of \code{casdm1}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$make_spin_casdm1} for direct access to the Python object.
#' @noMd
#' @export
mcscf_make_spin_casdm1 <- function(casdm1, casdm2, spin = NULL, nelec = NULL) {
  .pyscf_call("pyscf.mcscf", "make_spin_casdm1", .supplied_args(),
              int_args = c("spin"))
}

#' The overlap between the CASSCF optimized orbitals and the canonical HF orbitals (\code{pyscf.mcscf.map2hf})
#'
#' The overlap between the CASSCF optimized orbitals and the canonical HF orbitals. R interface to the Python object \code{pyscf.mcscf.map2hf}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.map2hf} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object after a calculation; its \code{mo_coeff} is compared with \code{mf_mo}. Returns an integer matrix of 0-based index pairs (CAS orbital, reference orbital) whose overlap exceeds \code{tol} in absolute value. [Reconstructed based on pyscf source code, tested to work.]
#' @param mf_mo Reference orbital coefficient matrix (AOs in rows) to compare with; \code{NULL} uses the orbitals of the SCF object of \code{casscf} (\code{casscf$`_scf`$mo_coeff}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param base Integer, 0 or 1: index origin of the orbital pairs written to the log (at \code{verbose} 4 or higher); the returned matrix is always 0-based. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1L}.
#' @param tol PySCF default: \code{0.4}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.map2hf} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The overlap between the CASSCF optimized orbitals and the canonical HF orbitals.
#'
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$map2hf} for direct access to the Python object.
#' @noMd
#' @export
mcscf_map2hf <- function(casscf, mf_mo = NULL, base = 1L, tol = 0.4) {
  .pyscf_call("pyscf.mcscf", "map2hf", .supplied_args(),
              int_args = c("base"))
}

#' Second-order (Newton) solver for a CASSCF object (\code{pyscf.mcscf.newton})
#'
#' Returns a copy of a CASSCF object that uses the second-order (Newton) CASSCF algorithm (calls \code{mc$newton()}); all attributes of \code{mc} are copied, except that \code{max_cycle_micro} is set to 10, and a state-averaged CASSCF stays state-averaged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.newton}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.newton}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc A CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}), possibly state-averaged; its attributes are copied into the returned second-order CASSCF object. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$newton} for direct access to the Python object.
#' @noMd
#' @export
mcscf_newton <- function(mc) {
  .pyscf_call("pyscf.mcscf", "newton", .supplied_args())
}

#' Project the given initial guess to the current CASSCF problem giving using a sequence... (\code{pyscf.mcscf.project_init_guess})
#'
#' Project the given initial guess to the current CASSCF problem giving using a sequence of SVDs on orthogonal orbital subspaces. R interface to the Python object \code{pyscf.mcscf.project_init_guess}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.project_init_guess} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param mo_init ndarray or list of ndarray. Initial guess orbitals which are not orthonormal for the current molecule.  When the casscf is UHF-CASSCF, mo_init needs to be a list of two ndarrays, for alpha and beta orbitals. Cannot have linear dependencies (i.e., you cannot give more orbitals than the basis of casscf$mol has). Must have at least ncore+ncas columns with active orbitals last, even if use_hf_core=TRUE. If incomplete, additional virtual orbitals will be constructed and appended automatically.
#' @param prev_mol an instance of \code{Mole}. If given, the initial guess orbitals are associated to the basis of prev_mol. Otherwise, the orbitals are presumed to be in the basis of casscf$mol. Beware linear dependencies if you are projecting from a LARGER basis to a SMALLER one. PySCF default: \code{NULL}.
#' @param priority 'active', 'core', nested idx arrays, or mask array. If arrays are 3d, UHF-CASSCF must be used; arrays can always be 2d. Specifies the order in which groups of orbitals are projected. Orbitals orthogonalized earlier are deformed less than those orthogonalized later. 'core' means core, then active, then virtual; 'active' means active, then core, then virtual, and the Gram-Schmidt process is generated by [[0],[1],[2],...] or numpy$eye (nmo). Missing orbitals are presumed virtual. Defaults to 'active' if you are projecting from the same basis set (prev_mol is NULL or has the same basis functions) and 'core' otherwise. PySCF default: \code{NULL}.
#' @param use_hf_core logical. If TRUE, the core orbitals of mo_init are swapped out with HF orbitals chosen by maximum overlap. Defaults to TRUE if you are projecting from a different basis and FALSE if you are projecting from a different geometry. PySCF default: \code{NULL}.
#' @return New orthonormal initial guess orbitals
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.project_init_guess} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project the given initial guess to the current CASSCF problem
#' giving using a sequence of SVDs on orthogonal orbital subspaces.
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#'     mo_init : ndarray or list of ndarray
#'         Initial guess orbitals which are not orthonormal for the
#'         current molecule.  When the casscf is UHF-CASSCF, mo_init
#'         needs to be a list of two ndarrays, for alpha and beta
#'         orbitals. Cannot have linear dependencies (i.e., you cannot
#'         give more orbitals than the basis of casscf$mol has). Must
#'         have at least ncore+ncas columns with active orbitals last,
#'         even if use_hf_core=TRUE. If incomplete, additional virtual
#'         orbitals will be constructed and appended automatically.
#'
#' Kwargs:
#'     prev_mol : an instance of Mole
#'         If given, the initial guess orbitals are associated to the
#'         basis of prev_mol. Otherwise, the orbitals are presumed to
#'         be in the basis of casscf$mol. Beware linear dependencies if
#'         you are projecting from a LARGER basis to a SMALLER one.
#'
#'     priority : 'active', 'core', nested idx arrays, or mask array
#'         If arrays are 3d, UHF-CASSCF must be used; arrays can always
#'         be 2d. Specifies the order in which groups of orbitals are
#'         projected. Orbitals orthogonalized earlier are deformed less
#'         than those orthogonalized later. 'core' means core, then
#'         active, then virtual; 'active' means active, then core, then
#'         virtual, and the Gram-Schmidt process is generated by
#'         [[0],[1],[2],...] or numpy$eye (nmo). Missing orbitals are
#'         presumed virtual. Defaults to 'active' if you are projecting
#'         from the same basis set (prev_mol is NULL or has the same
#'         basis functions) and 'core' otherwise.
#'
#'     use_hf_core : logical
#'         If TRUE, the core orbitals of mo_init are swapped out with
#'         HF orbitals chosen by maximum overlap. Defaults to TRUE
#'         if you are projecting from a different basis and FALSE if
#'         you are projecting from a different geometry.
#'
#' Returns:
#'     New orthonormal initial guess orbitals
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$project_init_guess} for direct access to the Python object.
#' @noMd
#' @export
mcscf_project_init_guess <- function(casscf, mo_init, prev_mol = NULL,
                                     priority = NULL, use_hf_core = NULL) {
  .pyscf_call("pyscf.mcscf", "project_init_guess", .supplied_args())
}

#' Project the given initial guess to the current CASSCF problem (\code{pyscf.mcscf.project_init_guess_old})
#'
#' Project the given initial guess to the current CASSCF problem.  The projected initial guess has two parts.  The core orbitals are directly taken from the Hartree-Fock orbitals, and the active orbitals are projected from the given initial guess. R interface to the Python object \code{pyscf.mcscf.project_init_guess_old}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.project_init_guess_old} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param init_mo ndarray or list of ndarray. Initial guess orbitals which are not orth-normal for the current molecule.  When the casscf is UHF-CASSCF, the init_mo needs to be a list of two ndarrays, for alpha and beta orbitals
#' @param prev_mol an instance of \code{Mole}. If given, the initial guess orbitals are associated to the geometry and basis of prev_mol.  Otherwise, the orbitals are based of the geometry and basis of casscf$mol. PySCF default: \code{NULL}.
#' @return New orthogonal initial guess orbitals with the core taken from Hartree-Fock orbitals and projected active space from original initial guess orbitals
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.project_init_guess_old} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Project the given initial guess to the current CASSCF problem.  The
#' projected initial guess has two parts.  The core orbitals are directly
#' taken from the Hartree-Fock orbitals, and the active orbitals are
#' projected from the given initial guess.
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#'     init_mo : ndarray or list of ndarray
#'         Initial guess orbitals which are not orth-normal for the current
#'         molecule.  When the casscf is UHF-CASSCF, the init_mo needs to be
#'         a list of two ndarrays, for alpha and beta orbitals
#'
#' Kwargs:
#'     prev_mol : an instance of Mole
#'         If given, the initial guess orbitals are associated to the geometry
#'         and basis of prev_mol.  Otherwise, the orbitals are based of
#'         the geometry and basis of casscf$mol
#'
#' Returns:
#'     New orthogonal initial guess orbitals with the core taken from
#'     Hartree-Fock orbitals and projected active space from original initial
#'     guess orbitals
#'
#' Examples:
#'
#'     > numpy <- reticulate::import("numpy")
#'     > library(RPySCF)
#'     > mol <- gto_Mole()
#'     > mol$build(atom = "H 0 0 0; F 0 0 0.8", basis = "ccpvdz", verbose = 0L)
#'     > mf <- scf_RHF(mol)
#'     > mf$scf()
#'     > mc <- mcscf_CASSCF(mf, 6L, 6L)
#'     > mo <- mcscf_sort_mo(mc, mf$mo_coeff, c(3L, 4L, 5L, 6L, 8L, 9L))
#'     > cat(sprintf("E(0.8) = \%.12f", mc$kernel(mo)[[1]]), "\\n", sep = "")
#'     > init_mo <- mc$mo_coeff
#'     > for (b in numpy$arange(1.0, 3.0, 0.2)) \{
#'     +   mol$atom <- list(list("H", c(0L, 0L, 0L)), list("F", list(0L, 0L, b)))
#'     +   mol$build(0L, 0L)
#'     +   mf <- scf_RHF(mol)
#'     +   mf$scf()
#'     +   mc <- mcscf_CASSCF(mf, 6L, 6L)
#'     +   mo <- mcscf_project_init_guess(mc, init_mo)
#'     +   cat(sprintf("E(\%2.1f) = \%.12f", b, mc$kernel(mo)[[1]]), "\\n", sep = "")
#'     +   init_mo <- mc$mo_coeff
#'     + \}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$project_init_guess_old} for direct access to the Python object.
#' @noMd
#' @export
mcscf_project_init_guess_old <- function(casscf, init_mo, prev_mol = NULL) {
  .pyscf_call("pyscf.mcscf", "project_init_guess_old", .supplied_args())
}

#' Obsolete (\code{pyscf.mcscf.select_mo_by_irrep})
#'
#' Obsolete: in PySCF 2.15.0 this function always stops with an error saying that it has been replaced by \code{\link{mcscf_caslst_by_irrep}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.select_mo_by_irrep}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.select_mo_by_irrep}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASCI or CASSCF object. Not used: the function stops with an error before using any argument. [Reconstructed based on pyscf source code, tested to work.]
#' @param cas_occ_num Not used: the function stops with an error before using any argument; see \code{\link{mcscf_caslst_by_irrep}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo Not used: the function stops with an error before using any argument. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param base Not used: the function stops with an error before using any argument. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$select_mo_by_irrep} for direct access to the Python object.
#' @noMd
#' @export
mcscf_select_mo_by_irrep <- function(casscf, cas_occ_num, mo = NULL,
                                     base = 1L) {
  .pyscf_call("pyscf.mcscf", "select_mo_by_irrep", .supplied_args(),
              int_args = c("base"))
}

#' Pick orbitals for CAS space (\code{pyscf.mcscf.sort_mo})
#'
#' Pick orbitals for CAS space R interface to the Python object \code{pyscf.mcscf.sort_mo}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.sort_mo} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param mo_coeff ndarray or a list of ndarray. Orbitals for CASSCF initial guess.  In the UHF-CASSCF, it's a list of two orbitals, for alpha and beta spin.
#' @param caslst list of int or nested list of int. A list of orbital indices to represent the CAS space.  In the UHF-CASSCF, it's consist of two lists, for alpha and beta spin.
#' @param base int. 0-based (C-style) or 1-based (Fortran-style) caslst. PySCF default: \code{1L}.
#' @return An reoreded mo_coeff, which put the orbitals given by caslst in the CAS space
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.sort_mo} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Pick orbitals for CAS space
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#'     mo_coeff : ndarray or a list of ndarray
#'         Orbitals for CASSCF initial guess.  In the UHF-CASSCF, it's a list
#'         of two orbitals, for alpha and beta spin.
#'     caslst : list of int or nested list of int
#'         A list of orbital indices to represent the CAS space.  In the UHF-CASSCF,
#'         it's consist of two lists, for alpha and beta spin.
#'
#' Kwargs:
#'     base : int
#'         0-based (C-style) or 1-based (Fortran-style) caslst
#'
#' Returns:
#'     An reoreded mo_coeff, which put the orbitals given by caslst in the CAS space
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "ccpvdz", verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > mf$scf()
#' > mc <- mcscf_CASSCF(mf, 4L, 4L)
#' > cas_list <- c(5L, 6L, 8L, 9L)  # pi orbitals
#' > mo <- mc$sort_mo(cas_list)
#' > mc$kernel(mo)[[1]]
#' -109.007378939813691
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$sort_mo} for direct access to the Python object.
#' @noMd
#' @export
mcscf_sort_mo <- function(casscf, mo_coeff, caslst, base = 1L) {
  .pyscf_call("pyscf.mcscf", "sort_mo", .supplied_args(),
              int_args = c("base"))
}

#' Given number of active orbitals for each irrep, construct the mo initial guess for CASSCF (\code{pyscf.mcscf.sort_mo_by_irrep})
#'
#' Given number of active orbitals for each irrep, construct the mo initial guess for CASSCF R interface to the Python object \code{pyscf.mcscf.sort_mo_by_irrep}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.sort_mo_by_irrep} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf an \code{CASSCF} or \code{CASCI} object
#' @param mo_coeff Orbital coefficient matrix (AOs in rows, e.g. \code{mf$mo_coeff}) of a molecule built with \code{symmetry = TRUE}; the irrep of each column is determined from the orbitals. Returns the same columns reordered as core, active (chosen by irrep), virtual. [Reconstructed based on pyscf source code, tested to work.]
#' @param cas_irrep_nocc list or dict. Number of active orbitals for each irrep.  It can be a dict, eg \{'A1': 2, 'B2': 4\} to indicate the active space size based on irrep names, or \{0: 2, 3: 4\} for irrep Id,  or a list [2, 0, 0, 4] (identical to \{0: 2, 3: 4\}) in which the list index is served as the irrep Id.
#' @param cas_irrep_ncore list or dict. Number of closed shells for each irrep.  It can be a dict, eg \{'A1': 6, 'B2': 4\} to indicate the closed shells based on irrep names, or \{0: 6, 3: 4\} for irrep Id,  or a list [6, 0, 0, 4] (identical to \{0: 6, 3: 4\}) in which the list index is served as the irrep Id.  If cas_irrep_ncore is not given, the program will generate a guess based on the lowest \code{CASCI$ncore} orbitals. PySCF default: \code{NULL}.
#' @param s ndarray. overlap matrix. PySCF default: \code{NULL}.
#' @return sorted orbitals, ordered as [c,..,c,a,..,a,v,..,v]
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.sort_mo_by_irrep} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Given number of active orbitals for each irrep, construct the mo initial
#' guess for CASSCF
#'
#' Args:
#'     casscf : an CASSCF or CASCI object
#'
#'     cas_irrep_nocc : list or dict
#'         Number of active orbitals for each irrep.  It can be a dict, eg
#'         \{'A1': 2, 'B2': 4\} to indicate the active space size based on
#'         irrep names, or \{0: 2, 3: 4\} for irrep Id,  or a list [2, 0, 0, 4]
#'         (identical to \{0: 2, 3: 4\}) in which the list index is served as
#'         the irrep Id.
#'
#' Kwargs:
#'     cas_irrep_ncore : list or dict
#'         Number of closed shells for each irrep.  It can be a dict, eg
#'         \{'A1': 6, 'B2': 4\} to indicate the closed shells based on
#'         irrep names, or \{0: 6, 3: 4\} for irrep Id,  or a list [6, 0, 0, 4]
#'         (identical to \{0: 6, 3: 4\}) in which the list index is served as
#'         the irrep Id.  If cas_irrep_ncore is not given, the program
#'         will generate a guess based on the lowest CASCI$ncore
#'         orbitals.
#'     s : ndarray
#'         overlap matrix
#'
#' Returns:
#'     sorted orbitals, ordered as [c,..,c,a,..,a,v,..,v]
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "ccpvtz", symmetry = TRUE, verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > mf$kernel()
#' > mc <- mcscf_CASSCF(mf, 12L, 4L)
#' > mo <- mc$sort_mo_by_irrep(list(E1gx = 4L, E1gy = 4L, E1ux = 2L, E1uy = 2L))
#' > # Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, reticulate::py_dict(c(2L, 3L, 6L, 7L), c(4L, 4L, 2L, 2L)))
#' > # Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, c(0L, 0L, 4L, 4L, 0L, 0L, 2L, 2L))
#' > mc$kernel(mo)[[1]]
#' -108.162863845084
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$sort_mo_by_irrep} for direct access to the Python object.
#' @noMd
#' @export
mcscf_sort_mo_by_irrep <- function(casscf, mo_coeff, cas_irrep_nocc,
                                   cas_irrep_ncore = NULL, s = NULL) {
  .pyscf_call("pyscf.mcscf", "sort_mo_by_irrep", .supplied_args())
}

#' Spin square of the UHF-CASSCF wavefunction (\code{pyscf.mcscf.spin_square})
#'
#' Spin square of the UHF-CASSCF wavefunction R interface to the Python object \code{pyscf.mcscf.spin_square}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.spin_square} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASCI or CASSCF object after a calculation. Spin-restricted: <S^2> of the active-space CI vector alone. UHF-based (\code{\link{mcscf_UCASSCF}}, \code{\link{mcscf_UCASCI}}): core and active contributions, including the overlap of alpha and beta orbitals. Returns a list: <S^2> and the multiplicity 2S + 1. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Used only for UHF-based objects: a list of two orbital coefficient matrices (alpha, beta); \code{NULL} uses \code{casscf$mo_coeff}. Ignored for spin-restricted objects. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ci CI vector of the active space (for UHF-based objects also a list of CI vectors, one value per state is then returned); \code{NULL} uses \code{casscf$ci}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ovlp Used only for UHF-based objects: AO overlap matrix; \code{NULL} uses the overlap matrix of the SCF object (\code{casscf$`_scf`$get_ovlp()}). Ignored for spin-restricted objects. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return A list of two floats.  The first is the expectation value of S^2. The second is the corresponding 2S+1
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.spin_square} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Spin square of the UHF-CASSCF wavefunction
#'
#' Returns:
#'     A list of two floats.  The first is the expectation value of S^2.
#'     The second is the corresponding 2S+1
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "O 0 0 0; O 0 0 1", basis = "sto-3g", spin = 2L, verbose = 0L)
#' > mf <- scf_UHF(mol)
#' > res <- mf$scf()
#' > mc <- mcscf_CASSCF(mf, 4L, 6L)
#' > res <- mc$kernel()
#' > ss <- mcscf_spin_square(mc)
#' > cat(sprintf("S^2 = \%.7f, 2S+1 = \%.7f\\n", ss[[1]], ss[[2]]))
#' S^2 = 3.9831589, 2S+1 = 4.1149284
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$spin_square} for direct access to the Python object.
#' @noMd
#' @export
mcscf_spin_square <- function(casscf, mo_coeff = NULL, ci = NULL, ovlp = NULL) {
  .pyscf_call("pyscf.mcscf", "spin_square", .supplied_args())
}

#' State average over the energy (\code{pyscf.mcscf.state_average})
#'
#' State average over the energy.  The energy functional is E = w1<psi1|H|psi1> + w2<psi2|H|psi2> + ... R interface to the Python object \code{pyscf.mcscf.state_average}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.state_average} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object. A new state-averaged object is returned and \code{casscf} itself is not modified (\code{\link{mcscf_state_average_}} modifies it in place). [Taken from pyscf help prose]
#' @param weights PySCF default: \code{c(0.5, 0.5)}.
#' @param wfnsym Symmetry of the states to average (irrep name such as \code{"Ag"} or irrep ID), for a molecule with symmetry; it becomes \code{wfnsym} of the state-average FCI solver. \code{NULL} keeps the \code{wfnsym} of \code{casscf$fcisolver}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.state_average} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' State average over the energy.  The energy functional is
#' E = w1<psi1|H|psi1> + w2<psi2|H|psi2> + ...
#'
#' Note we may need change the FCI solver to
#'
#' mc$fcisolver = fci_solver(mol, FALSE)
#'
#' before calling state_average_(mc), to mix the singlet and triplet states
#'
#' MRH, 04/08/2019: Instead of turning casscf$`_finalize` into an instance attribute
#' that points to the previous casscf object, I'm going to make a whole new child class.
#' This will have the added benefit of making state_average and state_average_
#' actually behave differently for the first time (until now they *both* modified the
#' casscf object inplace). I'm also going to assign the weights argument as a member
#' of the mc child class because an accurate second-order CASSCF algorithm for state-averaged
#' calculations requires that the gradient and Hessian be computed for CI vectors of each root
#' individually and then multiplied by that root's weight. The second derivatives computed
#' by newton_casscf.py need to be extended to state-averaged calculations in order to be
#' used as intermediates for calculations of the gradient of a single root in the context
#' of the SA-CASSCF method; see: Mol. Phys. 99, 103 (2001).
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$state_average} for direct access to the Python object.
#' @noMd
#' @export
mcscf_state_average <- function(casscf, weights = NULL, wfnsym = NULL) {
  .pyscf_call("pyscf.mcscf", "state_average", .supplied_args())
}

#' Inplace version of state_average (\code{pyscf.mcscf.state_average_})
#'
#' Inplace version of state_average R interface to the Python object \code{pyscf.mcscf.state_average_}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.state_average_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object; it is changed in place into the state-averaged object, which is also returned (\code{\link{mcscf_state_average}} returns a new object instead). [Reconstructed based on pyscf source code, tested to work.]
#' @param weights PySCF default: \code{c(0.5, 0.5)}.
#' @param wfnsym Symmetry of the states to average (irrep name such as \code{"Ag"} or irrep ID), for a molecule with symmetry; it becomes \code{wfnsym} of the state-average FCI solver. \code{NULL} keeps the \code{wfnsym} of \code{casscf$fcisolver}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.state_average_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Inplace version of state_average
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$state_average_} for direct access to the Python object.
#' @noMd
#' @export
mcscf_state_average_ <- function(casscf, weights = NULL, wfnsym = NULL) {
  .pyscf_call("pyscf.mcscf", "state_average_", .supplied_args())
}

#' State-average CASSCF over multiple FCI solvers (\code{pyscf.mcscf.state_average_mix})
#'
#' State-average CASSCF over multiple FCI solvers. R interface to the Python object \code{pyscf.mcscf.state_average_mix}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.state_average_mix} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object. A new object averaging over the states of all solvers in \code{fcisolvers} is returned; \code{casscf} itself is not modified. [Reconstructed based on pyscf source code, tested to work.]
#' @param fcisolvers List of FCI solver objects (e.g. from \code{\link{fci_solver}}), for example with different \code{spin} or \code{wfnsym}; each contributes \code{nroots} states, in list order. The total number of states must equal \code{length(weights)}, otherwise an error is raised. [Reconstructed based on pyscf source code, tested to work.]
#' @param weights PySCF default: \code{c(0.5, 0.5)}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.state_average_mix} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' State-average CASSCF over multiple FCI solvers.
#'
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$state_average_mix} for direct access to the Python object.
#' @noMd
#' @export
mcscf_state_average_mix <- function(casscf, fcisolvers, weights = NULL) {
  .pyscf_call("pyscf.mcscf", "state_average_mix", .supplied_args())
}

#' Inplace version of state_average (\code{pyscf.mcscf.state_average_mix_})
#'
#' Inplace version of state_average R interface to the Python object \code{pyscf.mcscf.state_average_mix_}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.state_average_mix_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object; it is changed in place into an object averaging over the states of all solvers in \code{fcisolvers}, which is also returned. [Reconstructed based on pyscf source code, tested to work.]
#' @param fcisolvers List of FCI solver objects (e.g. from \code{\link{fci_solver}}), for example with different \code{spin} or \code{wfnsym}; each contributes \code{nroots} states, in list order. The total number of states must equal \code{length(weights)}, otherwise an error is raised. [Reconstructed based on pyscf source code, tested to work.]
#' @param weights PySCF default: \code{c(0.5, 0.5)}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.state_average_mix_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Inplace version of state_average
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$state_average_mix_} for direct access to the Python object.
#' @noMd
#' @export
mcscf_state_average_mix_ <- function(casscf, fcisolvers, weights = NULL) {
  .pyscf_call("pyscf.mcscf", "state_average_mix_", .supplied_args())
}

#' For excited state (\code{pyscf.mcscf.state_specific_})
#'
#' For excited state R interface to the Python object \code{pyscf.mcscf.state_specific_}.
#' The same Python object is also available as \code{state_specific} (R: \code{mcscf_state_specific}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcscf.state_specific_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{state} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param casscf A CASSCF or CASCI object, modified in place and returned: its \code{fcisolver} is replaced by a solver that targets root \code{state} (0-based). If its solver is state-averaged, the state averaging is undone instead. [Reconstructed based on pyscf source code, tested to work.]
#' @param state int. PySCF default: \code{1L}.
#' @param wfnsym Symmetry of the targeted state (irrep name such as \code{"Ag"} or irrep ID), for a molecule with symmetry; set as \code{wfnsym} of the new solver. \code{NULL} keeps the solver's \code{wfnsym}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcscf.state_specific_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For excited state
#'
#' Kwargs:
#'     state : int
#'     0 for ground state; 1 for first excited state.
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$state_specific_} for direct access to the Python object.
#' @noMd
#' @export
mcscf_state_specific_ <- function(casscf, state = 1L, wfnsym = NULL) {
  .pyscf_call("pyscf.mcscf", "state_specific_", .supplied_args(),
              int_args = c("state"))
}

#' @rdname mcscf_state_specific_
#' @export
mcscf_state_specific <- function(casscf, state = 1L, wfnsym = NULL) {
  .pyscf_call("pyscf.mcscf", "state_specific", .supplied_args(),
              int_args = c("state"))
}

#' Mixin class that turns an FCI solver into a state-averaged solver (\code{pyscf.mcscf.StateAverageFCISolver})
#'
#' Mixin class that turns an FCI solver into a state-averaged solver: \code{$kernel()} solves for \code{length(weights)} roots, stores their energies in \code{$e_states} and returns the weighted average energy, and the density-matrix methods return weighted averages. It is normally combined with an FCI solver class by \code{\link{mcscf_state_average}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageFCISolver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageFCISolver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{fcibase}, \code{weights}, \code{wfnsym} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageFCISolver(fcibase, weights, wfnsym)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param fcibase An FCI solver object, e.g. \code{mc$fcisolver} of a CASCI/CASSCF object or one from \code{\link{fci_solver}}; its attributes are copied into the new object. [Reconstructed based on pyscf source code, tested to work.]
#' @param weights Numeric vector of state weights; its length sets the number of roots (\code{$nroots}) and the energies and density matrices are averaged with these weights. [Reconstructed based on pyscf source code, tested to work.]
#' @param wfnsym Target wave-function symmetry (irrep name or integer irrep ID) assigned to \code{$wfnsym}; \code{NULL} keeps the value of \code{fcibase}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageFCISolver} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.addons.StateAverageFCISolver} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$approx_kernel}, \code{$dump_flags}, \code{$kernel}, \code{$make_rdm1}, \code{$make_rdm12}, \code{$make_rdm12s}, \code{$make_rdm1s}, \code{$states_make_rdm1}, \code{$states_make_rdm12}, \code{$states_make_rdm12s}, \code{$states_make_rdm1s}, \code{$states_trans_rdm12}, \code{$trans_rdm12}, \code{$undo_state_average} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$approx_kernel(h1, h2, norb, nelec, ci0 = NULL, ...)}}{Solves the CI problem approximately for all \code{nroots} states (falling back to \code{$kernel()}) and returns a list of the weight-averaged energy and the list of CI vectors; \code{e_states} is not updated.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$kernel(h1, h2, norb, nelec, ci0 = NULL, ...)}}{Solves the CI problem for all \code{nroots} states of the underlying FCI solver, stores the state energies in \code{$e_states} and returns a list of the weight-averaged energy and the list of CI vectors (one matrix per state).}
#'   \item{\code{$make_rdm1(ci0, norb, nelec, ...)}}{Returns the state-averaged (weighted) spin-traced one-particle density matrix of the active space, a ncas x ncas matrix.}
#'   \item{\code{$make_rdm12(ci0, norb, nelec, ...)}}{Returns a list of the state-averaged (weighted) spin-traced one-particle (matrix) and two-particle (4-d array) density matrices of the active space.}
#'   \item{\code{$make_rdm12s(ci0, norb, nelec, ...)}}{Returns a list of the state-averaged spin-separated density matrices: a 2 x n x n array (alpha, beta) of one-particle and a 3 x n x n x n x n array (aa, ab, bb) of two-particle density matrices.}
#'   \item{\code{$make_rdm1s(ci0, norb, nelec, ...)}}{Returns a list of the state-averaged (weighted) alpha and beta one-particle density matrices of the active space.}
#'   \item{\code{$states_make_rdm1(ci0, norb, nelec, ...)}}{Returns a list with the spin-traced one-particle density matrix (ncas x ncas matrix) of each state.}
#'   \item{\code{$states_make_rdm12(ci0, norb, nelec, ...)}}{Returns a list of two lists, the spin-traced one-particle density matrices (matrices) and two-particle density matrices (4-d arrays) of each state.}
#'   \item{\code{$states_make_rdm12s(ci0, norb, nelec, ...)}}{Returns the spin-separated density matrices of each state as a nested list, list(list(alpha, beta), list(aa, ab, bb)), where each element is a list with one matrix or 4-d array per state.}
#'   \item{\code{$states_make_rdm1s(ci0, norb, nelec, ...)}}{Returns a list of two lists, the alpha and the beta one-particle density matrices of each state.}
#'   \item{\code{$states_trans_rdm12(ci1, ci0, norb, nelec, ...)}}{Returns a list of two lists with the spin-traced one- and two-particle transition density matrices between the paired states \code{ci1[[i]]} and \code{ci0[[i]]}.}
#'   \item{\code{$trans_rdm12(ci1, ci0, norb, nelec, ...)}}{Returns a list of the weight-averaged spin-traced one-particle (matrix) and two-particle (4-d array) transition density matrices between the paired states of \code{ci1} and \code{ci0}.}
#'   \item{\code{$undo_state_average()}}{Returns a copy of the solver as an object of the original FCI solver class, without the \code{weights}, \code{e_states} attributes; the solver itself is unchanged.}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageFCISolver} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageFCISolver <- function(fcibase, weights, wfnsym, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageFCISolver", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Mixin class for state-averaged CASCI/CASSCF objects (\code{pyscf.mcscf.StateAverageMCSCF})
#'
#' Mixin class for state-averaged CASCI/CASSCF objects: copies the attributes of \code{my_mc}, sets the state-averaged FCI solver and provides \code{$weights}, \code{$e_states}, \code{$e_average} and \code{$undo_state_average()}. It is normally created by \code{\link{mcscf_state_average}} or \code{\link{mcscf_state_average_mix}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageMCSCF}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageMCSCF}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{my_mc}, \code{fcisolver} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageMCSCF(my_mc, fcisolver)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param my_mc A CASCI or CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}) whose attributes are copied into the new object. [Reconstructed based on pyscf source code, tested to work.]
#' @param fcisolver A state-averaged FCI solver (an object of class \code{\link{mcscf_StateAverageFCISolver}} or \code{\link{mcscf_StateAverageMixFCISolver}}) assigned to \code{$fcisolver}; \code{$weights} and \code{$e_states} are taken from it. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageMCSCF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.addons.StateAverageMCSCF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$NACs}, \code{$nac_method}, \code{$nuc_grad_method}, \code{$undo_state_average} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$Gradients(state = NULL)}}{Creates a state-averaged CASSCF gradient object; its \code{$kernel(state = )} returns the gradient of the 0-based root \code{state} as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$NACs()}}{Returns a non-adiabatic coupling object (\code{NonAdiabaticCouplings} of \code{pyscf.nac.sacasscf}) for a state-averaged CASSCF object; for state-averaged CASCI and other methods without NAC support it raises an error.}
#'   \item{\code{$nac_method()}}{Returns a non-adiabatic coupling object (\code{NonAdiabaticCouplings} of \code{pyscf.nac.sacasscf}) for a state-averaged CASSCF object; for state-averaged CASCI and other methods without NAC support it raises an error.}
#'   \item{\code{$nuc_grad_method(state = NULL)}}{Returns a state-averaged CASSCF gradient object; its \code{$kernel(state = )} returns the gradient of the 0-based root \code{state} as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$undo_state_average()}}{Returns a copy of the state-averaged object as an object of the original class (e.g. \code{\link{mcscf_CASSCF}}) whose FCI solver is reverted with its \code{$undo_state_average()}; the object itself is unchanged.}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageMCSCF} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageMCSCF <- function(my_mc, fcisolver, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageMCSCF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Marker (tag) class that defines no attributes or methods of its own (\code{pyscf.mcscf.StateAverageMCSCFSolver})
#'
#' Marker (tag) class that defines no attributes or methods of its own; only a \code{$Gradients()} method is attached to it when PySCF's state-averaged CASSCF gradient module (\code{pyscf.grad.sacasscf}) is loaded. PySCF uses it to recognise state-averaged MCSCF objects (e.g. in gradients and in \code{\link{mcscf_newton}}); it is not used for calculations on its own. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageMCSCFSolver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageMCSCFSolver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageMCSCFSolver()$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageMCSCFSolver} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.addons.StateAverageMCSCFSolver} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$Gradients(...)}}{Creates a state-averaged CASSCF gradient object; its \code{$kernel(state = )} returns the gradient of the 0-based root \code{state} as a matrix with one row per atom (Hartree/Bohr).}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageMCSCFSolver} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageMCSCFSolver <- function(...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageMCSCFSolver", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' State-averaged solver built from several FCI solvers (e.g (\code{pyscf.mcscf.StateAverageMixFCISolver})
#'
#' State-averaged solver built from several FCI solvers (e.g. for different spin or symmetry states): \code{$kernel()} runs each solver for its own \code{nroots}, collects all state energies in \code{$e_states} and returns the weighted average energy. It is normally created by \code{\link{mcscf_state_average_mix}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageMixFCISolver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageMixFCISolver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{fcisolvers}, \code{weights} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageMixFCISolver(fcisolvers, weights)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param fcisolvers List of FCI solver objects (e.g. from \code{\link{fci_solver}}), each with its own \code{nroots}; the attributes of the first solver are copied into the new object. [Reconstructed based on pyscf source code, tested to work.]
#' @param weights Numeric vector of state weights, one per state in the order of the solvers and their roots; its length sets \code{$nroots}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageMixFCISolver} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.addons.StateAverageMixFCISolver} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$approx_kernel}, \code{$dump_flags}, \code{$kernel}, \code{$make_rdm1}, \code{$make_rdm12}, \code{$make_rdm12s}, \code{$make_rdm1s}, \code{$states_make_rdm1}, \code{$states_make_rdm12}, \code{$states_make_rdm12s}, \code{$states_make_rdm1s}, \code{$states_trans_rdm12}, \code{$trans_rdm12}, \code{$undo_state_average} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$approx_kernel(h1, h2, norb, nelec, ci0 = NULL, ...)}}{Solves the CI problem approximately with every solver in \code{fcisolvers} (falling back to \code{$kernel()}) and returns a list of the weight-averaged energy and the list of CI vectors.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$kernel(h1, h2, norb, nelec, ci0 = NULL, verbose = 0L, ...)}}{Solves the CI problem with every solver in \code{fcisolvers} (each with its own spin), sets \code{$e_states} and \code{$converged}, and returns a list of the weight-averaged energy and the list of CI vectors.}
#'   \item{\code{$make_rdm1(ci0, norb, nelec, link_index = NULL, ...)}}{Returns the state-averaged (weighted) spin-traced one-particle density matrix of the active space, a ncas x ncas matrix.}
#'   \item{\code{$make_rdm12(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of the state-averaged (weighted) spin-traced one-particle (matrix) and two-particle (4-d array) density matrices of the active space.}
#'   \item{\code{$make_rdm12s(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of the state-averaged spin-separated density matrices: a 2 x n x n array (alpha, beta) of one-particle and a 3 x n x n x n x n array (aa, ab, bb) of two-particle density matrices.}
#'   \item{\code{$make_rdm1s(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of the state-averaged (weighted) alpha and beta one-particle density matrices of the active space.}
#'   \item{\code{$states_make_rdm1(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list with the spin-traced one-particle density matrix (ncas x ncas matrix) of each state, using each solver's electron count.}
#'   \item{\code{$states_make_rdm12(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of two lists, the spin-traced one-particle density matrices (matrices) and two-particle density matrices (4-d arrays) of each state.}
#'   \item{\code{$states_make_rdm12s(ci0, norb, nelec, link_index = NULL, ...)}}{Returns the spin-separated density matrices of each state as a nested list, list(list(alpha, beta), list(aa, ab, bb)), where each element is a list with one matrix or 4-d array per state.}
#'   \item{\code{$states_make_rdm1s(ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of two lists, the alpha and the beta one-particle density matrices of each state (each solver with its own spin).}
#'   \item{\code{$states_trans_rdm12(ci1, ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of two lists with the spin-traced one- and two-particle transition density matrices between the paired states \code{ci1[[i]]} and \code{ci0[[i]]}.}
#'   \item{\code{$trans_rdm12(ci1, ci0, norb, nelec, link_index = NULL, ...)}}{Returns a list of the weight-averaged spin-traced one-particle (matrix) and two-particle (4-d array) transition density matrices between the paired states of \code{ci1} and \code{ci0}.}
#'   \item{\code{$undo_state_average()}}{Returns a copy of the solver as an object of the original FCI solver class, without the \code{weights}, \code{e_states} and \code{fcisolvers} attributes; the solver itself is unchanged.}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageMixFCISolver} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageMixFCISolver <- function(fcisolvers, weights, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageMixFCISolver", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Container that marks an argument as having one entry per FCI solver (\code{pyscf.mcscf.StateAverageMixFCISolver_solver_args})
#'
#' Container that marks an argument as having one entry per FCI solver; used internally by \code{\link{mcscf_StateAverageMixFCISolver}} to hand each solver its own entry. Indexing returns the entry, or \code{NULL} if the wrapped data is \code{NULL}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageMixFCISolver_solver_args}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageMixFCISolver_solver_args}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{data} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageMixFCISolver_solver_args(data)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param data A list with one entry per FCI solver, or \code{NULL}. A vector of length > 1 also works, but a single value must be wrapped in \code{list()}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageMixFCISolver_solver_args} object.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageMixFCISolver_solver_args} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageMixFCISolver_solver_args <- function(data, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageMixFCISolver_solver_args", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Container that marks an argument as having one entry per electronic state (e.g (\code{pyscf.mcscf.StateAverageMixFCISolver_state_args})
#'
#' Container that marks an argument as having one entry per electronic state (e.g. CI vectors); used internally by \code{\link{mcscf_StateAverageMixFCISolver}} to hand each solver the entries of its states. Indexing returns the entry, or \code{NULL} if the wrapped data is \code{NULL}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateAverageMixFCISolver_state_args}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateAverageMixFCISolver_state_args}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{data} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateAverageMixFCISolver_state_args(data)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param data A list with one entry per state, e.g. CI vectors, or \code{NULL}. A vector of length > 1 also works, but a single value must be wrapped in \code{list()}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateAverageMixFCISolver_state_args} object.
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateAverageMixFCISolver_state_args} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateAverageMixFCISolver_state_args <- function(data, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateAverageMixFCISolver_state_args", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Mixin class that turns an FCI solver into a state-specific solver (\code{pyscf.mcscf.StateSpecificFCISolver})
#'
#' Mixin class that turns an FCI solver into a state-specific solver: \code{$kernel()} solves for \code{state + 1} roots and returns the energy and CI vector of root \code{state} only. It is normally combined with an FCI solver class by \code{\link{mcscf_state_specific_}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.StateSpecificFCISolver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.StateSpecificFCISolver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{fcibase}, \code{state}, \code{wfnsym} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$StateSpecificFCISolver(fcibase, state, wfnsym)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param fcibase An FCI solver object, e.g. \code{mc$fcisolver} of a CASCI/CASSCF object or one from \code{\link{fci_solver}}; its attributes are copied into the new object. [Reconstructed based on pyscf source code, tested to work.]
#' @param state Integer. 0-based index of the target root (0 = ground state); the solver computes \code{state + 1} roots. [Taken from pyscf help prose]
#' @param wfnsym Target wave-function symmetry (irrep name or integer irrep ID) assigned to \code{$wfnsym}; \code{NULL} keeps the value of \code{fcibase}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.addons.StateSpecificFCISolver} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.addons.StateSpecificFCISolver} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$approx_kernel}, \code{$kernel}, \code{$undo_state_specific} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$approx_kernel(h1, h2, norb, nelec, ci0 = NULL, ...)}}{Solves the CI problem approximately for \code{nroots} roots (starting from the CI vectors kept from the previous call) and returns a list of the energy and CI vector of the target state \code{state} (0-based).}
#'   \item{\code{$kernel(h1, h2, norb, nelec, ci0 = NULL, ...)}}{Solves the CI problem for \code{nroots} roots (starting from the CI vectors kept in \code{$_civec}, which it updates) and returns a list of the energy and CI vector of the target state \code{state} (0-based).}
#'   \item{\code{$undo_state_specific()}}{Returns a copy of the solver as an object of the original FCI solver class, without the stored CI vectors \code{_civec}; the solver itself is unchanged.}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$StateSpecificFCISolver} for direct access to the Python object.
#' @noMd
#' @export
mcscf_StateSpecificFCISolver <- function(fcibase, state, wfnsym, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "StateSpecificFCISolver", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Unrestricted CASCI (\code{pyscf.mcscf.UCASCI})
#'
#' Creates a spin-unrestricted complete active space configuration interaction (UCASCI) object based on UHF orbitals, with a UHF FCI solver; run it with \code{$kernel()}. Density fitting and point-group symmetry are not used. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.UCASCI}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.UCASCI}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{ncore} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$UCASCI(mf_or_mol, ncas, nelecas, ncore)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.ucasci.UCASCI} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.ucasci.UCASCI} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$fix_spin}, \code{$fix_spin_}, \code{$get_fock}, \code{$get_hcore}, \code{$nuc_grad_method}, \code{$sfx2c1e}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$Gradients}, \code{$kernel}, \code{$spin_square}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$Gradients(...)}}{Non-relativistic UHF-CASCI gradients}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints the natural alpha and beta occupations and orbitals of the active space, the overlaps with the UHF orbitals and the largest CI coefficients (verbose >= 4), and returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASCI PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci0 = NULL)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci0 = NULL)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff = NULL, ci0 = NULL)}}{Runs the UCASCI calculation (same as \code{$kernel()}), storing the results in the object, and returns its result list (total energy, active-space energy, CI vector, ...).}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(...)}}{Not available for UCASCI objects; always raises a \code{NotImplementedError}.}
#'   \item{\code{$fix_spin_(...)}}{Not available for UCASCI objects; always raises a \code{NotImplementedError}.}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian for UHF-CASCI or UHF-CASSCF}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the core Hamiltonian of the mean-field object twice, as a list of two identical AO matrices (alpha, beta).}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL)}}{UHF-CASCI solver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$nuc_grad_method()}}{Returns a new nuclear-gradient object for this method; its \code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$spin_square(fcivec = NULL, mo_coeff = NULL, ovlp = NULL)}}{Spin square of the UHF-CASSCF wavefunction}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{0}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$UCASCI} for direct access to the Python object.
#' @noMd
#' @export
mcscf_UCASCI <- function(mf_or_mol, ncas, nelecas, ncore = NULL, ...) {
  obj <- .pyscf_call("pyscf.mcscf", "UCASCI", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore"))
  .pyscf_set(obj, list(...))
}

#' Unrestricted CASSCF (\code{pyscf.mcscf.UCASSCF})
#'
#' Creates a spin-unrestricted complete active space self-consistent field (UCASSCF) object based on UHF orbitals; run it with \code{$kernel()}. Density fitting is not used. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcscf.UCASSCF}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcscf.UCASSCF}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf_or_mol}, \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcscf")$UCASSCF(mf_or_mol, ncas, nelecas, ncore, frozen)$set(...)}.
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol SCF object or Mole object. SCF or Mole to define the problem size.
#' @param ncas int. Number of active orbitals.
#' @param nelecas int or a pair of int. Number of electrons in active space.
#' @param ncore int. Number of doubly occupied core orbitals. If not presented, this parameter can be automatically determined. PySCF default: \code{NULL}.
#' @param frozen Orbitals excluded from the orbital optimization: an integer n freezes the lowest n orbitals; an integer vector of length > 1 or a list gives the 0-based indices of the frozen orbitals (give a single index i as \code{list(i)}, because a single number is read as n). \code{NULL} freezes nothing. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcscf.umc1step.UCASSCF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.mcscf.umc1step.UCASSCF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$analyze}, \code{$approx_cas_integral}, \code{$casci}, \code{$density_fit}, \code{$dump_flags}, \code{$energy_nuc}, \code{$fix_spin}, \code{$fix_spin_}, \code{$gen_g_hop}, \code{$get_fock}, \code{$get_hcore}, \code{$kernel}, \code{$max_stepsize_scheduler}, \code{$mc1step}, \code{$mc2step}, \code{$micro_cycle_scheduler}, \code{$nuc_grad_method}, \code{$pack_uniq_var}, \code{$rotate_orb_cc}, \code{$sfx2c1e}, \code{$uniq_var_indices}, \code{$unpack_uniq_var}, \code{$update_casdm}, \code{$update_jk_in_ah}, \code{$update_rotate_matrix}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$spin_square}, \code{$state_average_mix}, \code{$state_average_mix_} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(mo_coeff = NULL, ci = NULL, verbose = NULL, large_ci_tol = 0.1, with_meta_lowdin = TRUE, ...)}}{Prints the natural alpha and beta occupations and orbitals of the active space, the overlaps with the UHF orbitals and the largest CI coefficients (verbose >= 4), and returns a list of the alpha and beta AO density matrices.}
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$approx_cas_integral(mo, u, eris)}}{Returns a list of the core energy change, the alpha and beta active-space one-electron integrals and the (aa|aa), (aa|bb), (bb|bb) two-electron integrals, to first order in the orbital rotation \code{u}.}
#'   \item{\code{$as_scanner()}}{Generating a scanner for CASSCF PES}
#'   \item{\code{$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L, with_meta_lowdin = TRUE, stav_dm1 = FALSE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$canonicalize_(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = NULL, with_meta_lowdin = TRUE)}}{Canonicalized CASCI/CASSCF orbitals of effective Fock matrix and update CI coefficients accordingly}
#'   \item{\code{$cas_natorb(mo_coeff = NULL, ci0 = NULL)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$cas_natorb_(mo_coeff = NULL, ci0 = NULL)}}{Transform active orbitals to natural orbitals, and update the CI wfn accordingly}
#'   \item{\code{$casci(mo_coeff, ci0 = NULL, eris = NULL, verbose = NULL, envs = NULL)}}{Solves the UCASCI problem for the orbitals \code{mo_coeff} (list of alpha and beta matrices; the CI step of the UCASSCF iterations) and returns a list of total energy, active-space energy and CI vector without storing them.}
#'   \item{\code{$check_sanity()}}{Check input of class/object attributes, check whether a class method is overwritten}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the MCSCF object and save it to the specified chkfile}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fix_spin(...)}}{Not available for UCASSCF objects; always raises a \code{NotImplementedError}.}
#'   \item{\code{$fix_spin_(...)}}{Not available for UCASSCF objects; always raises a \code{NotImplementedError}.}
#'   \item{\code{$gen_g_hop(...)}}{Returns a list of the orbital gradient (alpha and beta rotations in one vector), a gradient-update function, a Hessian-vector-product function and the diagonal of the orbital Hessian.}
#'   \item{\code{$get_fock(mo_coeff = NULL, ci = NULL, eris = NULL, casdm1 = NULL, verbose = NULL)}}{Returns the effective one-electron Fock matrix (AO basis) from the core orbitals and the active-space density matrix of \code{ci} or \code{casdm1}; it fails for \code{\link{mcscf_UCASCI}} and \code{\link{mcscf_UCASSCF}} objects.}
#'   \item{\code{$get_h1cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{An alias of get_h1eff method}
#'   \item{\code{$get_h1eff(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian for UHF-CASCI or UHF-CASSCF}
#'   \item{\code{$get_h2cas(mo_coeff = NULL)}}{An alias of get_h2eff method}
#'   \item{\code{$get_h2eff(mo_coeff = NULL)}}{Compute the active space two-particle Hamiltonian}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the core Hamiltonian of the mean-field object twice, as a list of two identical AO matrices (alpha, beta).}
#'   \item{\code{$get_jk(mol, dm, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)}}{CAS space one-electron hamiltonian}
#'   \item{\code{$kernel(mo_coeff = NULL, ci0 = NULL, callback = NULL, kern_ = <function>)}}{Runs the UCASSCF optimization, stores \code{e_tot}, \code{e_cas}, \code{ci}, \code{mo_coeff} and \code{converged}, and returns a list of total energy, active-space energy, CI vector and alpha/beta orbital coefficients.}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm1s(mo_coeff = NULL, ci = NULL, ncas = NULL, nelecas = NULL, ncore = NULL, ...)}}{One-particle density matrices for alpha and beta spin on AO basis}
#'   \item{\code{$max_stepsize_scheduler(envs)}}{Returns the maximum orbital step for the next macro iteration (\code{max_stepsize} times 0.3 if \code{envs$de} is not negative, else the geometric mean with the previous step) and stores it in \code{$_max_stepsize}.}
#'   \item{\code{$mc1step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Same as \code{$kernel()}: runs the one-step UCASSCF optimization and returns the list of total energy, active-space energy, CI vector and alpha and beta orbital coefficients.}
#'   \item{\code{$mc2step(mo_coeff = NULL, ci0 = NULL, callback = NULL)}}{Runs the UCASSCF optimization with the two-step algorithm (alternating CI and orbital optimizations), stores the results in the object and returns the same four-element list as \code{$kernel()}.}
#'   \item{\code{$micro_cycle_scheduler(envs)}}{Returns the number of micro iterations for the next macro iteration, which is always \code{max_cycle_micro}.}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the independent orbital-rotation parameters of \code{mat} (a list of alpha and beta nmo x nmo matrices) as one vector, alpha parameters first.}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$rotate_mo(mo, u, log = NULL)}}{Rotate orbitals with the given unitary matrix}
#'   \item{\code{$rotate_orb_cc(mo, fcivec, fcasdm1, fcasdm2, eris, x0_guess = NULL, conv_tol_grad = 0.0001, max_stepsize = NULL, verbose = NULL)}}{Returns a Python generator (step with \code{reticulate::iter_next()}) of orbital-rotation micro iterations yielding the rotation matrix (list of two for UCASSCF), gradient, Hessian-call count and step; \code{fcivec}, \code{fcasdm1}, \code{fcasdm2} are functions.}
#'   \item{\code{$sfx2c1e()}}{Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$solve_approx_ci(h1, h2, ci0, ecore, e_cas)}}{Solve CI eigenvalue/response problem approximately}
#'   \item{\code{$sort_mo(caslst, mo_coeff = NULL, base = 1L)}}{Pick orbitals for CAS space}
#'   \item{\code{$spin_square(fcivec = NULL, mo_coeff = NULL, ovlp = NULL)}}{Spin square of the UHF-CASSCF wavefunction}
#'   \item{\code{$state_average(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_(weights = c(0.5, 0.5), wfnsym = NULL)}}{State average over the energy}
#'   \item{\code{$state_average_mix(fcisolvers = NULL, weights = c(0.5, 0.5))}}{State-average CASSCF over multiple FCI solvers}
#'   \item{\code{$state_average_mix_(fcisolvers = NULL, weights = c(0.5, 0.5))}}{Inplace version of state_average}
#'   \item{\code{$state_specific_(state = 1L)}}{For excited state}
#'   \item{\code{$uniq_var_indices(nmo, ncore, ncas, frozen)}}{Returns an nmo x nmo logical matrix marking the independent orbital rotations of one spin (active-core, virtual-core and virtual-active), excluding \code{frozen} orbitals; raises an error if \code{internal_rotation} is \code{TRUE}.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns a 2 x nmo x nmo array of the antisymmetric alpha and beta rotation matrices built from the parameter vector \code{v} (inverse of \code{$pack_uniq_var()}).}
#'   \item{\code{$update_casdm(mo, u, fcivec, e_cas, eris)}}{Updates the CI vector approximately for the orbital rotation \code{u} (list of two matrices) and returns a list of the new spin-separated one- and two-particle density matrices (lists), the CI gradient and the new CI vector.}
#'   \item{\code{$update_jk_in_ah(mo, r, casdm1s, eris)}}{Returns a list of the active-row (two ncas x nmo matrices) and core-row (two ncore x (nmo - ncore) matrices) J/K contributions of the alpha and beta rotations \code{r} to the orbital Hessian-vector product.}
#'   \item{\code{$update_rotate_matrix(dx, u0 = 1L)}}{Returns a list of the alpha and beta orthogonal rotation matrices, \code{u0} times the matrix exponential of the antisymmetric matrices unpacked from the parameter vector \code{dx}.}
#'   \item{\code{$x2c()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#'   \item{\code{$x2c1e()}}{Same as \code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns it (modified in place).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{ncas}}{int. Active space size. (Installed default: \code{4}.)}
#'   \item{\code{nelecas}}{tuple of int. Active (nelec_alpha, nelec_beta).}
#'   \item{\code{natorb}}{bool. Whether to transform natural orbitals in active space. Note: when CASCI/CASSCF are combined with DMRG solver or selected CI solver, enabling this parameter may slightly change the total energy. FALSE by default. (Installed default: \code{FALSE}.)}
#'   \item{\code{canonicalization}}{bool. Whether to canonicalize orbitals in core and external space against the general Fock matrix. The orbitals in active space are NOT transformed by default. To get the natural orbitals in active space, the attribute .natorb needs to be enabled. TRUE by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{sorting_mo_energy}}{bool. Whether to sort the orbitals based on the diagonal elements of the general Fock matrix.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{fcisolver}}{an instance of \code{FCISolver}. The fci module provides several FCISolver for different scenario.  Generally, fci$direct_spin1$FCISolver can be used for all RHF-CASSCF.  However, a proper FCISolver can provide better performance and better numerical stability.  One can either use \code{fci_solver} function to pick the FCISolver by the program or manually assigen the FCISolver to this attribute, e.g. See the examples in section 'PySCF documentation'.}
#'   \item{\code{ah_conv_tol}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{ah_grad_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{ah_level_shift}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{ah_lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{ah_max_cycle}}{(Installed default: \code{30}.)}
#'   \item{\code{ah_start_cycle}}{(Installed default: \code{3}.)}
#'   \item{\code{ah_start_tol}}{(Installed default: \code{2.5}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chk_ci}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{chkfile}}{Name of an HDF5 checkpoint file for the CASSCF results; \code{NULL} by default, so nothing is written. When set, \code{$kernel()} writes the molecule and the CASSCF results (groups \code{"mol"} and \code{"mcscf"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ci_response_space}}{(Installed default: \code{4}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_cas}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{NULL}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{internal_rotation}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{kf_interval}}{(Installed default: \code{4}.)}
#'   \item{\code{kf_trust_region}}{(Installed default: \code{3.0}.)}
#'   \item{\code{max_cycle_macro}}{(Installed default: \code{50}.)}
#'   \item{\code{max_cycle_micro}}{(Installed default: \code{4}.)}
#'   \item{\code{max_stepsize}}{(Installed default: \code{0.02}.)}
#'   \item{\code{with_dep4}}{(Installed default: \code{FALSE}.)}
#' }
#' @seealso \code{\link{pyscf.mcscf}} for an overview of all \code{mcscf} wrappers; \code{pyscf_import("mcscf")$UCASSCF} for direct access to the Python object.
#' @noMd
#' @export
mcscf_UCASSCF <- function(mf_or_mol, ncas, nelecas, ncore = NULL, frozen = NULL,
                          ...) {
  obj <- .pyscf_call("pyscf.mcscf", "UCASSCF", .supplied_args(dots = FALSE),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
  .pyscf_set(obj, list(...))
}
