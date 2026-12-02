# Self-consistent field methods (pyscf.scf)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module scf: Hartree-Fock and other self-consistent field methods
#'
#' \code{scf} is the Python module \code{pyscf.scf} itself. Any of its attributes is reached with \code{$} and its Python name, e.g. \code{scf$RHF(...)}. Hartree-Fock (restricted, unrestricted, restricted open-shell, generalized, relativistic) and the Kohn-Sham shortcuts, plus solvers, convergence aids and conversions for SCF objects.
#'
#' Every public function and class of \code{pyscf.scf} has an R wrapper named \code{scf_<Python name>} (55 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{scf_RHF}} and \code{\link{scf_UHF}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @format A Python module object (class \code{python.builtin.module}).
#' @usage scf
#'
#' @section SCF methods:
#' \describe{
#'   \item{\code{\link{scf_DHF}}}{Dirac-Hartree-Fock (four-component relativistic Hartree-Fock).}
#'   \item{\code{\link{scf_DKS}}}{Dirac-Kohn-Sham (four-component relativistic DFT).}
#'   \item{\code{\link{scf_GHF}}}{Generalized Hartree-Fock.}
#'   \item{\code{\link{scf_GKS}}}{Generalized Kohn-Sham.}
#'   \item{\code{\link{scf_HF}}}{Hartree-Fock: RHF or UHF chosen from the spin.}
#'   \item{\code{\link{scf_KS}}}{Kohn-Sham: RKS or UKS chosen from the spin.}
#'   \item{\code{\link{scf_RHF}}}{Restricted Hartree-Fock.}
#'   \item{\code{\link{scf_RKS}}}{Restricted Kohn-Sham.}
#'   \item{\code{\link{scf_ROHF}}}{Restricted open-shell Hartree-Fock.}
#'   \item{\code{\link{scf_ROKS}}}{Restricted open-shell Kohn-Sham.}
#'   \item{\code{\link{scf_UHF}}}{Unrestricted Hartree-Fock.}
#'   \item{\code{\link{scf_UKS}}}{Unrestricted Kohn-Sham.}
#'   \item{\code{\link{scf_X2C}}, \code{\link{scf_X2C_HF}}}{X2C Hartree-Fock.}
#' }
#'
#' @section Solvers, approximations and relativistic corrections:
#' \describe{
#'   \item{\code{\link{scf_density_fit}}}{Density-fitting (resolution of the identity) approximation for an SCF object.}
#'   \item{\code{\link{scf_fast_newton}}}{This is a wrap function which combines several operations.}
#'   \item{\code{\link{scf_newton}}}{Second-order (Newton) SCF solver.}
#'   \item{\code{\link{scf_sfx2c1e}}, \code{\link{scf_sfx2c}}}{spin-free (the scalar part) X2C with 1-electron X-matrix.}
#'   \item{\code{\link{scf_smearing}}}{Fractional occupations by Fermi or Gaussian smearing.}
#'   \item{\code{\link{scf_smearing_}}}{Fractional occupations by smearing, modifying the SCF object in place.}
#' }
#'
#' @section Convergence aids and occupation control:
#' \describe{
#'   \item{\code{\link{scf_dynamic_level_shift_}}, \code{\link{scf_dynamic_level_shift}}}{Dynamically change the level shift in each SCF cycle.}
#'   \item{\code{\link{scf_dynamic_occ_}}, \code{\link{scf_dynamic_occ}}}{Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO.}
#'   \item{\code{\link{scf_float_occ_}}, \code{\link{scf_dynamic_sz_}}, \code{\link{scf_float_occ}}}{For UHF, allowing the Sz value being changed during SCF iteration.}
#'   \item{\code{\link{scf_follow_state_}}, \code{\link{scf_follow_state}}}{Follow an electronic state by maximum overlap with given orbitals.}
#'   \item{\code{\link{scf_frac_occ_}}, \code{\link{scf_frac_occ}}}{Addons for SCF methods to assign fractional occupancy for degenerated occupied HOMOs.}
#'   \item{\code{\link{scf_mom_occ_}}, \code{\link{scf_mom_occ}}}{Use the initial maximum overlap method (IMOM) to determine orbital occupations.}
#'   \item{\code{\link{scf_remove_linear_dep_}}, \code{\link{scf_remove_linear_dep}}}{Remove linear dependencies of the basis in an SCF object.}
#' }
#'
#' @section DIIS extrapolation:
#' \describe{
#'   \item{\code{\link{scf_ADIIS}}}{Ref: JCP 132, 054109 (2010); DOI:10.1063/1.3304922.}
#'   \item{\code{\link{scf_CDIIS}}, \code{\link{scf_DIIS}}}{Direct inversion in the iterative subspace method.}
#'   \item{\code{\link{scf_EDIIS}}}{SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195.}
#' }
#'
#' @section Conversion and projection between SCF objects and bases:
#' \describe{
#'   \item{\code{\link{scf_convert_to_ghf}}}{Convert the given mean-field object to the generalized HF/KS object.}
#'   \item{\code{\link{scf_convert_to_rhf}}}{Convert the given mean-field object to the restricted HF/KS object.}
#'   \item{\code{\link{scf_convert_to_uhf}}}{Convert the given mean-field object to the unrestricted HF/KS object.}
#'   \item{\code{\link{scf_project_dm_nr2nr}}}{Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2).}
#'   \item{\code{\link{scf_project_dm_nr2r}}}{Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2).}
#'   \item{\code{\link{scf_project_dm_r2r}}}{Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2).}
#'   \item{\code{\link{scf_project_mo_nr2nr}}}{Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2).}
#'   \item{\code{\link{scf_project_mo_nr2r}}}{Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2).}
#'   \item{\code{\link{scf_project_mo_r2r}}}{Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2).}
#' }
#'
#' @section Initial guesses, orthogonalization and analysis:
#' \describe{
#'   \item{\code{\link{scf_canonical_orth_}}}{Löwdin's canonical orthogonalization.}
#'   \item{\code{\link{scf_get_ghf_orbspin}}}{Spin of each GHF orbital when the GHF orbitals are converted from RHF/UHF orbitals.}
#'   \item{\code{\link{scf_get_init_guess}}}{Generate density matrix for initial guess.}
#'   \item{\code{\link{scf_partial_cholesky_orth_}}}{Partial Cholesky orthogonalization for curing overcompleteness.}
#'   \item{\code{\link{scf_pivoted_cholesky}}}{Performs a Cholesky factorization of A with full pivoting.}
#'   \item{\code{\link{scf_spin_square}}}{Spin square and multiplicity of UHF determinant.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("scf.addons")}: \code{addons}, \code{atom_hf}, \code{chkfile}, \code{cphf}, \code{dhf}, \code{diis}, \code{dispersion}, \code{gcp}, \code{ghf}, \code{ghf_symm}, \code{hf}, \code{hf_symm}, \code{jk}, \code{rhf}, \code{rhf_symm}, \code{rohf}, \code{stability}, \code{ucphf}, \code{uhf}, \code{uhf_symm}.
#'
#' @section Constants:
#' Module-level constants, read as \code{scf$NAME}: \code{CHOLESKY_THRESHOLD}, \code{FORCE_PIVOTED_CHOLESKY}, \code{SMEARING_METHOD}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name scf
#' @aliases pyscf.scf
#' @noMd
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "6-31g", verbose = 0)
#' # Python: scf.RHF(mol).run().e_tot
#' scf$RHF(mol)$run()$e_tot
#' # wrapper with attributes, then a modifier from scf.addons
#' mf <- scf_density_fit(scf_RHF(mol, conv_tol = 1e-10))
#' mf$kernel()
NULL

