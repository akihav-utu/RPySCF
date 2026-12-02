# Implicit solvent models
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module solvent: Implicit solvent models
#'
#' The Python module \code{pyscf.solvent} itself is loaded with \code{pyscf_import("solvent")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.solvent} has an R wrapper named \code{solvent_<Python name>} (7 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{solvent_PCM}} and \code{\link{solvent_SMD}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{solvent_PCM}}}{Initialize PCM model.}
#'   \item{\code{\link{solvent_SMD}}}{Initialize SMD model.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{solvent_ddCOSMO}}, \code{\link{solvent_DDCOSMO}}}{Initialize ddCOSMO model.}
#'   \item{\code{\link{solvent_ddPCM}}, \code{\link{solvent_DDPCM}}}{Initialize ddPCM model.}
#'   \item{\code{\link{solvent_PE}}}{Initialize polarizable embedding model.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("solvent.ddcosmo")}: \code{ddcosmo}, \code{ddpcm}, \code{pcm}, \code{pol_embed}, \code{smd}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.solvent
#' @noMd
NULL

#' Initialize ddCOSMO model (\code{pyscf.solvent.ddCOSMO})
#'
#' Initialize ddCOSMO model. R interface to the Python object \code{pyscf.solvent.ddCOSMO}.
#' The same Python object is also available as \code{DDCOSMO} (R: \code{solvent_DDCOSMO}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.solvent.ddCOSMO} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_or_mol Either a molecule (\code{Mole}, e.g. from \code{\link{gto_M}}), for which a bare ddCOSMO solvent-model object is returned, or an SCF object (HF or DFT, e.g. from \code{\link{scf_RHF}}), a CASCI/CASSCF object, a TDDFT object or a post-HF object (with \code{$_scf}), to which the solvent model is attached; the solvated version of it is returned. [Reconstructed based on pyscf source code, tested to work.]
#' @param solvent_obj Solvent: a solvent name (character, e.g. \code{"water"}, \code{"toluene"}), for which a new ddCOSMO object with the dielectric constant (\code{$eps}) of that solvent is created, or an existing ddCOSMO solvent object (e.g. from \code{solvent_DDCOSMO(mol)}) to attach. With \code{NULL} a new object with the dielectric constant of water is created. For a \code{Mole} input only a name is used (other values are ignored). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dm Density matrix in the AO basis (e.g. \code{mf$make_rdm1()}) from which a frozen solvent potential is computed once: the solvent then does not respond to changes of the density during the calculation (\code{$with_solvent$frozen} is \code{TRUE}). Ignored for a \code{Mole} input. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.solvent.ddCOSMO} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Initialize ddCOSMO model.
#'
#' The solvent can be specified by its name, or through the attributes of the
#' ddCOSMO object (see solvent$ddcosmo$ddCOSMO).
#'
#' Examples:
#'
#' > mf <- solvent_ddCOSMO(scf_RHF(mol))
#' > mf$kernel()
#' > sol <- solvent_ddCOSMO(mol, "toluene")
#' > mc <- solvent_ddCOSMO(mcpdft_CASCI(mf, 6L, 6L), sol)
#' > mc$kernel()
#' }
#' @seealso \code{\link{pyscf.solvent}} for an overview of all \code{solvent} wrappers; \code{pyscf_import("solvent")$ddCOSMO} for direct access to the Python object.
#' @noMd
#' @export
solvent_ddCOSMO <- function(method_or_mol, solvent_obj = NULL, dm = NULL) {
  .pyscf_call("pyscf.solvent", "ddCOSMO", .supplied_args())
}

#' @rdname solvent_ddCOSMO
#' @export
solvent_DDCOSMO <- function(method_or_mol, solvent_obj = NULL, dm = NULL) {
  .pyscf_call("pyscf.solvent", "DDCOSMO", .supplied_args())
}

