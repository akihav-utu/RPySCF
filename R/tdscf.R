# Time-dependent SCF (TDHF and TDDFT)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module tdscf: Time-dependent SCF (TDHF and TDDFT)
#'
#' The Python module \code{pyscf.tdscf} itself is loaded with \code{pyscf_import("tdscf")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.tdscf} has an R wrapper named \code{tdscf_<Python name>} (14 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{tdscf_KohnShamDFT}}, \code{\link{tdscf_RPA}} and \code{\link{tdscf_TDA}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{tdscf_KohnShamDFT}}}{Kohn-Sham DFT mixin class.}
#'   \item{\code{\link{tdscf_RPA}}}{Random-phase approximation (same as TDDFT or TDHF).}
#'   \item{\code{\link{tdscf_TDA}}}{Tamm-Dancoff approximation.}
#'   \item{\code{\link{tdscf_TDDFT}}, \code{\link{tdscf_TD}}}{Time-dependent DFT or Hartree-Fock (linear response).}
#'   \item{\code{\link{tdscf_TDGHF}}}{For most methods, there are three stream functions to pipe computing stream:}
#'   \item{\code{\link{tdscf_TDGKS}}}{For most methods, there are three stream functions to pipe computing stream:}
#'   \item{\code{\link{tdscf_TDHF}}}{Time-dependent Hartree-Fock.}
#'   \item{\code{\link{tdscf_TDRHF}}}{Time-dependent Hartree-Fock.}
#'   \item{\code{\link{tdscf_TDRKS}}}{Time-dependent Hartree-Fock.}
#'   \item{\code{\link{tdscf_TDUHF}}}{For most methods, there are three stream functions to pipe computing stream:}
#'   \item{\code{\link{tdscf_TDUKS}}}{For most methods, there are three stream functions to pipe computing stream:}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{tdscf_dRPA}}}{Direct random-phase approximation (dRPA, Casida equation).}
#'   \item{\code{\link{tdscf_dTDA}}}{Direct Tamm-Dancoff approximation (dTDA).}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("tdscf.dhf")}: \code{dhf}, \code{dks}, \code{ghf}, \code{gks}, \code{rhf}, \code{rks}, \code{uhf}, \code{uks}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.tdscf
#' @noMd
NULL

#' Direct random-phase approximation (dRPA, Casida equation) (\code{pyscf.tdscf.dRPA})
#'
#' Creates a direct-RPA excited-state object for a Kohn-Sham object: TDDFT on a copy of the SCF object with the exchange-correlation functional set to \code{""} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.dRPA}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.dRPA}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Frozen orbitals, passed on to the excited-state object: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \code{NULL} keeps all orbitals active. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$dRPA} for direct access to the Python object.
#' @noMd
#' @export
tdscf_dRPA <- function(mf, frozen = NULL) {
  .pyscf_call("pyscf.tdscf", "dRPA", .supplied_args(),
              int_args = c("frozen"))
}

#' Direct Tamm-Dancoff approximation (dTDA) (\code{pyscf.tdscf.dTDA})
#'
#' Creates a direct Tamm-Dancoff (dTDA) excited-state object for a Kohn-Sham object: TDA on a copy of the SCF object with the exchange-correlation functional set to \code{""} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.dTDA}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.dTDA}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Frozen orbitals, passed on to the excited-state object: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \code{NULL} keeps all orbitals active. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$dTDA} for direct access to the Python object.
#' @noMd
#' @export
tdscf_dTDA <- function(mf, frozen = NULL) {
  .pyscf_call("pyscf.tdscf", "dTDA", .supplied_args(),
              int_args = c("frozen"))
}