#' Hartree-Fock: RHF or UHF chosen from the spin (\code{pyscf.scf.HF})
#'
#' A wrap function to create SCF class (RHF or UHF). R interface to the Python object \code{pyscf.scf.HF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.HF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$HF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return An SCF object: RHF for closed-shell molecules (\code{mol$spin == 0}), otherwise UHF.
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.hf.RHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Hartree-Fock energy, for given core hamiltonian and HF potential}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{RHF/RKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.HF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' A wrap function to create SCF class (RHF or UHF).
#'
#' SCF base class.   non-relativistic RHF.
#'
#'     Attributes:
#'         verbose : int
#'             Print level.  Default value equals to Mole$verbose
#'         max_memory : float or int
#'             Allowed memory in MB.  Default equals to Mole$max_memory
#'         chkfile : str
#'             checkpoint file to save MOs, orbital energies etc.  Writing to
#'             chkfile can be disabled if this attribute is set to NULL or FALSE.
#'         conv_tol : float
#'             converge threshold.  Default is 1e-9
#'         conv_tol_grad : float
#'             gradients converge threshold.  Default is sqrt(conv_tol)
#'         max_cycle : int
#'             max number of iterations.  If max_cycle <= 0, SCF iteration will
#'             be skipped and the kernel function will compute only the total
#'             energy based on the initial guess. Default value is 50.
#'         init_guess : str
#'             initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'             'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'             Default is 'minao'
#'         sap_basis : str or dict
#'             basis for SAP initial guess, either filename or path as str or
#'             internal format dictionary.
#'         DIIS : DIIS class
#'             The class to generate diis object.  It can be one of
#'             scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'         diis : boolean or object of DIIS class defined in scf$diis.
#'             Default is the object associated to the attribute x$DIIS.
#'             Set it to NULL/FALSE to turn off DIIS.
#'             Note if this attribute is initialized as a DIIS object, the SCF driver
#'             will use this object in the iteration. The DIIS information (vector
#'             basis and error vector) will be held inside this object. When kernel
#'             function is called again, the old states (vector basis and error
#'             vector) will be reused.
#'         diis_space : int
#'             DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'         diis_damp : float
#'             DIIS damping factor.  Default is 0.
#'         diis_start_cycle : int
#'             The step to start DIIS.  Default is 1.
#'         diis_file: 'str'
#'             File to store DIIS vectors and error vectors.
#'         level_shift : float or int
#'             Level shift (in AU) for virtual space.  Default is 0.
#'         direct_scf : bool
#'             Direct SCF is used by default.
#'         direct_scf_tol : float
#'             Direct SCF cutoff threshold.  Default is 1e-13.
#'         callback : function(envs_dict) => NULL
#'             callback function takes one dict as the argument which is
#'             generated by the builtin function locals, so that the
#'             callback function can access all local variables in the current
#'             environment.
#'         conv_check : bool
#'             An extra cycle to check convergence after SCF iterations.
#'         check_convergence : function(envs) => bool
#'             A hook for overloading convergence criteria in SCF iterations.
#'
#'     Saved results:
#'
#'         converged : bool
#'             Whether the SCF iteration converged
#'         e_tot : float
#'             Total HF energy (electronic energy plus nuclear repulsion)
#'         mo_energy :
#'             Orbital energies
#'         mo_occ
#'             Orbital occupancy
#'         mo_coeff
#'             Orbital coefficients
#'         cycles : int
#'             The number of iteration cycles performed
#'
#'     Examples:
#'
#'     > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#'     > mf <- scf_HF(mol)
#'     > mf$verbose <- 0
#'     > mf$level_shift <- 0.4
#'     > mf$scf()
#'     -1.0811707843775884
#'
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$HF} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", spin = 1, verbose = 0)
#' class(scf_HF(mol))[1]
scf_HF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "HF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted Hartree-Fock (\code{pyscf.scf.RHF})
#'
#' SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.scf.RHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.RHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$RHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A restricted Hartree-Fock object (Python class \code{pyscf.scf.hf.RHF}; \code{pyscf.scf.rohf.ROHF} if \code{mol$spin != 0}).
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.hf.RHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Hartree-Fock energy, for given core hamiltonian and HF potential}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{RHF/RKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.RHF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' SCF base class.   non-relativistic RHF.
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default equals to Mole$max_memory
#'     chkfile : str
#'         checkpoint file to save MOs, orbital energies etc.  Writing to
#'         chkfile can be disabled if this attribute is set to NULL or FALSE.
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9
#'     conv_tol_grad : float
#'         gradients converge threshold.  Default is sqrt(conv_tol)
#'     max_cycle : int
#'         max number of iterations.  If max_cycle <= 0, SCF iteration will
#'         be skipped and the kernel function will compute only the total
#'         energy based on the initial guess. Default value is 50.
#'     init_guess : str
#'         initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'         'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'         Default is 'minao'
#'     sap_basis : str or dict
#'         basis for SAP initial guess, either filename or path as str or
#'         internal format dictionary.
#'     DIIS : DIIS class
#'         The class to generate diis object.  It can be one of
#'         scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'     diis : boolean or object of DIIS class defined in scf$diis.
#'         Default is the object associated to the attribute x$DIIS.
#'         Set it to NULL/FALSE to turn off DIIS.
#'         Note if this attribute is initialized as a DIIS object, the SCF driver
#'         will use this object in the iteration. The DIIS information (vector
#'         basis and error vector) will be held inside this object. When kernel
#'         function is called again, the old states (vector basis and error
#'         vector) will be reused.
#'     diis_space : int
#'         DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'     diis_damp : float
#'         DIIS damping factor.  Default is 0.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 1.
#'     diis_file: 'str'
#'         File to store DIIS vectors and error vectors.
#'     level_shift : float or int
#'         Level shift (in AU) for virtual space.  Default is 0.
#'     direct_scf : bool
#'         Direct SCF is used by default.
#'     direct_scf_tol : float
#'         Direct SCF cutoff threshold.  Default is 1e-13.
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'     conv_check : bool
#'         An extra cycle to check convergence after SCF iterations.
#'     check_convergence : function(envs) => bool
#'         A hook for overloading convergence criteria in SCF iterations.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the SCF iteration converged
#'     e_tot : float
#'         Total HF energy (electronic energy plus nuclear repulsion)
#'     mo_energy :
#'         Orbital energies
#'     mo_occ
#'         Orbital occupancy
#'     mo_coeff
#'         Orbital coefficients
#'     cycles : int
#'         The number of iteration cycles performed
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#' > mf <- scf_HF(mol)
#' > mf$verbose <- 0
#' > mf$level_shift <- 0.4
#' > mf$scf()
#' -1.0811707843775884
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$RHF} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "6-31g*", verbose = 0)
#' mf <- scf_RHF(mol, conv_tol = 1e-10)
#' mf$kernel()
#' mf
#' mf$mo_energy[1:6]
scf_RHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "RHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Unrestricted Hartree-Fock (\code{pyscf.scf.UHF})
#'
#' SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.scf.UHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.UHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$UHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return An unrestricted Hartree-Fock object (Python class \code{pyscf.scf.uhf.UHF}).
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.uhf.UHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_fock}, \code{$get_occ}, \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Coulomb (J) and exchange (K)}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Unrestricted Hartree-Fock potential matrix of alpha and beta spins, for the given density matrix}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Returns the alpha and beta Fock matrices as a 2 x nao x nao array; inside SCF iterations (\code{cycle >= 0} or a DIIS object) it also applies damping, DIIS extrapolation and level shift.}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Returns a 2 x nmo occupation matrix (alpha and beta rows) filling the lowest orbitals of each spin according to \code{$nelec}, and stores the HOMO-LUMO gap in \code{$scf_summary}.}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(fock, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic energy of Unrestricted Hartree-Fock}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{Stability analysis for UHF/UKS method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of UHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{number or two-element list. level shift (in Eh) for alpha and beta Fock if two-element list is given. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{init_guess_breaksym}}{int or str. Controls how spin symmetry is broken in the initial guess: - 0 to disable symmetry breaking. - 1 (default) to use the atom-block algorithm introduced in pyscf-1.7. - 'mix' to rotate the HOMO and LUMO by 45 degrees between alpha and beta spins. Builds one MINAO Fock matrix and diagonalises it to get energy-ordered MOs, then mixes: alpha HOMO -> (HOMO+LUMO)/sqrt(2), beta HOMO -> (HOMO-LUMO)/sqrt(2). Preserves molecular delocalization and gives a smoother symmetry break than mode 1. - 2 to adjust the num. electrons for spin-up and spin-down density matrices (issue #1839). (Installed default: \code{1}.)}
#'   \item{\code{CASCI}}{(Installed default: \code{NULL}.)}
#'   \item{\code{CASSCF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.UHF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' SCF base class.   non-relativistic RHF.
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default equals to Mole$max_memory
#'     chkfile : str
#'         checkpoint file to save MOs, orbital energies etc.  Writing to
#'         chkfile can be disabled if this attribute is set to NULL or FALSE.
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9
#'     conv_tol_grad : float
#'         gradients converge threshold.  Default is sqrt(conv_tol)
#'     max_cycle : int
#'         max number of iterations.  If max_cycle <= 0, SCF iteration will
#'         be skipped and the kernel function will compute only the total
#'         energy based on the initial guess. Default value is 50.
#'     init_guess : str
#'         initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'         'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'         Default is 'minao'
#'     sap_basis : str or dict
#'         basis for SAP initial guess, either filename or path as str or
#'         internal format dictionary.
#'     DIIS : DIIS class
#'         The class to generate diis object.  It can be one of
#'         scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'     diis : boolean or object of DIIS class defined in scf$diis.
#'         Default is the object associated to the attribute x$DIIS.
#'         Set it to NULL/FALSE to turn off DIIS.
#'         Note if this attribute is initialized as a DIIS object, the SCF driver
#'         will use this object in the iteration. The DIIS information (vector
#'         basis and error vector) will be held inside this object. When kernel
#'         function is called again, the old states (vector basis and error
#'         vector) will be reused.
#'     diis_space : int
#'         DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'     diis_damp : float
#'         DIIS damping factor.  Default is 0.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 1.
#'     diis_file: 'str'
#'         File to store DIIS vectors and error vectors.
#'     level_shift : float or int
#'         Level shift (in AU) for virtual space.  Default is 0.
#'     direct_scf : bool
#'         Direct SCF is used by default.
#'     direct_scf_tol : float
#'         Direct SCF cutoff threshold.  Default is 1e-13.
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'     conv_check : bool
#'         An extra cycle to check convergence after SCF iterations.
#'     check_convergence : function(envs) => bool
#'         A hook for overloading convergence criteria in SCF iterations.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the SCF iteration converged
#'     e_tot : float
#'         Total HF energy (electronic energy plus nuclear repulsion)
#'     mo_energy :
#'         Orbital energies
#'     mo_occ
#'         Orbital occupancy
#'     mo_coeff
#'         Orbital coefficients
#'     cycles : int
#'         The number of iteration cycles performed
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#' > mf <- scf_HF(mol)
#' > mf$verbose <- 0
#' > mf$level_shift <- 0.4
#' > mf$scf()
#' -1.0811707843775884
#'
#' Attributes for UHF:
#'     nelec : (int, int)
#'         If given, freeze the number of (alpha,beta) electrons to the given value.
#'     level_shift : number or two-element list
#'         level shift (in Eh) for alpha and beta Fock if two-element list is given.
#'     init_guess_breaksym : int or str
#'          Controls how spin symmetry is broken in the initial guess:
#'          - 0 to disable symmetry breaking.
#'          - 1 (default) to use the atom-block algorithm introduced in pyscf-1.7.
#'          - 'mix' to rotate the HOMO and LUMO by 45 degrees between alpha and
#'            beta spins. Builds one MINAO Fock matrix and diagonalises it to get
#'            energy-ordered MOs, then mixes: alpha HOMO -> (HOMO+LUMO)/sqrt(2),
#'            beta HOMO -> (HOMO-LUMO)/sqrt(2). Preserves molecular delocalization and
#'            gives a smoother symmetry break than mode 1.
#'          - 2 to adjust the num. electrons for spin-up and spin-down density matrices (issue #1839).
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz",
#' +     charge = 1L, spin = 1L, verbose = 0L)
#' > mf <- scf_UHF(mol)
#' > mf$kernel()
#' -75.623975516256706
#' > ss <- mf$spin_square()
#' > cat(sprintf("S^2 = \%.7f, 2S+1 = \%.7f\\n", ss[[1]], ss[[2]]))
#' S^2 = 0.7570150, 2S+1 = 2.0070027
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$UHF} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
#' mf <- scf_UHF(mol)
#' mf$kernel()
#' mf$spin_square()
scf_UHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "UHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted open-shell Hartree-Fock (\code{pyscf.scf.ROHF})
#'
#' SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.scf.ROHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.ROHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$ROHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A restricted open-shell Hartree-Fock object (Python class \code{pyscf.scf.rohf.ROHF}).
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.rohf.ROHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_elec}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Unrestricted Hartree-Fock potential matrix of alpha and beta spins, for the given density matrix}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Build fock matrix based on Roothaan's effective fock}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{ROHF gradients is the off-diagonal block [co + cv + ov], where [ cc co cv ] [ oc oo ov ] [ vc vo vv ]}
#'   \item{\code{$eig(fock, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic energy of Unrestricted Hartree-Fock}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{ROHF/ROKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{CISD}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDA}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.ROHF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' SCF base class.   non-relativistic RHF.
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default equals to Mole$max_memory
#'     chkfile : str
#'         checkpoint file to save MOs, orbital energies etc.  Writing to
#'         chkfile can be disabled if this attribute is set to NULL or FALSE.
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9
#'     conv_tol_grad : float
#'         gradients converge threshold.  Default is sqrt(conv_tol)
#'     max_cycle : int
#'         max number of iterations.  If max_cycle <= 0, SCF iteration will
#'         be skipped and the kernel function will compute only the total
#'         energy based on the initial guess. Default value is 50.
#'     init_guess : str
#'         initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'         'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'         Default is 'minao'
#'     sap_basis : str or dict
#'         basis for SAP initial guess, either filename or path as str or
#'         internal format dictionary.
#'     DIIS : DIIS class
#'         The class to generate diis object.  It can be one of
#'         scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'     diis : boolean or object of DIIS class defined in scf$diis.
#'         Default is the object associated to the attribute x$DIIS.
#'         Set it to NULL/FALSE to turn off DIIS.
#'         Note if this attribute is initialized as a DIIS object, the SCF driver
#'         will use this object in the iteration. The DIIS information (vector
#'         basis and error vector) will be held inside this object. When kernel
#'         function is called again, the old states (vector basis and error
#'         vector) will be reused.
#'     diis_space : int
#'         DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'     diis_damp : float
#'         DIIS damping factor.  Default is 0.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 1.
#'     diis_file: 'str'
#'         File to store DIIS vectors and error vectors.
#'     level_shift : float or int
#'         Level shift (in AU) for virtual space.  Default is 0.
#'     direct_scf : bool
#'         Direct SCF is used by default.
#'     direct_scf_tol : float
#'         Direct SCF cutoff threshold.  Default is 1e-13.
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'     conv_check : bool
#'         An extra cycle to check convergence after SCF iterations.
#'     check_convergence : function(envs) => bool
#'         A hook for overloading convergence criteria in SCF iterations.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the SCF iteration converged
#'     e_tot : float
#'         Total HF energy (electronic energy plus nuclear repulsion)
#'     mo_energy :
#'         Orbital energies
#'     mo_occ
#'         Orbital occupancy
#'     mo_coeff
#'         Orbital coefficients
#'     cycles : int
#'         The number of iteration cycles performed
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#' > mf <- scf_HF(mol)
#' > mf$verbose <- 0
#' > mf$level_shift <- 0.4
#' > mf$scf()
#' -1.0811707843775884
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$ROHF} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
#' scf_ROHF(mol)$kernel()
scf_ROHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "ROHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Generalized Hartree-Fock (\code{pyscf.scf.GHF})
#'
#' SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.scf.GHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.GHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$GHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A generalized Hartree-Fock object (Python class \code{pyscf.scf.ghf.GHF}).
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.ghf.GHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_occ}, \code{$energy_nuc}, \code{$stability} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Hartree-Fock potential matrix for the given density matrix}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Returns the occupation vector (1 for the \code{nelectron} lowest spin orbitals of \code{mo_energy}, 0 otherwise) and stores the HOMO-LUMO gap in \code{$scf_summary}.}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Hartree-Fock energy, for given core hamiltonian and HF potential}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit_symbol = "Debye", origin = NULL, verbose = 3L)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)}}{Runs the internal stability analysis of the GHF/GKS solution and returns the (possibly rotated) orbital coefficient matrix, or \code{list(mo, stable)} with \code{return_status = TRUE}; \code{internal} and \code{external} are ignored.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin of the GHF wavefunction}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{with_soc}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.GHF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' SCF base class.   non-relativistic RHF.
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default equals to Mole$max_memory
#'     chkfile : str
#'         checkpoint file to save MOs, orbital energies etc.  Writing to
#'         chkfile can be disabled if this attribute is set to NULL or FALSE.
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9
#'     conv_tol_grad : float
#'         gradients converge threshold.  Default is sqrt(conv_tol)
#'     max_cycle : int
#'         max number of iterations.  If max_cycle <= 0, SCF iteration will
#'         be skipped and the kernel function will compute only the total
#'         energy based on the initial guess. Default value is 50.
#'     init_guess : str
#'         initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'         'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'         Default is 'minao'
#'     sap_basis : str or dict
#'         basis for SAP initial guess, either filename or path as str or
#'         internal format dictionary.
#'     DIIS : DIIS class
#'         The class to generate diis object.  It can be one of
#'         scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'     diis : boolean or object of DIIS class defined in scf$diis.
#'         Default is the object associated to the attribute x$DIIS.
#'         Set it to NULL/FALSE to turn off DIIS.
#'         Note if this attribute is initialized as a DIIS object, the SCF driver
#'         will use this object in the iteration. The DIIS information (vector
#'         basis and error vector) will be held inside this object. When kernel
#'         function is called again, the old states (vector basis and error
#'         vector) will be reused.
#'     diis_space : int
#'         DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'     diis_damp : float
#'         DIIS damping factor.  Default is 0.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 1.
#'     diis_file: 'str'
#'         File to store DIIS vectors and error vectors.
#'     level_shift : float or int
#'         Level shift (in AU) for virtual space.  Default is 0.
#'     direct_scf : bool
#'         Direct SCF is used by default.
#'     direct_scf_tol : float
#'         Direct SCF cutoff threshold.  Default is 1e-13.
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'     conv_check : bool
#'         An extra cycle to check convergence after SCF iterations.
#'     check_convergence : function(envs) => bool
#'         A hook for overloading convergence criteria in SCF iterations.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the SCF iteration converged
#'     e_tot : float
#'         Total HF energy (electronic energy plus nuclear repulsion)
#'     mo_energy :
#'         Orbital energies
#'     mo_occ
#'         Orbital occupancy
#'     mo_coeff
#'         Orbital coefficients
#'     cycles : int
#'         The number of iteration cycles performed
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#' > mf <- scf_HF(mol)
#' > mf$verbose <- 0
#' > mf$level_shift <- 0.4
#' > mf$scf()
#' -1.0811707843775884
#'
#'
#' Attributes for GHF method
#'     GHF orbital coefficients are 2D array.  Let nao be the number of spatial
#'     AOs, mo_coeff[:nao] are the coefficients of AO with alpha spin;
#'     mo_coeff[nao:nao*2] are the coefficients of AO with beta spin.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$GHF} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
#' scf_GHF(mol)$kernel()
scf_GHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "GHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Ref: JCP 132, 054109 (2010); DOI:10.1063/1.3304922 (\code{pyscf.scf.ADIIS})
#'
#' Ref: JCP 132, 054109 (2010); DOI:10.1063/1.3304922 R interface to the Python object \code{pyscf.scf.ADIIS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.ADIIS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{dev}, \code{filename}, \code{incore} and then sets the attributes given in \code{...}, the same as \code{scf$ADIIS(dev, filename, incore)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param dev Object whose \code{verbose} and \code{stdout} settings the DIIS object takes over, normally the SCF object that will use it (e.g. from \code{\link{scf_RHF}}). With \code{NULL} the print level is 4 (INFO) and output goes to the standard output. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param filename Accepted for compatibility with the general DIIS class but not used: ADIIS keeps its density and Fock matrices in memory and writes no file. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param incore Accepted for compatibility with the general DIIS class but not used: ADIIS always keeps its density and Fock matrices in memory. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.scf.diis.ADIIS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.diis.ADIIS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$update(s, d, f, mf, h1e, vhf, ...)}}{Extrapolate vector}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{filename}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{min_space}}{(Installed default: \code{1}.)}
#'   \item{\code{space}}{(Installed default: \code{6}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.ADIIS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Ref: JCP 132, 054109 (2010); DOI:10.1063/1.3304922
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$ADIIS} for direct access to the Python object.
#' @noMd
#' @export
scf_ADIIS <- function(dev = NULL, filename = NULL, incore = FALSE, ...) {
  obj <- .pyscf_call("pyscf.scf", "ADIIS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Löwdin's canonical orthogonalization (\code{pyscf.scf.canonical_orth_})
#'
#' Löwdin's canonical orthogonalization R interface to the Python object \code{pyscf.scf.canonical_orth_}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.canonical_orth_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param S Overlap matrix of the basis functions (numeric symmetric matrix, e.g. \code{mol$intor("int1e_ovlp")} or \code{mf$get_ovlp()}). It is first scaled to unit diagonal; the returned matrix X (one row per basis function, one column per retained eigenvector) satisfies t(X) S X = identity. [Reconstructed based on pyscf source code, tested to work.]
#' @param thr Eigenvalue threshold: eigenvectors of the overlap matrix scaled to unit diagonal with eigenvalues below \code{thr} are discarded, which removes (near) linear dependencies; the result has one column per eigenvalue \code{>= thr}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-07}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.canonical_orth_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Löwdin's canonical orthogonalization
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$canonical_orth_} for direct access to the Python object.
#' @noMd
#' @export
scf_canonical_orth_ <- function(S, thr = 1e-07) {
  .pyscf_call("pyscf.scf", "canonical_orth_", .supplied_args())
}

#' Direct inversion in the iterative subspace method (\code{pyscf.scf.CDIIS})
#'
#' Direct inversion in the iterative subspace method. R interface to the Python object \code{pyscf.scf.CDIIS}.
#' The same Python object is also available as \code{DIIS} (R: \code{scf_DIIS}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.CDIIS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{filename}, \code{Corth} and then sets the attributes given in \code{...}, the same as \code{scf$CDIIS(mf, filename, Corth)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param filename Character. Name of an HDF5 file to which the DIIS vectors and error vectors are written during the SCF iterations, so that the DIIS state can be restored later with the \code{$restore()} method of a DIIS object. With \code{NULL} they are kept in memory (very large ones in a temporary file). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param Corth Matrix of orbital coefficients (AOs in rows) of an orthonormal basis, e.g. \code{mf$mo_coeff}, in which the DIIS error vector t(C) (FDS - SDF) C is formed (F Fock, D density, S overlap matrix). With \code{NULL} the error vector FDS - SDF is formed in the AO basis. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.scf.diis.CDIIS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.diis.CDIIS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_num_vec} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$get_num_vec()}}{Returns the number of DIIS vectors currently stored (the head index when \code{rollback} is set).}
#'   \item{\code{$update(s, d, f, ...)}}{Extrapolate vector}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{space}}{int. DIIS subspace size. The maximum number of the vectors to be stored. (Installed default: \code{8}.)}
#'   \item{\code{Corth}}{(Installed default: \code{NULL}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{filename}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{min_space}}{(Installed default: \code{1}.)}
#'   \item{\code{rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.CDIIS} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Direct inversion in the iterative subspace method.
#'
#' Attributes:
#'     space : int
#'         DIIS subspace size. The maximum number of the vectors to be stored.
#'     min_space
#'         The minimal size of subspace before DIIS extrapolation.
#'
#' Functions:
#'     update(x, xerr=NULL) :
#'         If xerr the error vector is given, this function will push the target
#'         vector and error vector in the DIIS subspace, and use the error vector
#'         to extrapolate the vector and return the extrapolated vector.
#'         If xerr is NULL, this function will take the difference between
#'         the current given vector and the last given vector as the error
#'         vector to extrapolate the vector.
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz")
#' > mf <- scf_RHF(mol)
#' > h <- mf$get_hcore()
#' > s <- mf$get_ovlp()
#' > res <- mf$eig(h, s)
#' > e <- res[[1]]
#' > c <- res[[2]]
#' > occ <- mf$get_occ(e, c)
#' > # DIIS without error vector
#' > adiis <- lib$diis$DIIS()
#' > for (i in 0:6) \{
#' +   dm <- mf$make_rdm1(c, occ)
#' +   f <- h + mf$get_veff(mol, dm)
#' +   if (i > 1L) \{
#' +     f <- adiis$update(f)
#' +   \}
#' +   res <- mf$eig(f, s)
#' +   e <- res[[1]]
#' +   c <- res[[2]]
#' +   cat(sprintf("E_\%d = \%.12f", i, mf$energy_tot(dm, h, mf$get_veff(mol,
#' +       dm))), "\\n", sep = "")
#' + \}
#' E_0 = -1.050329433306
#' E_1 = -1.098566175145
#' E_2 = -1.100103795287
#' E_3 = -1.100152104615
#' E_4 = -1.100153706922
#' E_5 = -1.100153764848
#' E_6 = -1.100153764878
#'
#' > # Take Hartree-Fock gradients as the error vector
#' > adiis <- lib$diis$DIIS()
#' > for (i in 0:6) \{
#' +   dm <- mf$make_rdm1(c, occ)
#' +   f <- h + mf$get_veff(mol, dm)
#' +   if (i > 1L) \{
#' +     f <- adiis$update(f, mf$get_grad(c, occ, f))
#' +   \}
#' +   res <- mf$eig(f, s)
#' +   e <- res[[1]]
#' +   c <- res[[2]]
#' +   cat(sprintf("E_\%d = \%.12f", i, mf$energy_tot(dm, h, mf$get_veff(mol,
#' +       dm))), "\\n", sep = "")
#' + \}
#' E_0 = -1.050329433306
#' E_1 = -1.098566175145
#' E_2 = -1.100103795287
#' E_3 = -1.100152104615
#' E_4 = -1.100153763813
#' E_5 = -1.100153764878
#' E_6 = -1.100153764878
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$CDIIS} for direct access to the Python object.
#' @noMd
#' @export
scf_CDIIS <- function(mf = NULL, filename = NULL, Corth = NULL, ...) {
  obj <- .pyscf_call("pyscf.scf", "CDIIS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname scf_CDIIS
#' @export
scf_DIIS <- function(mf = NULL, filename = NULL, Corth = NULL, ...) {
  obj <- .pyscf_call("pyscf.scf", "DIIS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Convert the given mean-field object to the generalized HF/KS object (\code{pyscf.scf.convert_to_ghf})
#'
#' Convert the given mean-field object to the generalized HF/KS object R interface to the Python object \code{pyscf.scf.convert_to_ghf}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.convert_to_ghf} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf SCF object
#' @param out An existing GHF (or GKS) object (e.g. from \code{\link{scf_GHF}}) to fill instead of creating a new one: the attributes of \code{mf} are copied into it, its orbitals are set to the converted orbitals of \code{mf}, and this same object is returned. An object of another type raises an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param remove_df bool. Whether to convert the DF-SCF object to the normal SCF object. This conversion is not applied by default. PySCF default: \code{FALSE}.
#' @return An generalized SCF object
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.convert_to_ghf} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the given mean-field object to the generalized HF/KS object
#'
#' Note this conversion only changes the class of the mean-field object.
#' The total energy and wave-function are the same as them in the input
#' mf object. If mf is an second order SCF (SOSCF) object, the SOSCF layer
#' will be discarded. Its underlying SCF object mf$`_scf` will be converted.
#'
#' Args:
#'     mf : SCF object
#'
#' Kwargs
#'     remove_df : bool
#'         Whether to convert the DF-SCF object to the normal SCF object.
#'         This conversion is not applied by default.
#'
#' Returns:
#'     An generalized SCF object
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$convert_to_ghf} for direct access to the Python object.
#' @noMd
#' @export
scf_convert_to_ghf <- function(mf, out = NULL, remove_df = FALSE) {
  .pyscf_call("pyscf.scf", "convert_to_ghf", .supplied_args())
}

#' Convert the given mean-field object to the restricted HF/KS object (\code{pyscf.scf.convert_to_rhf})
#'
#' Convert the given mean-field object to the restricted HF/KS object R interface to the Python object \code{pyscf.scf.convert_to_rhf}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.convert_to_rhf} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf SCF object
#' @param out An existing RHF, ROHF, RKS or ROKS object (e.g. from \code{\link{scf_RHF}}) to fill instead of creating a new one: the attributes of \code{mf} are copied into it, its orbitals are set to the converted orbitals of \code{mf}, and this same object is returned. An object of another type raises an error. A GHF object \code{mf} raises an error also when \code{out} is given. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param remove_df bool. Whether to convert the DF-SCF object to the normal SCF object. This conversion is not applied by default. PySCF default: \code{FALSE}.
#' @return A restricted SCF object
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.convert_to_rhf} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the given mean-field object to the restricted HF/KS object
#'
#' Note this conversion only changes the class of the mean-field object.
#' The total energy and wave-function are the same as them in the input
#' mf object. If mf is an second order SCF (SOSCF) object, the SOSCF layer
#' will be discarded. Its underlying SCF object mf$`_scf` will be converted.
#'
#' Args:
#'     mf : SCF object
#'
#' Kwargs
#'     remove_df : bool
#'         Whether to convert the DF-SCF object to the normal SCF object.
#'         This conversion is not applied by default.
#'
#' Returns:
#'     A restricted SCF object
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$convert_to_rhf} for direct access to the Python object.
#' @noMd
#' @export
scf_convert_to_rhf <- function(mf, out = NULL, remove_df = FALSE) {
  .pyscf_call("pyscf.scf", "convert_to_rhf", .supplied_args())
}