#' Initialize ddPCM model (\code{pyscf.solvent.ddPCM})
#'
#' Initialize ddPCM model. R interface to the Python object \code{pyscf.solvent.ddPCM}.
#' The same Python object is also available as \code{DDPCM} (R: \code{solvent_DDPCM}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.solvent.ddPCM} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_or_mol Either a molecule (\code{Mole}, e.g. from \code{\link{gto_M}}), for which a bare ddPCM solvent-model object is returned, or an SCF object (HF or DFT, e.g. from \code{\link{scf_RHF}}), a CASCI/CASSCF object, a TDDFT object or a post-HF object (with \code{$_scf}), to which the solvent model is attached; the solvated version of it is returned. [Reconstructed based on pyscf source code, tested to work.]
#' @param solvent_obj Solvent: a solvent name (character, e.g. \code{"water"}, \code{"toluene"}), for which a new ddPCM object with the dielectric constant (\code{$eps}) of that solvent is created, or an existing ddPCM solvent object (e.g. from \code{solvent_DDPCM(mol)}) to attach. With \code{NULL} a new object with the dielectric constant of water is created. For a \code{Mole} input only a name is used (other values are ignored). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dm Density matrix in the AO basis (e.g. \code{mf$make_rdm1()}) from which a frozen solvent potential is computed once: the solvent then does not respond to changes of the density during the calculation (\code{$with_solvent$frozen} is \code{TRUE}). Ignored for a \code{Mole} input. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.solvent.ddPCM} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Initialize ddPCM model.
#'
#' The solvent can be specified by its name, or through the attributes of the
#' ddPCM object (see solvent$ddpcm$ddPCM).
#'
#' Examples:
#'
#' > mf <- solvent_ddPCM(scf_RHF(mol))
#' > mf$kernel()
#' > sol <- solvent_ddPCM(mol, "toluene")
#' > mc <- solvent_ddPCM(mcpdft_CASCI(mf, 6L, 6L), sol)
#' > mc$kernel()
#' }
#' @seealso \code{\link{pyscf.solvent}} for an overview of all \code{solvent} wrappers; \code{pyscf_import("solvent")$ddPCM} for direct access to the Python object.
#' @noMd
#' @export
solvent_ddPCM <- function(method_or_mol, solvent_obj = NULL, dm = NULL) {
  .pyscf_call("pyscf.solvent", "ddPCM", .supplied_args())
}

#' @rdname solvent_ddPCM
#' @export
solvent_DDPCM <- function(method_or_mol, solvent_obj = NULL, dm = NULL) {
  .pyscf_call("pyscf.solvent", "DDPCM", .supplied_args())
}