#' Kohn-Sham DFT mixin class (\code{pyscf.tdscf.KohnShamDFT})
#'
#' Kohn-Sham DFT mixin class: the part shared by all Kohn-Sham objects (restricted, unrestricted, relativistic). It adds the exchange-correlation settings \code{xc}, \code{nlc}, \code{omega}, \code{grids} and \code{nlcgrids} (see the arguments) and the methods to compute the XC energy and potential. It cannot be created on its own: use \code{\link{dft_RKS}}, \code{\link{dft_UKS}}, \code{\link{dft_ROKS}}, \code{\link{dft_GKS}} or \code{\link{x2c_UKS}}, whose objects are all KohnShamDFT instances. \code{pyscf.dft.KohnShamDFT}, \code{pyscf.tddft.KohnShamDFT} and \code{pyscf.tdscf.KohnShamDFT} are the same Python class (\code{pyscf.dft.rks.KohnShamDFT}); in Python it is used with \code{isinstance(mf, KohnShamDFT)} to tell DFT from Hartree-Fock objects. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.KohnShamDFT}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.KohnShamDFT} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$KohnShamDFT(xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.rks.KohnShamDFT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.rks.KohnShamDFT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$check_sanity}, \code{$define_xc_}, \code{$dump_flags}, \code{$reset}, \code{$to_gpu} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$check_sanity()}}{Runs the SCF sanity checks and also warns when a nonlocal (VV10) functional is combined with a dispersion correction (\code{$disp}); returns the object itself.}
#'   \item{\code{$define_xc_(description, xctype = "LDA", hyb = 0L, rsh = c(0L, 0L, 0L))}}{Defines a custom exchange-correlation functional from \code{description} (with \code{xctype}, hybrid fraction \code{hyb} and range-separation \code{rsh}) by replacing \code{$_numint}; modifies and returns the object.}
#'   \item{\code{$dft3c(method = "b97-3c")}}{Apply a composite 3c method (B97-3c, r2SCAN-3c or wB97X-3c) to this object}
#'   \item{\code{$do_nlc()}}{Check if the object needs to do nlc calculations}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$initialize_grids(mol = NULL, dm = NULL)}}{Initialize x$grids the first time call get_veff}
#'   \item{\code{$reset(mol = NULL)}}{Resets the object for molecule \code{mol} (or the current one) like the Hartree-Fock \code{$reset()}, and also resets \code{$grids}, \code{$nlcgrids} and \code{$second_grids}; returns the object.}
#'   \item{\code{$set_second_grids(level = 1L)}}{Assign the secondary grids for SCF linear response functions}
#'   \item{\code{$to_ghf()}}{Convert the input mean-field object to a GHF object}
#'   \item{\code{$to_gks(xc = NULL)}}{Convert the input mean-field object to a GKS object}
#'   \item{\code{$to_gpu()}}{Not implemented for this class in PySCF 2.15.0 (there is no GPU version of it); calling it raises an error.}
#'   \item{\code{$to_hf()}}{Convert the input KS object to the associated HF object}
#'   \item{\code{$to_rhf()}}{Convert the input mean-field object to a RHF/ROHF object}
#'   \item{\code{$to_rks(xc = NULL)}}{Convert the input mean-field object to a RKS/ROKS object}
#'   \item{\code{$to_uhf()}}{Convert the input mean-field object to a UHF object}
#'   \item{\code{$to_uks(xc = NULL)}}{Convert the input mean-field object to a UKS object}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.KohnShamDFT} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Attributes for Kohn-Sham DFT:
#'     xc : str
#'         'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
#'     nlc : str
#'         'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
#'     omega : float
#'         Omega of the range-separated Coulomb operator e^\{-omega r_\{12\}^2\} / r_\{12\}
#'     grids : Grids object
#'         grids$level (0 - 9)  big number for large mesh grids. Default is 3
#'
#'         radii_adjust
#'             | dft_treutler_atomic_radii_adjust (default)
#'             | dft_becke_atomic_radii_adjust
#'             | NULL : to switch off atomic radii adjustment
#'
#'         grids$atomic_radii
#'             | dft$radi$BRAGG_RADII  (default)
#'             | dft$radi$COVALENT_RADII
#'             | NULL : to switch off atomic radii adjustment
#'
#'         grids$radi_method  scheme for radial grids
#'             | dft_treutler  (default)
#'             | dft_delley
#'             | dft_mura_knowles
#'             | dft_gauss_chebyshev
#'
#'         grids$becke_scheme  weight partition function
#'             | dft_original_becke  (default)
#'             | dft_stratmann
#'
#'         grids$prune  scheme to reduce number of grids
#'             | dft_nwchem_prune  (default)
#'             | dft_sg1_prune
#'             | dft_treutler_prune
#'             | NULL : to switch off grids pruning
#'
#'         grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)
#'
#'         grids$atom_grid  Set (radial, angular) grids for particular atoms.
#'         Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial
#'         grids and 110 angular grids for H atom.
#'
#'     small_rho_cutoff : float
#'         Drop grids if their contribution to total electrons smaller than
#'         this cutoff value.  Default is 1e-7.
#'
#'     second_grids : Grids object
#'         Secondary grids for SCF linear response functions (CPHF, TDDFT,
#'         second-order SCF solvers, stability analysis, etc). If set, it is
#'         used by mf$gen_response in place of x$grids. A coarser
#'         grid like level 1 is often sufficiently accurate.
#'         Default is NULL (response functions use x$grids).
#'         Easy to assign with the helper method mf$set_second_grids
#'         (level 1 by default; 'sg1' for the SG1 standard grid).
#'
#'         > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
#'         > mf <- dft_RKS(mol)$run()
#'         > mf$set_second_grids(1L)
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
#' > mf <- dft_RKS(mol)
#' > mf$xc <- "b3lyp"
#' > mf$kernel()
#' -76.415443079840458
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$KohnShamDFT} for direct access to the Python object.
#' @noMd
#' @export
tdscf_KohnShamDFT <- function(xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.tdscf", "KohnShamDFT", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Random-phase approximation (same as TDDFT or TDHF) (\code{pyscf.tdscf.RPA})
#'
#' Same as \code{\link{tdscf_TDDFT}}: creates a TDDFT object for a Kohn-Sham object or a TDHF (RPA) object for a Hartree-Fock object. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.RPA}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.RPA}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$RPA(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Frozen orbitals: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \code{NULL} keeps all orbitals active. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rhf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rhf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$get_init_guess}, \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Abosolute accuracy for eigenvalues in Davidson diagonalization. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$RPA} for direct access to the Python object.
#' @noMd
#' @export
tdscf_RPA <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "RPA", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Tamm-Dancoff approximation (\code{pyscf.tdscf.TDA})
#'
#' Creates a Tamm-Dancoff (TDA) excited-state object for an HF or DFT object; ROHF/ROKS objects are first converted to UHF/UKS. Run it with \code{$kernel()}; excitation energies (Hartree) are in \code{$e}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.TDA}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.TDA}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDA(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen int or list. Orbitals indices to be frozen during the TDDFT diagonalization. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rhf.TDA} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rhf.TDA} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$init_guess}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute Ax}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Deprecated alias of \code{$get_init_guess()}: writes a deprecation warning to the output and returns the initial-guess matrix of trial vectors (one row per vector, one column per occupied-virtual pair).}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDA diagonalization solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Convergence is achieved when the norm of the residual for a state is below this threshold. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{frozen}}{int or list. Orbitals indices to be frozen during the TDDFT diagonalization. (Installed default: \code{NULL}.)}
#'   \item{\code{wfnsym}}{str. The irrep name. (Installed default: \code{NULL}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDA} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDA <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDA", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Time-dependent DFT or Hartree-Fock (linear response) (\code{pyscf.tdscf.TDDFT})
#'
#' Creates a TDDFT excited-state object for a Kohn-Sham object (ROKS is first converted to UKS; for a functional without hybrid exchange a Casida TDDFT object), or a TDHF object (\code{\link{tdscf_TDHF}}) for a Hartree-Fock object. Run it with \code{$kernel()}; excitation energies (Hartree) are in \code{$e}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.TDDFT}.
#' The same Python object is also available as \code{TD} (R: \code{tdscf_TD}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.TDDFT}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDDFT(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Frozen orbitals: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \code{NULL} keeps all orbitals active. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rhf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rhf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$get_init_guess}, \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Abosolute accuracy for eigenvalues in Davidson diagonalization. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDDFT} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDDFT <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDDFT", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' @rdname tdscf_TDDFT
#' @export
tdscf_TD <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TD", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' For most methods, there are three stream functions to pipe computing stream: (\code{pyscf.tdscf.TDGHF})
#'
#' For most methods, there are three stream functions to pipe computing stream: R interface to the Python object \code{pyscf.tdscf.TDGHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDGHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDGHF(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \code{n} freezes the \code{n} lowest spin orbitals, e.g. \code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \code{list(0L)}), freezes those. A single number is always read as a count. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.ghf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.ghf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_init_guess}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen}, \code{$to_gpu} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Returns the initial-guess matrix for the TDHF/TDDFT eigenvectors, one row per trial vector (at least \code{nstates}): single excitations X in the first half of the columns and zeros (Y) in the second half; with \code{return_symmetry = TRUE} a list of the matrix and the irreps (\code{NULL} without symmetry).}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Not implemented for this class in PySCF 2.15.0 (there is no GPU version of it); calling it raises an error.}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nstates}}{(Installed default: \code{3}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDGHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For most methods, there are three stream functions to pipe computing stream:
#'
#' 1 .set_ function to update object attributes, eg
#' mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5
#'
#' 2 .run function to execute the kernel function (the function arguments
#' are passed to kernel function).  If keyword arguments is given, it will first
#' call .set function to update object attributes then execute the kernel
#' function.  Eg
#' mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)
#'
#' 3 .apply function to apply the given function/class to the current object
#' (function arguments and keyword arguments are passed to the given function).
#' Eg
#' mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
#' mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDGHF} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDGHF <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDGHF", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' For most methods, there are three stream functions to pipe computing stream: (\code{pyscf.tdscf.TDGKS})
#'
#' For most methods, there are three stream functions to pipe computing stream: R interface to the Python object \code{pyscf.tdscf.TDGKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDGKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDGKS(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \code{n} freezes the \code{n} lowest spin orbitals, e.g. \code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \code{list(0L)}), freezes those. A single number is always read as a count. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.gks.TDDFT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.gks.TDDFT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_init_guess}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen}, \code{$to_gpu} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Returns the initial-guess matrix for the TDHF/TDDFT eigenvectors, one row per trial vector (at least \code{nstates}): single excitations X in the first half of the columns and zeros (Y) in the second half; with \code{return_symmetry = TRUE} a list of the matrix and the irreps (\code{NULL} without symmetry).}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Not implemented for this class in PySCF 2.15.0 (there is no GPU version of it); calling it raises an error.}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nstates}}{(Installed default: \code{3}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDGKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For most methods, there are three stream functions to pipe computing stream:
#'
#' 1 .set_ function to update object attributes, eg
#' mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5
#'
#' 2 .run function to execute the kernel function (the function arguments
#' are passed to kernel function).  If keyword arguments is given, it will first
#' call .set function to update object attributes then execute the kernel
#' function.  Eg
#' mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)
#'
#' 3 .apply function to apply the given function/class to the current object
#' (function arguments and keyword arguments are passed to the given function).
#' Eg
#' mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
#' mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDGKS} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDGKS <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDGKS", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Time-dependent Hartree-Fock (\code{pyscf.tdscf.TDHF})
#'
#' Creates a TDHF (full RPA) excited-state object for a Hartree-Fock object; ROHF is first converted to UHF, DFT objects give an error. Run it with \code{$kernel()}; excitation energies (Hartree) are in \code{$e}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.tdscf.TDHF}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.tdscf.TDHF}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDHF(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Frozen orbitals: an integer \code{n} freezes the \code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \code{NULL} keeps all orbitals active. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rhf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rhf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$get_init_guess}, \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Abosolute accuracy for eigenvalues in Davidson diagonalization. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDHF} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDHF <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDHF", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Time-dependent Hartree-Fock (\code{pyscf.tdscf.TDRHF})
#'
#' Time-dependent Hartree-Fock R interface to the Python object \code{pyscf.tdscf.TDRHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDRHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDRHF(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Orbitals excluded from the excitation space: an integer \code{n} freezes the \code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \code{c(0L, 1L)}) or a list (e.g. \code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rhf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rhf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$get_init_guess}, \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Abosolute accuracy for eigenvalues in Davidson diagonalization. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDRHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Time-dependent Hartree-Fock
#'
#' Attributes:
#'     conv_tol : float
#'         Abosolute accuracy for eigenvalues in Davidson diagonalization.
#'         Default is 1e-5.
#'     nstates : int
#'         Number of TD states to be computed. Default is 3.
#'
#' Saved results:
#'
#'     converged : bool
#'         Diagonalization converged or not
#'     e : 1D array
#'         excitation energy for each excited state.
#'     xy : A list of two 2D arrays
#'         The two 2D arrays are Excitation coefficients X (shape [nocc,nvir])
#'         and de-excitation coefficients Y (shape [nocc,nvir]) for each
#'         excited state.  (X,Y) are normalized to 1/2 in RHF/RKS methods and
#'         normalized to 1 for UHF/UKS methods. In the TDA calculation, Y = 0.
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDRHF} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDRHF <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDRHF", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Time-dependent Hartree-Fock (\code{pyscf.tdscf.TDRKS})
#'
#' Time-dependent Hartree-Fock R interface to the Python object \code{pyscf.tdscf.TDRKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDRKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDRKS(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Orbitals excluded from the excitation space: an integer \code{n} freezes the \code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \code{c(0L, 1L)}) or a list (e.g. \code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.rks.TDDFT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.rks.TDDFT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$get_init_guess}, \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the singlet or triplet excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the restricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Generate initial guess for TDA}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{conv_tol}}{float. Abosolute accuracy for eigenvalues in Davidson diagonalization. Default is 1e-5. (Installed default: \code{1e-05}.)}
#'   \item{\code{nstates}}{int. Number of TD states to be computed. Default is 3. (Installed default: \code{3}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDRKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Time-dependent Hartree-Fock
#'
#' Attributes:
#'     conv_tol : float
#'         Abosolute accuracy for eigenvalues in Davidson diagonalization.
#'         Default is 1e-5.
#'     nstates : int
#'         Number of TD states to be computed. Default is 3.
#'
#' Saved results:
#'
#'     converged : bool
#'         Diagonalization converged or not
#'     e : 1D array
#'         excitation energy for each excited state.
#'     xy : A list of two 2D arrays
#'         The two 2D arrays are Excitation coefficients X (shape [nocc,nvir])
#'         and de-excitation coefficients Y (shape [nocc,nvir]) for each
#'         excited state.  (X,Y) are normalized to 1/2 in RHF/RKS methods and
#'         normalized to 1 for UHF/UKS methods. In the TDA calculation, Y = 0.
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDRKS} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDRKS <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDRKS", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' For most methods, there are three stream functions to pipe computing stream: (\code{pyscf.tdscf.TDUHF})
#'
#' For most methods, there are three stream functions to pipe computing stream: R interface to the Python object \code{pyscf.tdscf.TDUHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDUHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDUHF(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Orbitals excluded from the excitation space: an integer \code{n} freezes the \code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \code{$kernel()} fails). A single number is always read as a count. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.uhf.TDHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.uhf.TDHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_init_guess}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main alpha and beta orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Returns the initial-guess matrix for the TDHF/TDDFT eigenvectors, one row per trial vector (at least \code{nstates}): alpha and beta single excitations X in the first half of the columns and zeros (Y) in the second half; with \code{return_symmetry = TRUE} a list of the matrix and the irreps (\code{NULL} without symmetry).}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nstates}}{(Installed default: \code{3}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDUHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For most methods, there are three stream functions to pipe computing stream:
#'
#' 1 .set_ function to update object attributes, eg
#' mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5
#'
#' 2 .run function to execute the kernel function (the function arguments
#' are passed to kernel function).  If keyword arguments is given, it will first
#' call .set function to update object attributes then execute the kernel
#' function.  Eg
#' mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)
#'
#' 3 .apply function to apply the given function/class to the current object
#' (function arguments and keyword arguments are passed to the given function).
#' Eg
#' mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
#' mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDUHF} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDUHF <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDUHF", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' For most methods, there are three stream functions to pipe computing stream: (\code{pyscf.tdscf.TDUKS})
#'
#' For most methods, there are three stream functions to pipe computing stream: R interface to the Python object \code{pyscf.tdscf.TDUKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.tdscf.TDUKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{frozen} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("tdscf")$TDUKS(mf, frozen)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param frozen Orbitals excluded from the excitation space: an integer \code{n} freezes the \code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \code{$kernel()} fails). A single number is always read as a count. \code{NULL} freezes none. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.tdscf.uks.TDDFT} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.tdscf.uks.TDDFT} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$Gradients}, \code{$analyze}, \code{$dump_flags}, \code{$get_init_guess}, \code{$get_precond}, \code{$nuc_grad_method}, \code{$oscillator_strength}, \code{$set_frozen} reconstructed from the PySCF source code and tested to work; of \code{$to_gpu} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$Gradients()}}{Creates the excited-state gradient object (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$analyze(verbose = NULL)}}{Prints the excitation energies (eV), wavelengths (nm) and oscillator strengths of the computed states and, at \code{verbose} 4 or higher, the main alpha and beta orbital excitations and transition dipole moments; returns the object.}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for TDA/TDHF/TDDFT PES}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)}}{Add solvent model in TDDFT calculations}
#'   \item{\code{$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Dipole spectral function}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$gen_response(...)}}{Generate linear response function to compute A*x}
#'   \item{\code{$gen_vind(mf = NULL)}}{Generate function to compute}
#'   \item{\code{$get_ab(mf = NULL, frozen = NULL)}}{A and B matrices for TDDFT response function}
#'   \item{\code{$get_frozen_mask()}}{Get boolean mask for the unrestricted reference orbitals}
#'   \item{\code{$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)}}{Returns the initial-guess matrix for the TDHF/TDDFT eigenvectors, one row per trial vector (at least \code{nstates}): alpha and beta single excitations X in the first half of the columns and zeros (Y) in the second half; with \code{return_symmetry = TRUE} a list of the matrix and the irreps (\code{NULL} without symmetry).}
#'   \item{\code{$get_nto(state = 1L, threshold = 0.3, verbose = NULL)}}{Natural transition orbital analysis}
#'   \item{\code{$get_precond(hdiag)}}{Returns the Davidson preconditioner for the diagonal \code{hdiag}: a function of \code{(x, e)} returning \code{x / (hdiag - (e - $level_shift))}, with denominators below 1e-8 in magnitude set to 1e-8.}
#'   \item{\code{$kernel(x0 = NULL, nstates = NULL)}}{TDHF diagonalization with non-Hermitian eigenvalue solver}
#'   \item{\code{$nuc_grad_method()}}{Returns the excited-state gradient object, as \code{$Gradients()} does (an error for density-fitted SCF objects); its \code{$kernel(state = )} returns the gradient of excited state \code{state} (default 1, the lowest) as a matrix with one row per atom (Hartree/Bohr).}
#'   \item{\code{$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)}}{Returns a numeric vector of the oscillator strengths of the excited states, in the length gauge (2/3 e |<0|r|n>|^2) or with \code{gauge = "velocity"} in the velocity gauge (\code{order} > 0 adds multipole corrections).}
#'   \item{\code{$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)}}{Photoabsorption cross section}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$set_frozen(method = "auto", window = c(-1000.0, 1000.0))}}{Sets \code{frozen} in place and returns the object: \code{method = "auto"} freezes the chemical core orbitals (counted in spin orbitals for generalized methods), \code{method = "window"} the orbitals with energies (Hartree) outside \code{window}, as 0-based indices.}
#'   \item{\code{$to_gpu()}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$transition_dipole(xy = NULL)}}{Transition dipole moments in the length gauge}
#'   \item{\code{$transition_magnetic_dipole(xy = NULL)}}{Transition magnetic dipole moments (imaginary part only)}
#'   \item{\code{$transition_magnetic_quadrupole(xy = NULL)}}{Transition magnetic quadrupole moments (imaginary part only)}
#'   \item{\code{$transition_octupole(xy = NULL)}}{Transition octupole moments in the length gauge}
#'   \item{\code{$transition_quadrupole(xy = NULL)}}{Transition quadrupole moments in the length gauge}
#'   \item{\code{$transition_velocity_dipole(xy = NULL)}}{Transition dipole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_octupole(xy = NULL)}}{Transition octupole moments in the velocity gauge (imaginary part only)}
#'   \item{\code{$transition_velocity_quadrupole(xy = NULL)}}{Transition quadrupole moments in the velocity gauge (imaginary part only)}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the excitation energies and vectors (\code{"tddft/e"} and \code{"tddft/xy"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{conv_tol}}{(Installed default: \code{1e-05}.)}
#'   \item{\code{converged}}{(Installed default: \code{NULL}.)}
#'   \item{\code{deg_eia_thresh}}{(Installed default: \code{0.001}.)}
#'   \item{\code{e}}{(Installed default: \code{NULL}.)}
#'   \item{\code{exclude_nlc}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{max_cycle}}{(Installed default: \code{100}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nstates}}{(Installed default: \code{3}.)}
#'   \item{\code{positive_eig_threshold}}{(Installed default: \code{0.001}.)}
#'   \item{\code{singlet}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{wfnsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xy}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.tdscf.TDUKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For most methods, there are three stream functions to pipe computing stream:
#'
#' 1 .set_ function to update object attributes, eg
#' mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5
#'
#' 2 .run function to execute the kernel function (the function arguments
#' are passed to kernel function).  If keyword arguments is given, it will first
#' call .set function to update object attributes then execute the kernel
#' function.  Eg
#' mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)
#'
#' 3 .apply function to apply the given function/class to the current object
#' (function arguments and keyword arguments are passed to the given function).
#' Eg
#' mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
#' mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)
#' }
#' @seealso \code{\link{pyscf.tdscf}} for an overview of all \code{tdscf} wrappers; \code{pyscf_import("tdscf")$TDUKS} for direct access to the Python object.
#' @noMd
#' @export
tdscf_TDUKS <- function(mf, frozen = NULL, ...) {
  obj <- .pyscf_call("pyscf.tdscf", "TDUKS", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