#' Convert the given mean-field object to the unrestricted HF/KS object (\code{pyscf.scf.convert_to_uhf})
#'
#' Convert the given mean-field object to the unrestricted HF/KS object R interface to the Python object \code{pyscf.scf.convert_to_uhf}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.convert_to_uhf} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf SCF object
#' @param out An existing UHF (or UKS) object (e.g. from \code{\link{scf_UHF}}) to fill instead of creating a new one: the attributes of \code{mf} are copied into it, its orbitals are set to the converted orbitals of \code{mf}, and this same object is returned. An object of another type raises an error. A GHF object \code{mf} raises an error also when \code{out} is given. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param remove_df bool. Whether to convert the DF-SCF object to the normal SCF object. This conversion is not applied by default. PySCF default: \code{FALSE}.
#' @return An unrestricted SCF object
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.convert_to_uhf} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the given mean-field object to the unrestricted HF/KS object
#'
#' Note this conversion only changes the class of the mean-field object.
#' The total energy and wave-function are the same as them in the input
#' mf object. If mf is an second order SCF (SOSCF) object, the SOSCF layer
#' will be discarded. Its underlying SCF object mf$`_scf` will be converted.
#'
#' Args:
#'     mf : SCF object
#'
#' Kwargs
#'     remove_df : bool
#'         Whether to convert the DF-SCF object to the normal SCF object.
#'         This conversion is not applied by default.
#'
#' Returns:
#'     An unrestricted SCF object
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$convert_to_uhf} for direct access to the Python object.
#' @noMd
#' @export
scf_convert_to_uhf <- function(mf, out = NULL, remove_df = FALSE) {
  .pyscf_call("pyscf.scf", "convert_to_uhf", .supplied_args())
}