#' Initialize PCM model (\code{pyscf.solvent.PCM})
#'
#' Initialize PCM model. R interface to the Python object \code{pyscf.solvent.PCM}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.solvent.PCM} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method_or_mol}, \code{solvent_obj}, \code{dm} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("solvent")$PCM(method_or_mol, solvent_obj, dm)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_or_mol Either a molecule (\code{Mole}, e.g. from \code{\link{gto_M}}), for which a bare PCM solvent-model object is returned, or an SCF object (HF or DFT, e.g. from \code{\link{scf_RHF}}), a CASCI/CASSCF object, a TDDFT object or a post-HF object (with \code{$_scf}), to which the solvent model is attached; the solvated version of it is returned. [Reconstructed based on pyscf source code, tested to work.]
#' @param solvent_obj Solvent: a solvent name (character, e.g. \code{"water"}, \code{"toluene"}), for which a new PCM object with the dielectric constant (\code{$eps}) of that solvent is created, or an existing PCM solvent object (e.g. from \code{solvent_PCM(mol)}) to attach. With \code{NULL} a new object with the dielectric constant of water is created. For a \code{Mole} input only a name is used (other values are ignored). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dm Density matrix in the AO basis (e.g. \code{mf$make_rdm1()}) from which a frozen solvent potential is computed once: the solvent then does not respond to changes of the density during the calculation (\code{$with_solvent$frozen} is \code{TRUE}). Ignored for a \code{Mole} input. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.solvent._attach_solvent.PCMRHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.solvent._attach_solvent.PCMRHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_veff}, \code{$get_fock}, \code{$energy_elec}, \code{$energy_nuc}, \code{$nuc_grad_method} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$stability}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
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
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, ...)}}{Returns the HF/KS effective potential matrix and updates the solvent energy and potential in \code{$with_solvent} unless it is frozen; the Python result is tagged with \code{e_solvent} and \code{v_solvent}, which are lost in the R matrix.}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Returns the Fock matrix including the solvent reaction potential, computing the potentials with \code{$get_veff()} when \code{vhf} does not carry them.}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Returns \code{list(e_elec, e_coul)} with the solvent energy (and for SMD the CDS term) added to the electronic energy, and stores them in \code{$scf_summary}.}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(...)}}{Runs the stability analysis of the underlying SCF class, including the solvent response unless the solvent is frozen, and returns its result (new orbitals, or orbitals and status flags).}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Returns a nuclear-gradient object that includes the solvent-model contribution; its \code{$kernel()} returns the gradient as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of RHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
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
#'   \item{\code{converged}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{6}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{Total energy in Hartree including the solvation energy, set by \code{$kernel()}; before that the \code{e_tot} of the SCF object passed in. [Reconstructed based on pyscf source code, tested to work.]}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.solvent.PCM} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Initialize PCM model.
#'
#' The solvent can be specified by its name, or through the attributes of the
#' PCM object (see solvent$pcm$PCM).
#'
#' Examples:
#'
#' > mf <- solvent_PCM(scf_RHF(mol))
#' > mf$kernel()
#' > sol <- solvent_PCM(mol, "toluene")
#' > mc <- solvent_PCM(mcpdft_CASCI(mf, 6L, 6L), sol)
#' > mc$kernel()
#' }
#' @seealso \code{\link{pyscf.solvent}} for an overview of all \code{solvent} wrappers; \code{pyscf_import("solvent")$PCM} for direct access to the Python object.
#' @noMd
#' @export
solvent_PCM <- function(method_or_mol, solvent_obj = NULL, dm = NULL, ...) {
  obj <- .pyscf_call("pyscf.solvent", "PCM", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Initialize polarizable embedding model (\code{pyscf.solvent.PE})
#'
#' Initialize polarizable embedding model. R interface to the Python object \code{pyscf.solvent.PE}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.solvent.PE} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_or_mol pyscf method object or gto_Mole object. If method_or_mol is gto_Mole object, this function returns a PolEmbed object constructed with this Mole object.
#' @param solvent_obj PolEmbed object or dictionary with options or str. If solvent_obj is an object of PolEmbed class, the PE-enabled method will be created using solvent_obj. If solvent_obj is dict or str, a PolEmbed object will be created first with the solvent_obj, on top of which PE-enabled method will be created. PySCF default: \code{NULL}.
#' @param dm Density matrix in the AO basis (e.g. \code{mf$make_rdm1()}) from which a frozen polarizable-embedding potential is computed once: the environment then does not respond to changes of the density during the calculation. Not used for a \code{Mole} input. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.solvent.PE} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Initialize polarizable embedding model.
#'
#' Args:
#'     method_or_mol (pyscf method object or gto_Mole object)
#'         If method_or_mol is gto_Mole object, this function returns a
#'         PolEmbed object constructed with this Mole object.
#'     solvent_obj (PolEmbed object or dictionary with options or str)
#'         If solvent_obj is an object of PolEmbed class, the PE-enabled
#'         method will be created using solvent_obj.
#'         If solvent_obj is dict or str, a PolEmbed object will
#'         be created first with the solvent_obj, on top of which PE-enabled
#'         method will be created.
#'
#' Examples:
#'
#' > pe_options <- list(potfile = "pyframe.pot")
#' > mf <- solvent_PE(scf_RHF(mol), pe_options)
#' > mf$kernel()
#' }
#' @seealso \code{\link{pyscf.solvent}} for an overview of all \code{solvent} wrappers; \code{pyscf_import("solvent")$PE} for direct access to the Python object.
#' @noMd
#' @export
solvent_PE <- function(method_or_mol, solvent_obj = NULL, dm = NULL) {
  .pyscf_call("pyscf.solvent", "PE", .supplied_args())
}

#' Initialize SMD model (\code{pyscf.solvent.SMD})
#'
#' Initialize SMD model. R interface to the Python object \code{pyscf.solvent.SMD}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.solvent.SMD} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method_or_mol}, \code{solvent_obj}, \code{dm} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("solvent")$SMD(method_or_mol, solvent_obj, dm)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method_or_mol Either a molecule (\code{Mole}, e.g. from \code{\link{gto_M}}), for which a bare SMD solvent-model object is returned, or an SCF object (HF or DFT, e.g. from \code{\link{scf_RHF}}), to which the solvent model is attached; the solvated SCF object is returned. Other objects raise an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param solvent_obj Solvent: a solvent name (character, e.g. \code{"water"}, \code{"toluene"}), for which a new SMD object with that solvent is created, or an existing SMD object (e.g. from \code{solvent_SMD(mol)}) to attach. With \code{NULL} a new SMD object without a solvent is created; set \code{$with_solvent$solvent} before running. For a \code{Mole} input only a name is used (other values are ignored). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param dm Density matrix in the AO basis (e.g. \code{mf$make_rdm1()}) from which a frozen solvent potential is computed once: the solvent then does not respond to changes of the density during the calculation (\code{$with_solvent$frozen} is \code{TRUE}). Ignored for a \code{Mole} input. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.solvent._attach_solvent.SMDRHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.solvent._attach_solvent.SMDRHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$get_veff}, \code{$get_fock}, \code{$energy_elec}, \code{$energy_nuc}, \code{$nuc_grad_method} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_ovlp}, \code{$stability}, \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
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
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, ...)}}{Returns the HF/KS effective potential matrix and updates the solvent energy and potential in \code{$with_solvent} unless it is frozen; the Python result is tagged with \code{e_solvent} and \code{v_solvent}, which are lost in the R matrix.}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Returns the Fock matrix including the solvent reaction potential, computing the potentials with \code{$get_veff()} when \code{vhf} does not carry them.}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Returns \code{list(e_elec, e_coul)} with the solvent energy (and for SMD the CDS term) added to the electronic energy, and stores them in \code{$scf_summary}.}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)}}{Dipole moment calculation}
#'   \item{\code{$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$stability(...)}}{Runs the stability analysis of the underlying SCF class, including the solvent response unless the solvent is frozen, and returns its result (new orbitals, or orbitals and status flags).}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Returns a nuclear-gradient object that includes the solvent-model contribution; its \code{$kernel()} returns the gradient as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$spin_square(mo_coeff = NULL, s = NULL)}}{Spin square and multiplicity of RHF determinant}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB.  Default equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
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
#'   \item{\code{converged}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{cycles}}{(Installed default: \code{6}.)}
#'   \item{\code{damp}}{(Installed default: \code{0}.)}
#'   \item{\code{diis_space_rollback}}{(Installed default: \code{0}.)}
#'   \item{\code{disp}}{(Installed default: \code{NULL}.)}
#'   \item{\code{e_tot}}{Total energy in Hartree including the solvation energy, set by \code{$kernel()}; before that the \code{e_tot} of the SCF object passed in. [Reconstructed based on pyscf source code, tested to work.]}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.solvent.SMD} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Initialize SMD model.
#'
#' The solvent can be specified by its name, or through the attributes of the
#' SMD object (see solvent$smd$SMD).
#'
#' Examples:
#'
#' > mf <- solvent_SMD(scf_RHF(mol))
#' > mf$with_solvent$solvent <- "water"
#' > mf$kernel()
#' > sol <- solvent_SMD(mol, "toluene")
#' > mf <- solvent_SMD(scf_RHF(mol), sol)
#' > mf$kernel()
#' }
#' @seealso \code{\link{pyscf.solvent}} for an overview of all \code{solvent} wrappers; \code{pyscf_import("solvent")$SMD} for direct access to the Python object.
#' @noMd
#' @export
solvent_SMD <- function(method_or_mol, solvent_obj = NULL, dm = NULL, ...) {
  obj <- .pyscf_call("pyscf.solvent", "SMD", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