#' Density-fitting (resolution of the identity) approximation for an SCF object (\code{pyscf.scf.density_fit})
#'
#' Returns a copy of the SCF object \code{mf} whose Coulomb (J) and exchange (K) matrices are computed with density-fitting integrals; same as \code{mf$density_fit()}. Run the returned object with \code{$kernel()}. [Taken from pyscf help prose] R interface to the Python object \code{pyscf.scf.density_fit}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.density_fit}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param auxbasis Auxiliary basis set, in the same format as \code{mol$basis} (a basis name such as \code{"weigend"} or a named list). If NULL, a suitable auxiliary basis is chosen from the AO basis (and, for DFT, the functional). [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @param with_df An existing density-fitting object to use for the integrals; if NULL, a new one is created for \code{mf$mol} with \code{auxbasis}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param only_dfj Logical. If TRUE, density fitting is used for the Coulomb (J) matrix only and the exchange (K) matrix is computed without approximation (like RIJONX in ORCA). [Taken from pyscf help prose]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$density_fit} for direct access to the Python object.
#' @noMd
#' @export
scf_density_fit <- function(mf, auxbasis = NULL, with_df = NULL,
                            only_dfj = FALSE) {
  .pyscf_call("pyscf.scf", "density_fit", .supplied_args())
}

#' Dirac-Hartree-Fock (four-component relativistic Hartree-Fock) (\code{pyscf.scf.DHF})
#'
#' SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.scf.DHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.DHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$DHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.scf.dhf.DHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.dhf.DHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the four-component Dirac core Hamiltonian (large- and small-component blocks) of \code{mol} (default: the molecule of the object) as a complex matrix of dimension 2 * \code{mol$nao_2c()}.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the four-component overlap matrix of \code{mol} as a complex block-diagonal matrix of dimension 2 * \code{mol$nao_2c()}: spinor overlap (large component) and kinetic metric divided by twice the squared speed of light (small component).}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Dirac-Coulomb}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Dirac-Hartree-Fock energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)}}{DHF/DKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{with_ssss}}{bool or string, for Dirac-Hartree-Fock only. If FALSE, ignore small component integrals (SS|SS).  Default is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{with_gaunt}}{bool, for Dirac-Hartree-Fock only. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{with_breit}}{bool, for Dirac-Hartree-Fock only. Gaunt + gauge term.  Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{screening}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{ssss_approx}}{(Installed default: \code{"Visscher"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.DHF} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' SCF base class.   non-relativistic RHF.
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB.  Default equals to Mole$max_memory
#'     chkfile : str
#'         checkpoint file to save MOs, orbital energies etc.  Writing to
#'         chkfile can be disabled if this attribute is set to NULL or FALSE.
#'     conv_tol : float
#'         converge threshold.  Default is 1e-9
#'     conv_tol_grad : float
#'         gradients converge threshold.  Default is sqrt(conv_tol)
#'     max_cycle : int
#'         max number of iterations.  If max_cycle <= 0, SCF iteration will
#'         be skipped and the kernel function will compute only the total
#'         energy based on the initial guess. Default value is 50.
#'     init_guess : str
#'         initial guess method.  It can be one of 'minao', 'atom', 'huckel',
#'         'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#'         Default is 'minao'
#'     sap_basis : str or dict
#'         basis for SAP initial guess, either filename or path as str or
#'         internal format dictionary.
#'     DIIS : DIIS class
#'         The class to generate diis object.  It can be one of
#'         scf_CDIIS, scf_ADIIS, scf_EDIIS.
#'     diis : boolean or object of DIIS class defined in scf$diis.
#'         Default is the object associated to the attribute x$DIIS.
#'         Set it to NULL/FALSE to turn off DIIS.
#'         Note if this attribute is initialized as a DIIS object, the SCF driver
#'         will use this object in the iteration. The DIIS information (vector
#'         basis and error vector) will be held inside this object. When kernel
#'         function is called again, the old states (vector basis and error
#'         vector) will be reused.
#'     diis_space : int
#'         DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
#'     diis_damp : float
#'         DIIS damping factor.  Default is 0.
#'     diis_start_cycle : int
#'         The step to start DIIS.  Default is 1.
#'     diis_file: 'str'
#'         File to store DIIS vectors and error vectors.
#'     level_shift : float or int
#'         Level shift (in AU) for virtual space.  Default is 0.
#'     direct_scf : bool
#'         Direct SCF is used by default.
#'     direct_scf_tol : float
#'         Direct SCF cutoff threshold.  Default is 1e-13.
#'     callback : function(envs_dict) => NULL
#'         callback function takes one dict as the argument which is
#'         generated by the builtin function locals, so that the
#'         callback function can access all local variables in the current
#'         environment.
#'     conv_check : bool
#'         An extra cycle to check convergence after SCF iterations.
#'     check_convergence : function(envs) => bool
#'         A hook for overloading convergence criteria in SCF iterations.
#'
#' Saved results:
#'
#'     converged : bool
#'         Whether the SCF iteration converged
#'     e_tot : float
#'         Total HF energy (electronic energy plus nuclear repulsion)
#'     mo_energy :
#'         Orbital energies
#'     mo_occ
#'         Orbital occupancy
#'     mo_coeff
#'         Orbital coefficients
#'     cycles : int
#'         The number of iteration cycles performed
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
#' > mf <- scf_HF(mol)
#' > mf$verbose <- 0
#' > mf$level_shift <- 0.4
#' > mf$scf()
#' -1.0811707843775884
#'
#' Attributes for Dirac-Hartree-Fock
#'     with_ssss : bool or string, for Dirac-Hartree-Fock only
#'         If FALSE, ignore small component integrals (SS|SS).  Default is TRUE.
#'     with_gaunt : bool, for Dirac-Hartree-Fock only
#'         Default is FALSE.
#'     with_breit : bool, for Dirac-Hartree-Fock only
#'         Gaunt + gauge term.  Default is FALSE.
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", verbose = 0L)
#' > mf <- scf_RHF(mol)
#' > e0 <- mf$scf()
#' > mf <- scf_DHF(mol)
#' > e1 <- mf$scf()
#' > cat(sprintf("Relativistic effects = \%.12f", e1 - e0), "\\n", sep = "")
#' Relativistic effects = -0.000008854205
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$DHF} for direct access to the Python object.
#' @noMd
#' @export
scf_DHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "DHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Dirac-Kohn-Sham (four-component relativistic DFT) (\code{pyscf.scf.DKS})
#'
#' Creates a Dirac-Kohn-Sham (four-component relativistic DFT) object for the molecule \code{mol}; it calls \code{\link{dft_DKS}} and so returns a \code{\link{dft_UDKS}} object, or a \code{\link{dft_RDKS}} object for closed-shell molecules when the optional zquatev library is available. Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.DKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.DKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$DKS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.dks.DKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.dks.DKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the four-component Dirac core Hamiltonian (large- and small-component blocks) of \code{mol} (default: the molecule of the object) as a complex matrix of dimension 2 * \code{mol$nao_2c()}.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the four-component overlap matrix of \code{mol} as a complex block-diagonal matrix of dimension 2 * \code{mol$nao_2c()}: spinor overlap (large component) and kinetic metric divided by twice the squared speed of light (small component).}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)}}{DHF/DKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{CasidaTDDFT}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{check_convergence}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file to which \code{$kernel()} writes the molecule (group \code{"mol"}) and the SCF results (group \code{"scf"}: \code{e_tot}, \code{mo_energy}, \code{mo_occ}, \code{mo_coeff}). By default a new temporary file in PySCF's temporary directory; \code{NULL} writes nothing. The results can be read back with \code{pyscf_import("scf.chkfile")$load(chkfile, "scf")}, or used as the initial guess of another calculation with \code{init_guess = "chkfile"}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_check}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{8}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{direct_scf}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{(Installed default: \code{1e-13}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{init_guess}}{(Installed default: \code{"minao"}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{screening}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{ssss_approx}}{(Installed default: \code{"Visscher"}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{with_breit}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_gaunt}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_ssss}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$DKS} for direct access to the Python object.
#' @noMd
#' @export
scf_DKS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "DKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Dynamically change the level shift in each SCF cycle (\code{pyscf.scf.dynamic_level_shift_})
#'
#' Dynamically change the level shift in each SCF cycle.  The level shift value is set to (HF energy change * factor) R interface to the Python object \code{pyscf.scf.dynamic_level_shift_}.
#' The same Python object is also available as \code{dynamic_level_shift} (R: \code{scf_dynamic_level_shift}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.dynamic_level_shift_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param factor PySCF default: \code{1.0}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.dynamic_level_shift_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Dynamically change the level shift in each SCF cycle.  The level shift
#' value is set to (HF energy change * factor)
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$dynamic_level_shift_} for direct access to the Python object.
#' @noMd
#' @export
scf_dynamic_level_shift_ <- function(mf, factor = 1.0) {
  .pyscf_call("pyscf.scf", "dynamic_level_shift_", .supplied_args())
}

#' @rdname scf_dynamic_level_shift_
#' @export
scf_dynamic_level_shift <- function(mf, factor = 1.0) {
  .pyscf_call("pyscf.scf", "dynamic_level_shift", .supplied_args())
}

#' Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO (\code{pyscf.scf.dynamic_occ_})
#'
#' Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO R interface to the Python object \code{pyscf.scf.dynamic_occ_}.
#' The same Python object is also available as \code{dynamic_occ} (R: \code{scf_dynamic_occ}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.dynamic_occ_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param tol PySCF default: \code{0.001}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.dynamic_occ_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$dynamic_occ_} for direct access to the Python object.
#' @noMd
#' @export
scf_dynamic_occ_ <- function(mf, tol = 0.001) {
  .pyscf_call("pyscf.scf", "dynamic_occ_", .supplied_args())
}

#' @rdname scf_dynamic_occ_
#' @export
scf_dynamic_occ <- function(mf, tol = 0.001) {
  .pyscf_call("pyscf.scf", "dynamic_occ", .supplied_args())
}

#' SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195 (\code{pyscf.scf.EDIIS})
#'
#' SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195 R interface to the Python object \code{pyscf.scf.EDIIS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.EDIIS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{dev}, \code{filename}, \code{incore} and then sets the attributes given in \code{...}, the same as \code{scf$EDIIS(dev, filename, incore)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param dev Object whose \code{verbose} and \code{stdout} settings the DIIS object takes over, normally the SCF object that will use it (e.g. from \code{\link{scf_RHF}}). With \code{NULL} the print level is 4 (INFO) and output goes to the standard output. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param filename Accepted for compatibility with the general DIIS class but not used: EDIIS keeps its density and Fock matrices in memory and writes no file. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param incore Accepted for compatibility with the general DIIS class but not used: EDIIS always keeps its density and Fock matrices in memory. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.scf.diis.EDIIS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.scf.diis.EDIIS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$update(s, d, f, mf, h1e, vhf, ...)}}{Extrapolate vector}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{filename}}{(Installed default: \code{NULL}.)}
#'   \item{\code{incore}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{min_space}}{(Installed default: \code{1}.)}
#'   \item{\code{space}}{(Installed default: \code{6}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.EDIIS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' SCF-EDIIS
#' Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$EDIIS} for direct access to the Python object.
#' @noMd
#' @export
scf_EDIIS <- function(dev = NULL, filename = NULL, incore = FALSE, ...) {
  obj <- .pyscf_call("pyscf.scf", "EDIIS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' This is a wrap function which combines several operations (\code{pyscf.scf.fast_newton})
#'
#' This is a wrap function which combines several operations. This function first setup the initial guess from density fitting calculation then use  for Newton solver and call Newton solver. R interface to the Python object \code{pyscf.scf.fast_newton}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.fast_newton} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Initial orbital coefficients (AOs in rows; for UHF an array of the alpha and beta matrices) for the Newton solver. Used only together with \code{mo_occ}: if either is \code{NULL}, \code{mf$mo_coeff} and \code{mf$mo_occ} are used, and if those are \code{NULL} too, the initial guess is first made by a loosely converged density-fitted SCF run. Ignored if \code{dm0} is given. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Occupation numbers of the initial orbitals \code{mo_coeff} (a vector, for UHF two rows for alpha and beta). Used only together with \code{mo_coeff}; if either is \code{NULL}, \code{mf$mo_coeff} and \code{mf$mo_occ} are used instead. Ignored if \code{dm0} is given. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dm0 Initial density matrix in the AO basis (for UHF an array of the alpha and beta matrices). If given, the initial orbitals of the Newton solver are derived from it, and \code{mo_coeff} and \code{mo_occ} are ignored. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param auxbasis Auxiliary basis set (a name, or a basis specification as for \code{mol$basis}) of the density fitting used in the approximate Newton solver and in the initial-guess SCF run. With \code{NULL} an even-tempered basis generated from the \code{"ahlrichs"} fitting basis is used. The density fitting only approximates the solver: the final energy is that of \code{mf} without density fitting. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dual_basis Basis set of a projected copy of the molecule on which the approximate (density-fitted) Newton solver evaluates the orbital Hessian, to make it cheaper. A basis name is applied to all elements; a named list (e.g. \code{list(O = "sto-3g")}) replaces, for the listed elements only, the PySCF choice (3-21G for nuclear charge up to 10, DZP for 11-12, DZ for 13-18, DZP up to 86, STO-3G above). With \code{NULL} the basis of \code{mf} is used. The final energy and orbitals are in the basis of \code{mf}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.fast_newton} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' This is a wrap function which combines several operations. This
#' function first setup the initial guess
#' from density fitting calculation then use  for
#' Newton solver and call Newton solver.
#'
#' Newton solver attributes [max_cycle_inner, max_stepsize, ah_start_tol,
#' ah_conv_tol, ah_grad_trust_region, ...] can be passed through '...'.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$fast_newton} for direct access to the Python object.
#' @noMd
#' @export
scf_fast_newton <- function(mf, mo_coeff = NULL, mo_occ = NULL, dm0 = NULL,
                            auxbasis = NULL, dual_basis = NULL, ...) {
  .pyscf_call("pyscf.scf", "fast_newton", .supplied_args())
}

#' For UHF, allowing the Sz value being changed during SCF iteration (\code{pyscf.scf.float_occ_})
#'
#' For UHF, allowing the Sz value being changed during SCF iteration. Determine occupation of alpha and beta electrons based on energy spectrum R interface to the Python object \code{pyscf.scf.float_occ_}.
#' The same Python object is also available as \code{dynamic_sz_}, \code{float_occ} (R: \code{scf_dynamic_sz_}, \code{scf_float_occ}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.float_occ_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An unrestricted SCF object (e.g. from \code{\link{scf_UHF}}); modified in place. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.float_occ_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For UHF, allowing the Sz value being changed during SCF iteration.
#' Determine occupation of alpha and beta electrons based on energy spectrum
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$float_occ_} for direct access to the Python object.
#' @noMd
#' @export
scf_float_occ_ <- function(mf) {
  .pyscf_call("pyscf.scf", "float_occ_", .supplied_args())
}

#' @rdname scf_float_occ_
#' @export
scf_dynamic_sz_ <- function(mf) {
  .pyscf_call("pyscf.scf", "dynamic_sz_", .supplied_args())
}

#' @rdname scf_float_occ_
#' @export
scf_float_occ <- function(mf) {
  .pyscf_call("pyscf.scf", "float_occ", .supplied_args())
}

#' Follow an electronic state by maximum overlap with given orbitals (\code{pyscf.scf.follow_state_})
#'
#' Modifies the SCF object \code{mf} in place so that in each iteration the occupied orbitals are those with the largest overlap with the occupied orbitals of the previous iteration (instead of the aufbau principle), and returns \code{mf}. The occupation number is 2 for \code{mol$nelectron \%/\% 2} orbitals, i.e. it is meant for restricted closed-shell calculations. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.follow_state_}.
#' The same Python object is also available as \code{follow_state} (R: \code{scf_follow_state}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.follow_state_}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param occorb Matrix of reference occupied orbital coefficients (AOs in rows) for the first SCF iteration. If NULL, the first iteration uses the default occupation of \code{mf}, and later iterations follow the occupied orbitals of the previous iteration. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$follow_state_} for direct access to the Python object.
#' @noMd
#' @export
scf_follow_state_ <- function(mf, occorb = NULL) {
  .pyscf_call("pyscf.scf", "follow_state_", .supplied_args())
}

#' @rdname scf_follow_state_
#' @export
scf_follow_state <- function(mf, occorb = NULL) {
  .pyscf_call("pyscf.scf", "follow_state", .supplied_args())
}

#' Addons for SCF methods to assign fractional occupancy for degenerated occupied HOMOs (\code{pyscf.scf.frac_occ_})
#'
#' Addons for SCF methods to assign fractional occupancy for degenerated occupied HOMOs. R interface to the Python object \code{pyscf.scf.frac_occ_}.
#' The same Python object is also available as \code{frac_occ} (R: \code{scf_frac_occ}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.frac_occ_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param tol PySCF default: \code{0.001}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.frac_occ_} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Addons for SCF methods to assign fractional occupancy for degenerated
#' occupied HOMOs.
#'
#' Examples::
#'
#'     > mf <- gto_M(atom = "O 0 0 0; O 0 0 1", verbose = 4L)$RHF()
#'     > mf <- scf_frac_occ(mf)
#'     > mf$run()
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$frac_occ_} for direct access to the Python object.
#' @noMd
#' @export
scf_frac_occ_ <- function(mf, tol = 0.001) {
  .pyscf_call("pyscf.scf", "frac_occ_", .supplied_args())
}

#' @rdname scf_frac_occ_
#' @export
scf_frac_occ <- function(mf, tol = 0.001) {
  .pyscf_call("pyscf.scf", "frac_occ", .supplied_args())
}

#' Spin of each GHF orbital when the GHF orbitals are converted from RHF/UHF orbitals (\code{pyscf.scf.get_ghf_orbspin})
#'
#' Spin of each GHF orbital when the GHF orbitals are converted from RHF/UHF orbitals R interface to the Python object \code{pyscf.scf.get_ghf_orbspin}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.get_ghf_orbspin} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mo_energy Orbital energies as a numeric array: for RHF/ROHF orbitals the 1-d array \code{mf$mo_energy} of \code{\link{scf_RHF}}/\code{\link{scf_ROHF}}, for UHF orbitals the 2-row matrix (alpha, beta) of \code{\link{scf_UHF}} (a plain R vector is sent to Python as a 1-d array). For UHF the occupied and then the virtual orbitals of both spins are ordered by energy; the result gives the spin (0 alpha, 1 beta) of each GHF orbital. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_occ Occupation numbers, in the same form as \code{mo_energy} (\code{mf$mo_occ}). Occupied orbitals (occupation > 0) come first in the result. For RHF/ROHF, each doubly occupied orbital gives an alpha-beta pair, each singly occupied one an alpha orbital whose beta partner is placed first among the virtual orbitals, and each virtual orbital an alpha-beta pair. [Reconstructed based on pyscf source code, tested to work.]
#' @param is_rhf Logical. \code{TRUE} if \code{mo_energy} and \code{mo_occ} are RHF/ROHF quantities (one set of orbitals for both spins), \code{FALSE} for UHF quantities (alpha and beta sets). With \code{NULL} this is decided from \code{mo_energy}: a 1-d array means RHF/ROHF. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.get_ghf_orbspin} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Spin of each GHF orbital when the GHF orbitals are converted from
#' RHF/UHF orbitals
#'
#' For RHF orbitals, the orbspin corresponds to first occupied orbitals then
#' unoccupied orbitals.  In the occupied orbital space, if degenerated, first
#' alpha then beta, last the (open-shell) singly occupied (alpha) orbitals. In
#' the unoccupied orbital space, first the (open-shell) unoccupied (beta)
#' orbitals if applicable, then alpha and beta orbitals
#'
#' For UHF orbitals, the orbspin corresponds to first occupied orbitals then
#' unoccupied orbitals.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$get_ghf_orbspin} for direct access to the Python object.
#' @noMd
#' @export
scf_get_ghf_orbspin <- function(mo_energy, mo_occ, is_rhf = NULL) {
  .pyscf_call("pyscf.scf", "get_ghf_orbspin", .supplied_args())
}

#' Generate density matrix for initial guess (\code{pyscf.scf.get_init_guess})
#'
#' Generate density matrix for initial guess R interface to the Python object \code{pyscf.scf.get_init_guess}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.get_init_guess} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param key str. One of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. PySCF default: \code{"minao"}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.get_init_guess} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate density matrix for initial guess
#'
#' Kwargs:
#'     key : str
#'         One of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$get_init_guess} for direct access to the Python object.
#' @noMd
#' @export
scf_get_init_guess <- function(mol, key = "minao", ...) {
  .pyscf_call("pyscf.scf", "get_init_guess", .supplied_args())
}

#' Generalized Kohn-Sham (\code{pyscf.scf.GKS})
#'
#' Creates a generalized Kohn-Sham (GKS, spin orbitals mixing alpha and beta spin) DFT object for the molecule \code{mol}; it calls \code{\link{dft_GKS}} (point-group symmetry adapted if \code{mol} uses symmetry). Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.GKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.GKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$GKS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.gks.GKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.gks.GKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_occ}, \code{$energy_nuc}, \code{$stability} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Returns the occupation vector (1 for the \code{nelectron} lowest spin orbitals of \code{mo_energy}, 0 otherwise) and stores the HOMO-LUMO gap in \code{$scf_summary}.}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit_symbol = "Debye", origin = NULL, verbose = 3L)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)}}{Runs the internal stability analysis of the GHF/GKS solution and returns the (possibly rotated) orbital coefficient matrix, or \code{list(mo, stable)} with \code{return_status = TRUE}; \code{internal} and \code{external} are ignored.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin of the GHF wavefunction}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{check_convergence}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file to which \code{$kernel()} writes the molecule (group \code{"mol"}) and the SCF results (group \code{"scf"}: \code{e_tot}, \code{mo_energy}, \code{mo_occ}, \code{mo_coeff}). By default a new temporary file in PySCF's temporary directory; \code{NULL} writes nothing. The results can be read back with \code{pyscf_import("scf.chkfile")$load(chkfile, "scf")}, or used as the initial guess of another calculation with \code{init_guess = "chkfile"}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_check}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{8}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{direct_scf}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{(Installed default: \code{1e-13}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{init_guess}}{(Installed default: \code{"minao"}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{with_soc}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$GKS} for direct access to the Python object.
#' @noMd
#' @export
scf_GKS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "GKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Kohn-Sham: RKS or UKS chosen from the spin (\code{pyscf.scf.KS})
#'
#' Creates a Kohn-Sham DFT object for the molecule \code{mol}; it calls \code{\link{dft_KS}}, which returns a restricted (\code{\link{dft_RKS}}) object if \code{mol$spin} is 0 and an unrestricted (\code{\link{dft_UKS}}) object otherwise. Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.KS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.KS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$KS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.rks.RKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.rks.RKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{RHF/RKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of RHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{xc}}{str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. (Installed default: \code{"LDA,VWN"}.)}
#'   \item{\code{nlc}}{str. 'NLC_name' for the NLC functional.  Default is '' (i.e., NULL). (Installed default: \code{""}.)}
#'   \item{\code{grids}}{Grids object. grids$level (0 - 9)  big number for large mesh grids. Default is 3 radii_adjust | dft_treutler_atomic_radii_adjust (default) | dft_becke_atomic_radii_adjust | NULL : to switch off atomic radii adjustment grids$atomic_radii | dft$radi$BRAGG_RADII  (default) | dft$radi$COVALENT_RADII | NULL : to switch off atomic radii adjustment grids$radi_method  scheme for radial grids | dft_treutler  (default) | dft_delley | dft_mura_knowles | dft_gauss_chebyshev grids$becke_scheme  weight partition function | dft_original_becke  (default) | dft_stratmann grids$prune  scheme to reduce number of grids | dft_nwchem_prune  (default) | dft_sg1_prune | dft_treutler_prune | NULL : to switch off grids pruning grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO) grids$atom_grid  Set (radial, angular) grids for particular atoms. Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial grids and 110 angular grids for H atom.}
#'   \item{\code{small_rho_cutoff}}{float. Drop grids if their contribution to total electrons smaller than this cutoff value.  Default is 1e-7. (Installed default: \code{0}.)}
#'   \item{\code{second_grids}}{Grids object. Secondary grids for SCF linear response functions (CPHF, TDDFT, second-order SCF solvers, stability analysis, etc). If set, it is used by \code{mf$gen_response} in place of \code{x$grids}. A coarser grid like level 1 is often sufficiently accurate. Default is NULL (response functions use \code{x$grids}). Easy to assign with the helper method \code{mf$set_second_grids} (level 1 by default; 'sg1' for the SG1 standard grid). See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$KS} for direct access to the Python object.
#' @noMd
#' @export
scf_KS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "KS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Use the initial maximum overlap method (IMOM) to determine orbital occupations (\code{pyscf.scf.mom_occ_})
#'
#' Use the initial maximum overlap method (IMOM) to determine orbital occupations. R interface to the Python object \code{pyscf.scf.mom_occ_}.
#' The same Python object is also available as \code{mom_occ} (R: \code{scf_mom_occ}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.mom_occ_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An unrestricted, restricted open-shell or general SCF object (e.g. from \code{\link{scf_UHF}}); modified in place. [Reconstructed based on pyscf source code, tested to work.]
#' @param occorb Orbital coefficients of the reference (initial) orbitals: for UHF a list or array of the alpha and beta coefficient matrices, for ROHF one matrix. [Reconstructed based on pyscf source code, tested to work.]
#' @param setocc Occupation numbers of the reference orbitals: for UHF and ROHF a matrix with two rows (alpha, beta) of 0/1 values, such as \code{mf$mo_occ} of a UHF calculation (a list of two vectors is not accepted); for GHF one vector. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.mom_occ_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Use the initial maximum overlap method (IMOM) to determine orbital occupations.
#'
#' At each iteration, select orbitals with the largest overlap with the initial
#' occupied orbitals specified by occorb and setocc.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$mom_occ_} for direct access to the Python object.
#' @noMd
#' @export
scf_mom_occ_ <- function(mf, occorb, setocc) {
  .pyscf_call("pyscf.scf", "mom_occ_", .supplied_args())
}

#' @rdname scf_mom_occ_
#' @export
scf_mom_occ <- function(mf, occorb, setocc) {
  .pyscf_call("pyscf.scf", "mom_occ", .supplied_args())
}

#' Second-order (Newton) SCF solver (\code{pyscf.scf.newton})
#'
#' Returns a second-order SCF object built from \code{mf} that converges the SCF with the co-iterative augmented Hessian (CIAH) Newton solver; the solver class matches the type of \code{mf} (RHF, ROHF, UHF, GHF, DHF and their Kohn-Sham counterparts). An object that already is a second-order SCF object is returned unchanged. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.newton}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.newton}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$newton} for direct access to the Python object.
#' @noMd
#' @export
scf_newton <- function(mf) {
  .pyscf_call("pyscf.scf", "newton", .supplied_args())
}

#' Partial Cholesky orthogonalization for curing overcompleteness (\code{pyscf.scf.partial_cholesky_orth_})
#'
#' Partial Cholesky orthogonalization for curing overcompleteness. R interface to the Python object \code{pyscf.scf.partial_cholesky_orth_}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.partial_cholesky_orth_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param S Overlap matrix of the basis functions (numeric symmetric matrix, e.g. \code{mol$intor("int1e_ovlp")}). The basis functions selected by a pivoted Cholesky decomposition of the overlap scaled to unit diagonal are orthogonalized canonically; the rows of the result X for the dropped functions are zero, and t(X) S X = identity. [Reconstructed based on pyscf source code, tested to work.]
#' @param canthr Eigenvalue threshold of the canonical orthogonalization (as \code{thr} of \code{\link{scf_canonical_orth_}}) applied to the sub-basis selected by the pivoted Cholesky step. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-07}.
#' @param cholthr Tolerance of the pivoted Cholesky decomposition of the overlap matrix scaled to unit diagonal: basis functions are selected until the largest remaining diagonal element falls below \code{cholthr}. A larger value drops more basis functions (their rows of the result are zero). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-09}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.partial_cholesky_orth_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Partial Cholesky orthogonalization for curing overcompleteness.
#'
#' References:
#'
#' Susi Lehtola, Curing basis set overcompleteness with pivoted
#' Cholesky decompositions, J. Chem. Phys. 151, 241102 (2019),
#' doi:10.1063/1.5139948.
#'
#' Susi Lehtola, Accurate reproduction of strongly repulsive
#' interatomic potentials, Phys. Rev. A 101, 032504 (2020),
#' doi:10.1103/PhysRevA.101.032504.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$partial_cholesky_orth_} for direct access to the Python object.
#' @noMd
#' @export
scf_partial_cholesky_orth_ <- function(S, canthr = 1e-07, cholthr = 1e-09) {
  .pyscf_call("pyscf.scf", "partial_cholesky_orth_", .supplied_args())
}

#' Performs a Cholesky factorization of A with full pivoting (\code{pyscf.scf.pivoted_cholesky})
#'
#' Performs a Cholesky factorization of A with full pivoting. A can be a (singular) positive semidefinite matrix. R interface to the Python object \code{pyscf.scf.pivoted_cholesky}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.pivoted_cholesky} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param A the matrix to be factorized
#' @param tol the stopping tolerance (see LAPACK documentation for dpstrf). PySCF default: \code{-1.0}.
#' @param lower return lower triangular matrix L if true. return upper triangular matrix U if false. PySCF default: \code{FALSE}.
#' @return the factor L or U, the pivot vector (starting with 0), the rank
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.pivoted_cholesky} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Performs a Cholesky factorization of A with full pivoting.
#' A can be a (singular) positive semidefinite matrix.
#'
#' t(P) * A * P = L * t(L)   if   lower is TRUE
#' t(P) * A * P = t(U) * U   if   lower if FALSE
#'
#' Use regular Cholesky factorization for positive definite matrices instead.
#'
#' Args:
#'     A : the matrix to be factorized
#'     tol : the stopping tolerance (see LAPACK documentation for dpstrf)
#'     lower : return lower triangular matrix L if true
#'             return upper triangular matrix U if false
#'
#' Returns:
#'     the factor L or U, the pivot vector (starting with 0), the rank
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$pivoted_cholesky} for direct access to the Python object.
#' @noMd
#' @export
scf_pivoted_cholesky <- function(A, tol = -1.0, lower = FALSE) {
  .pyscf_call("pyscf.scf", "pivoted_cholesky", .supplied_args())
}

#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2) (\code{pyscf.scf.project_dm_nr2nr})
#'
#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2). R interface to the Python object \code{pyscf.scf.project_dm_nr2nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_dm_nr2nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param dm1 Density matrix in the AO basis of \code{mol1}: a matrix, or an array of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_dm_nr2nr} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project density matrix representation from basis set 1 (mol1) to basis
#' set 2 (mol2).
#'
#' .. math::
#'
#'     |AO2\\rangle DM_AO2 \\langle AO2|
#'
#'     = |AO2\\rangle P DM_AO1 P \\langle AO2|
#'
#'     DM_AO2 = P DM_AO1 P
#'
#'     P = S_\{AO2\}^\{-1\}\\langle AO2|AO1\\rangle
#'
#' There are three relevant functions:
#' project_dm_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_dm_nr2r projects from non-relativistic to relativistic basis.
#' project_dm_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_dm_nr2nr} for direct access to the Python object.
#' @noMd
#' @export
scf_project_dm_nr2nr <- function(mol1, dm1, mol2) {
  .pyscf_call("pyscf.scf", "project_dm_nr2nr", .supplied_args())
}

#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2) (\code{pyscf.scf.project_dm_nr2r})
#'
#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2). R interface to the Python object \code{pyscf.scf.project_dm_nr2r}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_dm_nr2r} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param dm1 Density matrix in the AO basis of \code{mol1}: a matrix, or an array of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_dm_nr2r} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project density matrix representation from basis set 1 (mol1) to basis
#' set 2 (mol2).
#'
#' .. math::
#'
#'     |AO2\\rangle DM_AO2 \\langle AO2|
#'
#'     = |AO2\\rangle P DM_AO1 P \\langle AO2|
#'
#'     DM_AO2 = P DM_AO1 P
#'
#'     P = S_\{AO2\}^\{-1\}\\langle AO2|AO1\\rangle
#'
#' There are three relevant functions:
#' project_dm_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_dm_nr2r projects from non-relativistic to relativistic basis.
#' project_dm_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_dm_nr2r} for direct access to the Python object.
#' @noMd
#' @export
scf_project_dm_nr2r <- function(mol1, dm1, mol2) {
  .pyscf_call("pyscf.scf", "project_dm_nr2r", .supplied_args())
}

#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2) (\code{pyscf.scf.project_dm_r2r})
#'
#' Project density matrix representation from basis set 1 (mol1) to basis set 2 (mol2). R interface to the Python object \code{pyscf.scf.project_dm_r2r}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_dm_r2r} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param dm1 Density matrix in the AO basis of \code{mol1}: a matrix, or an array of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_dm_r2r} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project density matrix representation from basis set 1 (mol1) to basis
#' set 2 (mol2).
#'
#' .. math::
#'
#'     |AO2\\rangle DM_AO2 \\langle AO2|
#'
#'     = |AO2\\rangle P DM_AO1 P \\langle AO2|
#'
#'     DM_AO2 = P DM_AO1 P
#'
#'     P = S_\{AO2\}^\{-1\}\\langle AO2|AO1\\rangle
#'
#' There are three relevant functions:
#' project_dm_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_dm_nr2r projects from non-relativistic to relativistic basis.
#' project_dm_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_dm_r2r} for direct access to the Python object.
#' @noMd
#' @export
scf_project_dm_r2r <- function(mol1, dm1, mol2) {
  .pyscf_call("pyscf.scf", "project_dm_r2r", .supplied_args())
}

#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2) (\code{pyscf.scf.project_mo_nr2nr})
#'
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2). R interface to the Python object \code{pyscf.scf.project_mo_nr2nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_mo_nr2nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo1 Orbital coefficients in the AO basis of \code{mol1} (AOs in rows): a matrix, or a list of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_mo_nr2nr} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis
#' set 2 (C2 for mol2).
#'
#' .. math::
#'
#'     |\\psi1\\rangle = |AO1\\rangle C1
#'
#'     |\\psi2\\rangle = P |\\psi1\\rangle = |AO2\\rangle S^\{-1\}\\langle AO2| AO1\\rangle> C1 = |AO2\\rangle> C2
#'
#'     C2 = S^\{-1\}\\langle AO2|AO1\\rangle C1
#'
#' Eigenvectors of the AO2 overlap matrix with eigenvalues smaller than
#' scf_hf_overlap_zero_eigenvalue_threshold (default 1e-6) are removed
#' from the projection (same threshold used by the SCF kernel to handle
#' linear dependency in the overlap).
#'
#' There are three relevant functions:
#' project_mo_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_mo_nr2r projects from non-relativistic to relativistic basis.
#' project_mo_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_mo_nr2nr} for direct access to the Python object.
#' @noMd
#' @export
scf_project_mo_nr2nr <- function(mol1, mo1, mol2) {
  .pyscf_call("pyscf.scf", "project_mo_nr2nr", .supplied_args())
}

#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2) (\code{pyscf.scf.project_mo_nr2r})
#'
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2). R interface to the Python object \code{pyscf.scf.project_mo_nr2r}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_mo_nr2r} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo1 Orbital coefficients in the AO basis of \code{mol1} (AOs in rows): a matrix, or a list of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_mo_nr2r} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis
#' set 2 (C2 for mol2).
#'
#' .. math::
#'
#'     |\\psi1\\rangle = |AO1\\rangle C1
#'
#'     |\\psi2\\rangle = P |\\psi1\\rangle = |AO2\\rangle S^\{-1\}\\langle AO2| AO1\\rangle> C1 = |AO2\\rangle> C2
#'
#'     C2 = S^\{-1\}\\langle AO2|AO1\\rangle C1
#'
#' Eigenvectors of the AO2 overlap matrix with eigenvalues smaller than
#' scf_hf_overlap_zero_eigenvalue_threshold (default 1e-6) are removed
#' from the projection (same threshold used by the SCF kernel to handle
#' linear dependency in the overlap).
#'
#' There are three relevant functions:
#' project_mo_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_mo_nr2r projects from non-relativistic to relativistic basis.
#' project_mo_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_mo_nr2r} for direct access to the Python object.
#' @noMd
#' @export
scf_project_mo_nr2r <- function(mol1, mo1, mol2) {
  .pyscf_call("pyscf.scf", "project_mo_nr2r", .supplied_args())
}

#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2) (\code{pyscf.scf.project_mo_r2r})
#'
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2). R interface to the Python object \code{pyscf.scf.project_mo_r2r}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.project_mo_r2r} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 Molecule of the input (basis set 1): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo1 Orbital coefficients in the AO basis of \code{mol1} (AOs in rows): a matrix, or a list of matrices (e.g. alpha and beta) projected one by one. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 Molecule to project onto (basis set 2): A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.project_mo_r2r} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Project orbital coefficients from basis set 1 (C1 for mol1) to basis
#' set 2 (C2 for mol2).
#'
#' .. math::
#'
#'     |\\psi1\\rangle = |AO1\\rangle C1
#'
#'     |\\psi2\\rangle = P |\\psi1\\rangle = |AO2\\rangle S^\{-1\}\\langle AO2| AO1\\rangle> C1 = |AO2\\rangle> C2
#'
#'     C2 = S^\{-1\}\\langle AO2|AO1\\rangle C1
#'
#' Eigenvectors of the AO2 overlap matrix with eigenvalues smaller than
#' scf_hf_overlap_zero_eigenvalue_threshold (default 1e-6) are removed
#' from the projection (same threshold used by the SCF kernel to handle
#' linear dependency in the overlap).
#'
#' There are three relevant functions:
#' project_mo_nr2nr is the projection for non-relativistic (scalar) basis.
#' project_mo_nr2r projects from non-relativistic to relativistic basis.
#' project_mo_r2r  is the projection between relativistic (spinor) basis.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$project_mo_r2r} for direct access to the Python object.
#' @noMd
#' @export
scf_project_mo_r2r <- function(mol1, mo1, mol2) {
  .pyscf_call("pyscf.scf", "project_mo_r2r", .supplied_args())
}

#' Remove linear dependencies of the basis in an SCF object (\code{pyscf.scf.remove_linear_dep_})
#'
#' Deprecated: makes an SCF object handle a (nearly) linearly dependent basis, and returns the same object, modified in place. If the condition number of the overlap matrix is below \code{1/lindep} (and \code{force_pivoted_cholesky} is \code{FALSE}) nothing is changed. Otherwise the generalized eigenvalue solver of the object is replaced: canonical orthogonalization that drops overlap eigenvalues below \code{threshold}, or, for a condition number beyond machine precision or with \code{force_pivoted_cholesky = TRUE}, partial (pivoted) Cholesky orthogonalization. PySCF now removes linear dependencies in the SCF procedure by default (settings \code{pyscf.scf.hf.remove_overlap_zero_eigenvalue} and \code{pyscf.scf.hf.overlap_zero_eigenvalue_threshold}), and this function issues a Python \code{DeprecationWarning}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.remove_linear_dep_}.
#' The same Python object is also available as \code{remove_linear_dep} (R: \code{scf_remove_linear_dep}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.remove_linear_dep_} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param threshold float. The threshold under which the eigenvalues of the overlap matrix are discarded to avoid numerical instability. PySCF default: \code{1e-08}.
#' @param lindep float. The threshold that triggers the special treatment of the linear dependence issue. PySCF default: \code{1e-10}.
#' @param cholesky_threshold Tolerance of the pivoted Cholesky decomposition (as \code{cholthr} of \code{\link{scf_partial_cholesky_orth_}}) used when partial Cholesky orthogonalization is applied, i.e. when the condition number of the overlap matrix reaches the inverse machine epsilon (about 4.5e15) or \code{force_pivoted_cholesky} is \code{TRUE}. A larger value removes more basis functions (fewer molecular orbitals). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-10}.
#' @param force_pivoted_cholesky Logical. If \code{TRUE}, partial Cholesky orthogonalization is installed in the SCF object regardless of the condition number of the overlap matrix. If \code{FALSE}, the object is changed only when the condition number exceeds \code{1/lindep} (then canonical orthogonalization is used, or partial Cholesky orthogonalization for condition numbers beyond the inverse machine epsilon). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.remove_linear_dep_} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Args:
#'     threshold : float
#'         The threshold under which the eigenvalues of the overlap matrix are
#'         discarded to avoid numerical instability.
#'     lindep : float
#'         The threshold that triggers the special treatment of the linear
#'         dependence issue.
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$remove_linear_dep_} for direct access to the Python object.
#' @noMd
#' @export
scf_remove_linear_dep_ <- function(mf, threshold = 1e-08, lindep = 1e-10,
                                   cholesky_threshold = 1e-10,
                                   force_pivoted_cholesky = FALSE) {
  .pyscf_call("pyscf.scf", "remove_linear_dep_", .supplied_args())
}

#' @rdname scf_remove_linear_dep_
#' @export
scf_remove_linear_dep <- function(mf, threshold = 1e-08, lindep = 1e-10,
                                  cholesky_threshold = 1e-10,
                                  force_pivoted_cholesky = FALSE) {
  .pyscf_call("pyscf.scf", "remove_linear_dep", .supplied_args())
}

#' Restricted Kohn-Sham (\code{pyscf.scf.RKS})
#'
#' Creates a restricted Kohn-Sham DFT object for the molecule \code{mol}; it calls \code{\link{dft_RKS}}, which returns a restricted open-shell (\code{\link{dft_ROKS}}) object if \code{mol$spin} is not 0. Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.RKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.RKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$RKS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.rks.RKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.rks.RKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{RHF/RKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of RHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}.}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}.}
#'   \item{\code{chkfile}}{str. checkpoint file to save MOs, orbital energies etc.  Writing to chkfile can be disabled if this attribute is set to NULL or FALSE.}
#'   \item{\code{conv_tol}}{float. converge threshold.  Default is 1e-9. (Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_grad}}{float. gradients converge threshold.  Default is sqrt(conv_tol). (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. max number of iterations.  If max_cycle <= 0, SCF iteration will be skipped and the kernel function will compute only the total energy based on the initial guess. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{init_guess}}{str. initial guess method.  It can be one of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'. (Installed default: \code{"minao"}.)}
#'   \item{\code{sap_basis}}{str or dict. basis for SAP initial guess, either filename or path as str or internal format dictionary. (Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{diis}}{boolean or object of DIIS class defined in \code{scf$diis}. Default is the object associated to the attribute \code{x$DIIS}. Set it to NULL/FALSE to turn off DIIS. Note if this attribute is initialized as a DIIS object, the SCF driver will use this object in the iteration. The DIIS information (vector basis and error vector) will be held inside this object. When kernel function is called again, the old states (vector basis and error vector) will be reused. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size.  By default, 8 Fock matrices and errors vector are stored. (Installed default: \code{8}.)}
#'   \item{\code{diis_damp}}{float. DIIS damping factor.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{int. The step to start DIIS.  Default is 1. (Installed default: \code{1}.)}
#'   \item{\code{diis_file}}{'str'. File to store DIIS vectors and error vectors. (Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{float or int. Level shift (in AU) for virtual space.  Default is 0. (Installed default: \code{0}.)}
#'   \item{\code{direct_scf}}{bool. Direct SCF is used by default. (Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{float. Direct SCF cutoff threshold.  Default is 1e-13. (Installed default: \code{1e-13}.)}
#'   \item{\code{callback}}{function(envs_dict) => NULL. callback function takes one dict as the argument which is generated by the builtin function \code{locals}, so that the callback function can access all local variables in the current environment. (Installed default: \code{NULL}.)}
#'   \item{\code{conv_check}}{bool. An extra cycle to check convergence after SCF iterations. (Installed default: \code{TRUE}.)}
#'   \item{\code{check_convergence}}{function(envs) => bool. A hook for overloading convergence criteria in SCF iterations. (Installed default: \code{NULL}.)}
#'   \item{\code{xc}}{str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. (Installed default: \code{"LDA,VWN"}.)}
#'   \item{\code{nlc}}{str. 'NLC_name' for the NLC functional.  Default is '' (i.e., NULL). (Installed default: \code{""}.)}
#'   \item{\code{grids}}{Grids object. grids$level (0 - 9)  big number for large mesh grids. Default is 3 radii_adjust | dft_treutler_atomic_radii_adjust (default) | dft_becke_atomic_radii_adjust | NULL : to switch off atomic radii adjustment grids$atomic_radii | dft$radi$BRAGG_RADII  (default) | dft$radi$COVALENT_RADII | NULL : to switch off atomic radii adjustment grids$radi_method  scheme for radial grids | dft_treutler  (default) | dft_delley | dft_mura_knowles | dft_gauss_chebyshev grids$becke_scheme  weight partition function | dft_original_becke  (default) | dft_stratmann grids$prune  scheme to reduce number of grids | dft_nwchem_prune  (default) | dft_sg1_prune | dft_treutler_prune | NULL : to switch off grids pruning grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO) grids$atom_grid  Set (radial, angular) grids for particular atoms. Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial grids and 110 angular grids for H atom.}
#'   \item{\code{small_rho_cutoff}}{float. Drop grids if their contribution to total electrons smaller than this cutoff value.  Default is 1e-7. (Installed default: \code{0}.)}
#'   \item{\code{second_grids}}{Grids object. Secondary grids for SCF linear response functions (CPHF, TDDFT, second-order SCF solvers, stability analysis, etc). If set, it is used by \code{mf$gen_response} in place of \code{x$grids}. A coarser grid like level 1 is often sufficiently accurate. Default is NULL (response functions use \code{x$grids}). Easy to assign with the helper method \code{mf$set_second_grids} (level 1 by default; 'sg1' for the SG1 standard grid). See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$RKS} for direct access to the Python object.
#' @noMd
#' @export
scf_RKS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "RKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted open-shell Kohn-Sham (\code{pyscf.scf.ROKS})
#'
#' Creates a restricted open-shell Kohn-Sham DFT object for the molecule \code{mol}; it calls \code{\link{dft_ROKS}} (point-group symmetry adapted if \code{mol} uses symmetry). Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.ROKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.ROKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$ROKS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.roks.ROKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.roks.ROKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_elec}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional for UKS}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Build fock matrix based on Roothaan's effective fock}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{ROHF gradients is the off-diagonal block [co + cv + ov], where [ cc co cv ] [ oc oo ov ] [ vc vo vv ]}
#'   \item{\code{$eig(fock, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{ROHF/ROKS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of RHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{CISD}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDA}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDDFT}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDDFTNoHybrid}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{check_convergence}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file to which \code{$kernel()} writes the molecule (group \code{"mol"}) and the SCF results (group \code{"scf"}: \code{e_tot}, \code{mo_energy}, \code{mo_occ}, \code{mo_coeff}). By default a new temporary file in PySCF's temporary directory; \code{NULL} writes nothing. The results can be read back with \code{pyscf_import("scf.chkfile")$load(chkfile, "scf")}, or used as the initial guess of another calculation with \code{init_guess = "chkfile"}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_check}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{dRPA}}{(Installed default: \code{NULL}.)}
#'   \item{\code{dTDA}}{(Installed default: \code{NULL}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{8}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{direct_scf}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{(Installed default: \code{1e-13}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{init_guess}}{(Installed default: \code{"minao"}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$ROKS} for direct access to the Python object.
#' @noMd
#' @export
scf_ROKS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "ROKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' spin-free (the scalar part) X2C with 1-electron X-matrix (\code{pyscf.scf.sfx2c1e})
#'
#' spin-free (the scalar part) X2C with 1-electron X-matrix R interface to the Python object \code{pyscf.scf.sfx2c1e}.
#' The same Python object is also available as \code{sfx2c} (R: \code{scf_sfx2c}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.sfx2c1e} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.sfx2c1e} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' spin-free (the scalar part) X2C with 1-electron X-matrix
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$sfx2c1e} for direct access to the Python object.
#' @noMd
#' @export
scf_sfx2c1e <- function(mf) {
  .pyscf_call("pyscf.scf", "sfx2c1e", .supplied_args())
}

#' @rdname scf_sfx2c1e
#' @export
scf_sfx2c <- function(mf) {
  .pyscf_call("pyscf.scf", "sfx2c", .supplied_args())
}

#' Fractional occupations by Fermi or Gaussian smearing (\code{pyscf.scf.smearing})
#'
#' Fermi-Dirac or Gaussian smearing R interface to the Python object \code{pyscf.scf.smearing}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.smearing} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param sigma Smearing width (electronic temperature) in Hartree, e.g. 0.01. \code{NULL} or 0 means no smearing (integer occupations). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param method Character. \code{"fermi"} for Fermi-Dirac smearing; any other value (e.g. \code{"gaussian"}) gives Gaussian smearing. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"fermi"}.
#' @param mu0 Chemical potential (Fermi level) in Hartree. \code{NULL} (default): mu is optimized so that the occupations sum to the number of electrons. A value fixes mu instead (one value, or two values for alpha and beta with \code{fix_spin = TRUE}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param fix_spin Logical. For UHF/UKS: \code{TRUE} keeps the numbers of alpha and beta electrons fixed, with separate Fermi levels; \code{FALSE} uses one common Fermi level. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.smearing} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Fermi-Dirac or Gaussian smearing
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$smearing} for direct access to the Python object.
#' @noMd
#' @export
scf_smearing <- function(mf, sigma = NULL, method = "fermi", mu0 = NULL,
                         fix_spin = FALSE) {
  .pyscf_call("pyscf.scf", "smearing", .supplied_args())
}

#' Fractional occupations by smearing, modifying the SCF object in place (\code{pyscf.scf.smearing_})
#'
#' Applies Fermi-Dirac or Gaussian occupation smearing to the SCF object \code{mf} in place (the object itself is changed) and returns \code{mf}; the further arguments (\code{sigma}, \code{method}, \code{mu0}, \code{fix_spin}) are passed to \code{\link{scf_smearing}}, which returns a new object instead. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.smearing_}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.smearing_}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$smearing_} for direct access to the Python object.
#' @noMd
#' @export
scf_smearing_ <- function(mf, ...) {
  .pyscf_call("pyscf.scf", "smearing_", .supplied_args())
}

#' Spin square and multiplicity of UHF determinant (\code{pyscf.scf.spin_square})
#'
#' Spin square and multiplicity of UHF determinant R interface to the Python object \code{pyscf.scf.spin_square}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.spin_square} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{s} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mo a list of 2 ndarrays. Occupied alpha and occupied beta orbitals
#' @param s ndarray. AO overlap. PySCF default: \code{1L}.
#' @return A list of two floats.  The first is the expectation value of S^2. The second is the corresponding 2S+1
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.spin_square} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Spin square and multiplicity of UHF determinant
#'
#' .. math::
#'
#'     S^2 = \\frac\{1\}\{2\}(S_+ S_-  +  S_- S_+) + S_z^2
#'
#' where S_+ = \\sum_i S_\{i+\} is effective for all beta occupied
#' orbitals; S_- = \\sum_i S_\{i-\} is effective for all alpha occupied
#' orbitals.
#'
#' 1. There are two possibilities for S_+ S_-
#'     1) same electron S_+ S_- = \\sum_i s_\{i+\} s_\{i-\},
#'
#'     .. math::
#'
#'         \\sum_i \\langle UHF|s_\{i+\} s_\{i-\}|UHF\\rangle
#'          = \\sum_\{pq\}\\langle p|s_+s_-|q\\rangle \\gamma_\{qp\} = n_\\alpha
#'
#'     2) different electrons S_+ S_- = \\sum s_\{i+\} s_\{j-\},  (i\\neq j).
#'     There are in total n(n-1) terms.  As a two-particle operator,
#'
#'     .. math::
#'
#'         \\langle S_+ S_- \\rangle = \\langle ij|s_+ s_-|ij\\rangle
#'                                 - \\langle ij|s_+ s_-|ji\\rangle
#'                                 = -\\langle i^\\alpha|j^\\beta\\rangle
#'                                    \\langle j^\\beta|i^\\alpha\\rangle
#'
#' 2. Similarly, for S_- S_+
#'     1) same electron
#'
#'     .. math::
#'
#'        \\sum_i \\langle s_\{i-\} s_\{i+\}\\rangle = n_\\beta
#'
#'     2) different electrons
#'
#'     .. math::
#'
#'         \\langle S_- S_+ \\rangle = -\\langle i^\\beta|j^\\alpha\\rangle
#'                                    \\langle j^\\alpha|i^\\beta\\rangle
#'
#' 3. For S_z^2
#'     1) same electron
#'
#'     .. math::
#'
#'         \\langle s_z^2\\rangle = \\frac\{1\}\{4\}(n_\\alpha + n_\\beta)
#'
#'     2) different electrons
#'
#'     .. math::
#'
#'         &\\frac\{1\}\{2\}\\sum_\{ij\}(\\langle ij|2s_\{z1\}s_\{z2\}|ij\\rangle
#'                              -\\langle ij|2s_\{z1\}s_\{z2\}|ji\\rangle) \\\\
#'         &=\\frac\{1\}\{4\}(\\langle i^\\alpha|i^\\alpha\\rangle \\langle j^\\alpha|j^\\alpha\\rangle
#'          - \\langle i^\\alpha|i^\\alpha\\rangle \\langle j^\\beta|j^\\beta\\rangle
#'          - \\langle i^\\beta|i^\\beta\\rangle \\langle j^\\alpha|j^\\alpha\\rangle
#'          + \\langle i^\\beta|i^\\beta\\rangle \\langle j^\\beta|j^\\beta\\rangle) \\\\
#'         &-\\frac\{1\}\{4\}(\\langle i^\\alpha|j^\\alpha\\rangle \\langle j^\\alpha|i^\\alpha\\rangle
#'          + \\langle i^\\beta|j^\\beta\\rangle\\langle j^\\beta|i^\\beta\\rangle) \\\\
#'         &=\\frac\{1\}\{4\}(n_\\alpha^2 - n_\\alpha n_\\beta - n_\\beta n_\\alpha + n_\\beta^2)
#'          -\\frac\{1\}\{4\}(n_\\alpha + n_\\beta) \\\\
#'         &=\\frac\{1\}\{4\}((n_\\alpha-n_\\beta)^2 - (n_\\alpha+n_\\beta))
#'
#' In total
#'
#' .. math::
#'
#'     \\langle S^2\\rangle &= \\frac\{1\}\{2\}
#'     (n_\\alpha-\\sum_\{ij\}\\langle i^\\alpha|j^\\beta\\rangle \\langle j^\\beta|i^\\alpha\\rangle
#'     +n_\\beta -\\sum_\{ij\}\\langle i^\\beta|j^\\alpha\\rangle\\langle j^\\alpha|i^\\beta\\rangle)
#'     + \\frac\{1\}\{4\}(n_\\alpha-n_\\beta)^2 \\\\
#'
#' Args:
#'     mo : a list of 2 ndarrays
#'         Occupied alpha and occupied beta orbitals
#'
#' Kwargs:
#'     s : ndarray
#'         AO overlap
#'
#' Returns:
#'     A list of two floats.  The first is the expectation value of S^2.
#'     The second is the corresponding 2S+1
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz",
#' +     charge = 1L, spin = 1L, verbose = 0L)
#' > mf <- scf_UHF(mol)
#' > mf$kernel()
#' -75.623975516256706
#' > mo <- list(mf$mo_coeff[1, , mf$mo_occ[1, ] > 0], mf$mo_coeff[2, ,
#' +     mf$mo_occ[2, ] > 0])
#' > ss <- scf_spin_square(mo, mol$intor("int1e_ovlp_sph"))
#' > cat(sprintf("S^2 = \%.7f, 2S+1 = \%.7f\\n", ss[[1]], ss[[2]]))
#' S^2 = 0.7570150, 2S+1 = 2.0070027
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$spin_square} for direct access to the Python object.
#' @noMd
#' @export
scf_spin_square <- function(mo, s = 1L) {
  .pyscf_call("pyscf.scf", "spin_square", .supplied_args(),
              int_args = c("s"))
}

#' Unrestricted Kohn-Sham (\code{pyscf.scf.UKS})
#'
#' Creates an unrestricted Kohn-Sham DFT object for the molecule \code{mol}; it calls \code{\link{dft_UKS}} (point-group symmetry adapted if \code{mol} uses symmetry). Run it with \code{$kernel()}. The arguments after \code{mol} (e.g. \code{xc}) are passed on unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.scf.UKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.scf.UKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$UKS(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.uks.UKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.uks.UKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_fock}, \code{$get_occ}, \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_elec}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Core Hamiltonian}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Overlap matrix}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Coulomb (J) and exchange (K)}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional for UKS}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Returns the alpha and beta Fock matrices as a 2 x nao x nao array; inside SCF iterations (\code{cycle >= 0} or a DIIS object) it also applies damping, DIIS extrapolation and level shift.}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Returns a 2 x nmo occupation matrix (alpha and beta rows) filling the lowest orbitals of each spin according to \code{$nelec}, and stores the HOMO-LUMO gap in \code{$scf_summary}.}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(fock, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)}}{Stability analysis for UHF/UKS method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of UHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{CASCI}}{(Installed default: \code{NULL}.)}
#'   \item{\code{CASSCF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{check_convergence}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file to which \code{$kernel()} writes the molecule (group \code{"mol"}) and the SCF results (group \code{"scf"}: \code{e_tot}, \code{mo_energy}, \code{mo_occ}, \code{mo_coeff}). By default a new temporary file in PySCF's temporary directory; \code{NULL} writes nothing. The results can be read back with \code{pyscf_import("scf.chkfile")$load(chkfile, "scf")}, or used as the initial guess of another calculation with \code{init_guess = "chkfile"}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_check}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{8}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{direct_scf}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{(Installed default: \code{1e-13}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{gcp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{init_guess}}{(Installed default: \code{"minao"}.)}
#'   \item{\code{init_guess_breaksym}}{(Installed default: \code{1}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$UKS} for direct access to the Python object.
#' @noMd
#' @export
scf_UKS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "UKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' X2C Hartree-Fock (\code{pyscf.scf.X2C})
#'
#' X2C Hartree-Fock R interface to the Python object \code{pyscf.scf.X2C}.
#' The same Python object is also available as \code{X2C_HF} (R: \code{scf_X2C_HF}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.scf.X2C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{scf$X2C(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.x2c.x2c.UHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.x2c.x2c.UHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_hcore}, \code{$get_ovlp}, \code{$energy_nuc} reconstructed from the PySCF source code and tested to work; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$run(...)}}{Call the kernel function of current object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron X2C Hamiltonian in the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap matrix of the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Dirac-Coulomb}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Hartree-Fock energy, for given core hamiltonian and HF potential}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, picture_change = TRUE, ...)}}{Dipole moment calculation with picture change correction}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE)}}{X2C-HF/X2C-KS stability analysis}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{callback}}{(Installed default: \code{NULL}.)}
#'   \item{\code{check_convergence}}{(Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file to which \code{$kernel()} writes the molecule (group \code{"mol"}) and the SCF results (group \code{"scf"}: \code{e_tot}, \code{mo_energy}, \code{mo_occ}, \code{mo_coeff}). By default a new temporary file in PySCF's temporary directory; \code{NULL} writes nothing. The results can be read back with \code{pyscf_import("scf.chkfile")$load(chkfile, "scf")}, or used as the initial guess of another calculation with \code{init_guess = "chkfile"}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_check}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-09}.)}
#'   \item{\code{conv_tol_cpscf}}{(Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_grad}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{0}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{diis_damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_file}}{(Installed default: \code{NULL}.)}
#'   \item{\code{diis_space}}{(Installed default: \code{8}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{direct_scf}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_scf_tol}}{(Installed default: \code{1e-13}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{(Installed default: \code{0}.)}
#'   \item{\code{init_guess}}{(Installed default: \code{"minao"}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{50}.)}
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.scf.X2C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' X2C Hartree-Fock
#' }
#' @seealso \code{\link{scf}} for an overview of all \code{scf} wrappers; \code{scf$X2C} for direct access to the Python object.
#' @noMd
#' @export
scf_X2C <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "X2C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname scf_X2C
#' @export
scf_X2C_HF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.scf", "X2C_HF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
