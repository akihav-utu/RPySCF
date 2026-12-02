# Exact two-component (X2C) relativistic methods
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module x2c: Exact two-component (X2C) relativistic methods
#'
#' The Python module \code{pyscf.x2c} itself is loaded with \code{pyscf_import("x2c")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.x2c} has an R wrapper named \code{x2c_<Python name>} (4 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{x2c_RHF}}, \code{\link{x2c_RKS}} and \code{\link{x2c_UHF}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{x2c_RHF}}}{The full X2C problem (scaler + soc terms) in j-adapted spinor basis.}
#'   \item{\code{\link{x2c_RKS}}}{Kramers-restricted X2C relativistic Kohn-Sham object.}
#'   \item{\code{\link{x2c_UHF}}}{The full X2C problem (scaler + soc terms) in j-adapted spinor basis.}
#'   \item{\code{\link{x2c_UKS}}}{Two-component X2C relativistic Kohn-Sham object.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("x2c.dft")}: \code{dft}, \code{x2c}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.x2c
#' @noMd
NULL

#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis (\code{pyscf.x2c.RHF})
#'
#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis R interface to the Python object \code{pyscf.x2c.RHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.x2c.RHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("x2c")$RHF(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.x2c.x2c.RHF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.x2c.x2c.RHF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$CCSDT}, \code{$CCSDTQ}, \code{$build}, \code{$check_linear_dependency}, \code{$dump_flags}, \code{$dump_scf_summary}, \code{$energy_nuc}, \code{$get_hcore}, \code{$get_init_guess}, \code{$get_ovlp}, \code{$init_direct_scf}, \code{$sfx2c1e}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$CCSD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted CCSD}
#'   \item{\code{$CCSDT(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run CCSDT object for this mean-field object: \code{\link{cc_UCCSDT}} for UHF-type references, otherwise \code{\link{cc_RCCSDT}} (GHF-type references give an error).}
#'   \item{\code{$CCSDTQ(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run \code{\link{cc_RCCSDTQ}} object for this mean-field object; UHF- and GHF-type references give an error.}
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$Gradients()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$QCISD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted QCISD}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$apply(fn, ...)}}{Apply the fn to rest arguments:  return \code{fn(...)}}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for HF PES}
#'   \item{\code{$build(mol = NULL)}}{Runs \code{$check_sanity()} (at warning verbosity) and, when \code{direct_scf} is \code{TRUE}, sets \code{$opt} to the spinor-integral screening optimizer; returns the object itself.}
#'   \item{\code{$canonicalize(mo_coeff, mo_occ, fock = NULL)}}{Canonicalization diagonalizes the Fock matrix within occupied, open, virtual subspaces separatedly (without change occupancy)}
#'   \item{\code{$check_linear_dependency(s, verbose = NULL)}}{Returns the Kramers-paired canonical orthogonalisation matrix of the two-component overlap matrix \code{s}, dropping near-zero eigenvalues; needs the optional zquatev package, as do \code{\link{x2c_RHF}} and \code{\link{x2c_RKS}} objects.}
#'   \item{\code{$cm5_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Charge Model 5 (CM5) charges}
#'   \item{\code{$convert_from_(mf)}}{Convert the abinput mean-field object to the associated KS object}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, picture_change = TRUE, ...)}}{Dipole moment calculation with picture change correction}
#'   \item{\code{$do_disp(disp = NULL)}}{Check if dispersion correction should be applied and if the version is supported}
#'   \item{\code{$do_gcp(gcp = NULL)}}{Check if the gCP/SRB correction should be applied}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_scf_summary(verbose = 5L)}}{Prints the SCF energy summary from \code{$scf_summary} (total, nuclear, one- and two-electron, XC, gap, dispersion, solvent terms) to the output and returns \code{NULL}; prints nothing if the summary is empty.}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of Hartree-Fock energy, for given core hamiltonian and HF potential}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$from_chk(chkfile = NULL, project = NULL)}}{Read the HF results from checkpoint file, then project it to the basis defined by \code{mol}}
#'   \item{\code{$from_fcidump(filename, molpro_orbsym = FALSE)}}{Update the SCF object with the quantities defined in FCIDUMP file}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{Calculate the dispersion correction energy}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{Calculate the gCP/SRB correction energy}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron X2C Hamiltonian in the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_init_guess(mol = NULL, key = "minao", ...)}}{Returns the initial density matrix for method \code{key} (\code{\"minao\"} default, \code{\"atom\"}, \code{\"1e\"}, \code{\"huckel\"}, \code{\"sap\"}, \code{\"chk\"}, ...; unknown keys use MINAO); a non-character \code{key} is returned unchanged.}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap matrix of the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Dirac-Coulomb}
#'   \item{\code{$hirshfeld_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Hirshfeld charges}
#'   \item{\code{$init_direct_scf(mol = NULL)}}{Creates and returns the spinor two-electron integral screening optimizer (a Python \code{_VHFOpt} object) used for direct SCF.}
#'   \item{\code{$init_guess_by_1e(mol = NULL)}}{Generate initial guess density matrix from core hamiltonian}
#'   \item{\code{$init_guess_by_atom(mol = NULL)}}{Generate initial guess density matrix from superposition of atomic HF density matrix}
#'   \item{\code{$init_guess_by_chkfile(chkfile = NULL, project = NULL)}}{Read the HF results from checkpoint file, then project it to the basis defined by \code{mol}}
#'   \item{\code{$init_guess_by_huckel(mol = NULL)}}{Generate initial guess density matrix from a Huckel calculation based on occupancy averaged atomic RHF calculations, doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$init_guess_by_minao(mol = NULL)}}{Initial guess in terms of the overlap to minimal basis}
#'   \item{\code{$init_guess_by_mod_huckel(mol = NULL)}}{Generate initial guess density matrix from a Huckel calculation based on occupancy averaged atomic RHF calculations, doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$init_guess_by_sap(mol = NULL, ...)}}{Generate initial guess density matrix from a superposition of atomic potentials (SAP), doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$istype(type_code)}}{Checks if the object is an instance of the class specified by the type_code}
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm2(mo_coeff = NULL, mo_occ = NULL, ...)}}{Two-particle density matrix in AO representation}
#'   \item{\code{$mayer_bond_order(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mayer bond orders}
#'   \item{\code{$mulliken_meta(mol = NULL, dm = NULL, verbose = 5L, pre_orth_method = "ANO", s = NULL)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$mulliken_pop_meta_lowdin_ao(...)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$multigrid_numint(margin = NULL, mesh = NULL)}}{Apply the MultiGrid algorithm for XC numerical integartion}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$pop(...)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$quad_moment(mol = NULL, dm = NULL, unit = "DebyeAngstrom", origin = NULL, verbose = 3L, ...)}}{Calculates traceless quadrupole moment tensor}
#'   \item{\code{$remove_soscf()}}{Remove the SOSCF decorator}
#'   \item{\code{$reset(mol = NULL)}}{Reset mol and relevant attributes associated to the old mol object}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$sfx2c1e()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$smearing(sigma = NULL, method = "fermi", mu0 = NULL, fix_spin = FALSE)}}{Fermi-Dirac or Gaussian smearing}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE)}}{X2C-HF/X2C-KS stability analysis}
#'   \item{\code{$to_ghf()}}{Convert the input mean-field object to a GHF object}
#'   \item{\code{$to_gks(xc = "HF")}}{Convert the input mean-field object to a GKS object}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$to_ks(xc = "HF")}}{Convert the input mean-field object to an X2C-KS object}
#'   \item{\code{$to_rhf()}}{Convert the input mean-field object to a RHF/ROHF object}
#'   \item{\code{$to_rks(xc = "HF")}}{Convert the input mean-field object to a RKS/ROKS object}
#'   \item{\code{$to_uhf()}}{Convert the input mean-field object to a UHF object}
#'   \item{\code{$to_uks(xc = "HF")}}{Convert the input mean-field object to a UKS object}
#'   \item{\code{$update(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_from_chk(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_from_chk_(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$wiberg_bond_order(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Wiberg bond indices}
#'   \item{\code{$x2c()}}{Returns the object itself, which already uses the X2C Hamiltonian.}
#'   \item{\code{$x2c1e()}}{Returns the object itself, which already uses the X2C Hamiltonian.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.x2c.RHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis
#' }
#' @seealso \code{\link{pyscf.x2c}} for an overview of all \code{x2c} wrappers; \code{pyscf_import("x2c")$RHF} for direct access to the Python object.
#' @noMd
#' @export
x2c_RHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.x2c", "RHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Kramers-restricted X2C relativistic Kohn-Sham object (\code{pyscf.x2c.RKS})
#'
#' Kramers-restricted X2C relativistic Kohn-Sham object. It uses the exact two-component (X2C) Hamiltonian, for a closed-shell molecule, and needs the optional Python library \code{zquatev} (quaternion eigenvalue solver); without it, creating the object gives an error. For a calculation without \code{zquatev} use \code{\link{x2c_UKS}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.x2c.RKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.x2c.RKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("x2c")$RKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.x2c.dft.RKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.x2c.dft.RKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$CCSDT}, \code{$CCSDTQ}, \code{$build}, \code{$check_linear_dependency}, \code{$check_sanity}, \code{$define_xc_}, \code{$dump_flags}, \code{$dump_scf_summary}, \code{$energy_nuc}, \code{$get_hcore}, \code{$get_init_guess}, \code{$get_ovlp}, \code{$init_direct_scf}, \code{$reset}, \code{$sfx2c1e}, \code{$to_dks}, \code{$to_gpu}, \code{$to_ks}, \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code and tested to work; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$CCSD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted CCSD}
#'   \item{\code{$CCSDT(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run CCSDT object for this mean-field object: \code{\link{cc_UCCSDT}} for UHF-type references, otherwise \code{\link{cc_RCCSDT}} (GHF-type references give an error).}
#'   \item{\code{$CCSDTQ(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run \code{\link{cc_RCCSDTQ}} object for this mean-field object; UHF- and GHF-type references give an error.}
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$DDPCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$Gradients()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$QCISD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted QCISD}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$apply(fn, ...)}}{Apply the fn to rest arguments:  return \code{fn(...)}}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for HF PES}
#'   \item{\code{$build(mol = NULL)}}{Runs \code{$check_sanity()} (at warning verbosity) and, when \code{direct_scf} is \code{TRUE}, sets \code{$opt} to the spinor-integral screening optimizer; returns the object itself.}
#'   \item{\code{$canonicalize(mo_coeff, mo_occ, fock = NULL)}}{Canonicalization diagonalizes the Fock matrix within occupied, open, virtual subspaces separatedly (without change occupancy)}
#'   \item{\code{$check_linear_dependency(s, verbose = NULL)}}{Returns the Kramers-paired canonical orthogonalisation matrix of the two-component overlap matrix \code{s}, dropping near-zero eigenvalues; needs the optional zquatev package, as do \code{\link{x2c_RHF}} and \code{\link{x2c_RKS}} objects.}
#'   \item{\code{$check_sanity()}}{Runs the SCF sanity checks and also warns when a nonlocal (VV10) functional is combined with a dispersion correction (\code{$disp}); returns the object itself.}
#'   \item{\code{$cm5_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Charge Model 5 (CM5) charges}
#'   \item{\code{$convert_from_(mf)}}{Convert the abinput mean-field object to the associated KS object}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$ddPCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$define_xc_(description, xctype = "LDA", hyb = 0L, rsh = c(0L, 0L, 0L))}}{Defines a custom exchange-correlation functional from \code{description} (with \code{xctype}, hybrid fraction \code{hyb} and range-separation \code{rsh}) by replacing \code{$_numint}; modifies and returns the object.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$dft3c(method = "b97-3c")}}{Apply a composite 3c method (B97-3c, r2SCAN-3c or wB97X-3c) to this object}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, picture_change = TRUE, ...)}}{Dipole moment calculation with picture change correction}
#'   \item{\code{$do_disp(disp = NULL)}}{Check if dispersion correction should be applied and if the version is supported}
#'   \item{\code{$do_gcp(gcp = NULL)}}{Check if the gCP/SRB correction should be applied}
#'   \item{\code{$do_nlc()}}{Check if the object needs to do nlc calculations}
#'   \item{\code{$dump_chk(envs_or_file)}}{Serialize the SCF object and save it to the specified chkfile}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$dump_scf_summary(verbose = 5L)}}{Prints the SCF energy summary from \code{$scf_summary} (total, nuclear, one- and two-electron, XC, gap, dispersion, solvent terms) to the output and returns \code{NULL}; prints nothing if the summary is empty.}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)}}{Total Hartree-Fock energy, electronic part plus nuclear repulsion See \code{scf$hf$energy_elec} for the electron part}
#'   \item{\code{$from_chk(chkfile = NULL, project = NULL)}}{Read the HF results from checkpoint file, then project it to the basis defined by \code{mol}}
#'   \item{\code{$from_fcidump(filename, molpro_orbsym = FALSE)}}{Update the SCF object with the quantities defined in FCIDUMP file}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{Calculate the dispersion correction energy}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{Calculate the gCP/SRB correction energy}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the one-electron X2C Hamiltonian in the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_init_guess(mol = NULL, key = "minao", ...)}}{Returns the initial density matrix for method \code{key} (\code{\"minao\"} default, \code{\"atom\"}, \code{\"1e\"}, \code{\"huckel\"}, \code{\"sap\"}, \code{\"chk\"}, ...; unknown keys use MINAO); a non-character \code{key} is returned unchanged.}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap matrix of the two-component spinor basis as a complex matrix of dimension \code{mol$nao_2c()}.}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$hirshfeld_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Hirshfeld charges}
#'   \item{\code{$init_direct_scf(mol = NULL)}}{Creates and returns the spinor two-electron integral screening optimizer (a Python \code{_VHFOpt} object) used for direct SCF.}
#'   \item{\code{$init_guess_by_1e(mol = NULL)}}{Generate initial guess density matrix from core hamiltonian}
#'   \item{\code{$init_guess_by_atom(mol = NULL)}}{Generate initial guess density matrix from superposition of atomic HF density matrix}
#'   \item{\code{$init_guess_by_chkfile(chkfile = NULL, project = NULL)}}{Read the HF results from checkpoint file, then project it to the basis defined by \code{mol}}
#'   \item{\code{$init_guess_by_huckel(mol = NULL)}}{Generate initial guess density matrix from a Huckel calculation based on occupancy averaged atomic RHF calculations, doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$init_guess_by_minao(mol = NULL)}}{Initial guess in terms of the overlap to minimal basis}
#'   \item{\code{$init_guess_by_mod_huckel(mol = NULL)}}{Generate initial guess density matrix from a Huckel calculation based on occupancy averaged atomic RHF calculations, doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$init_guess_by_sap(mol = NULL, ...)}}{Generate initial guess density matrix from a superposition of atomic potentials (SAP), doi:10.1021/acs.jctc.8b01089}
#'   \item{\code{$initialize_grids(mol = NULL, dm = NULL)}}{Initialize x$grids the first time call get_veff}
#'   \item{\code{$istype(type_code)}}{Checks if the object is an instance of the class specified by the type_code}
#'   \item{\code{$kernel(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)}}{One-particle density matrix in AO representation}
#'   \item{\code{$make_rdm2(mo_coeff = NULL, mo_occ = NULL, ...)}}{Two-particle density matrix in AO representation}
#'   \item{\code{$mayer_bond_order(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mayer bond orders}
#'   \item{\code{$mulliken_meta(mol = NULL, dm = NULL, verbose = 5L, pre_orth_method = "ANO", s = NULL)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Mulliken population analysis}
#'   \item{\code{$mulliken_pop_meta_lowdin_ao(...)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$multigrid_numint(margin = NULL, mesh = NULL)}}{Apply the MultiGrid algorithm for XC numerical integartion}
#'   \item{\code{$newton()}}{Create an SOSCF object based on the mean-field object}
#'   \item{\code{$nuc_grad_method()}}{Hook to create object for analytical nuclear gradients}
#'   \item{\code{$pop(...)}}{Mulliken population analysis, based on meta-Lowdin AOs}
#'   \item{\code{$quad_moment(mol = NULL, dm = NULL, unit = "DebyeAngstrom", origin = NULL, verbose = 3L, ...)}}{Calculates traceless quadrupole moment tensor}
#'   \item{\code{$remove_soscf()}}{Remove the SOSCF decorator}
#'   \item{\code{$reset(mol = NULL)}}{Resets the object for molecule \code{mol} (or the current one) like the Hartree-Fock \code{$reset()}, and also resets \code{$grids}, \code{$nlcgrids} and \code{$second_grids}; returns the object.}
#'   \item{\code{$scf(dm0 = NULL, ...)}}{SCF main driver}
#'   \item{\code{$set_second_grids(level = 1L)}}{Assign the secondary grids for SCF linear response functions}
#'   \item{\code{$sfx2c1e()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$smearing(sigma = NULL, method = "fermi", mu0 = NULL, fix_spin = FALSE)}}{Fermi-Dirac or Gaussian smearing}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE)}}{X2C-HF/X2C-KS stability analysis}
#'   \item{\code{$to_dhf()}}{Convert the input mean-field object to a DHF object}
#'   \item{\code{$to_dks(xc = NULL)}}{Returns the object itself; in PySCF 2.15.0 a different \code{xc} is ignored (the modified copy is discarded), so set \code{$xc} directly instead.}
#'   \item{\code{$to_ghf()}}{Convert the input mean-field object to a GHF object}
#'   \item{\code{$to_gks(xc = NULL)}}{Convert the input mean-field object to a GKS object}
#'   \item{\code{$to_gpu()}}{Not implemented for this class in PySCF 2.15.0 (there is no GPU version of it); calling it raises an error.}
#'   \item{\code{$to_hf()}}{Convert the input mean-field object to an X2C-HF object}
#'   \item{\code{$to_ks(xc = NULL)}}{Returns the object itself; in PySCF 2.15.0 a different \code{xc} is ignored (the modified copy is discarded), so set \code{$xc} directly instead.}
#'   \item{\code{$to_rhf()}}{Convert the input mean-field object to a RHF/ROHF object}
#'   \item{\code{$to_rks(xc = NULL)}}{Convert the input mean-field object to a RKS/ROKS object}
#'   \item{\code{$to_uhf()}}{Convert the input mean-field object to a UHF object}
#'   \item{\code{$to_uks(xc = NULL)}}{Convert the input mean-field object to a UKS object}
#'   \item{\code{$update(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_from_chk(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$update_from_chk_(chkfile = NULL)}}{Read attributes from the chkfile then replace the attributes of current object}
#'   \item{\code{$wiberg_bond_order(mol = NULL, dm = NULL, s = NULL, verbose = 5L)}}{Wiberg bond indices}
#'   \item{\code{$x2c()}}{Returns the object itself, which already uses the X2C Hamiltonian.}
#'   \item{\code{$x2c1e()}}{Returns the object itself, which already uses the X2C Hamiltonian.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.x2c.RKS} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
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
#' @seealso \code{\link{pyscf.x2c}} for an overview of all \code{x2c} wrappers; \code{pyscf_import("x2c")$RKS} for direct access to the Python object.
#' @noMd
#' @export
x2c_RKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.x2c", "RKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis (\code{pyscf.x2c.UHF})
#'
#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis R interface to the Python object \code{pyscf.x2c.UHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.x2c.UHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("x2c")$UHF(mol)$set(...)}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.x2c.UHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The full X2C problem (scaler + soc terms) in j-adapted spinor basis
#' }
#' @seealso \code{\link{pyscf.x2c}} for an overview of all \code{x2c} wrappers; \code{pyscf_import("x2c")$UHF} for direct access to the Python object.
#' @noMd
#' @export
x2c_UHF <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.x2c", "UHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Two-component X2C relativistic Kohn-Sham object (\code{pyscf.x2c.UKS})
#'
#' Two-component X2C relativistic Kohn-Sham object. It uses the exact two-component (X2C) Hamiltonian, including scalar-relativistic and spin-orbit effects. The orbitals are complex and expanded in the j-adapted spinor basis (\code{mol$nao_2c()} functions), so \code{mo_coeff} is a complex matrix; set the functional with \code{xc} and run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.x2c.UKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.x2c.UKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("x2c")$UKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.x2c.dft.UKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.x2c.dft.UKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic part of RKS energy}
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
#'   \item{\code{xc}}{str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. (Installed default: \code{"LDA,VWN"}.)}
#'   \item{\code{nlc}}{str. 'NLC_name' for the NLC functional.  Default is '' (i.e., NULL). (Installed default: \code{""}.)}
#'   \item{\code{grids}}{Grids object. grids$level (0 - 9)  big number for large mesh grids. Default is 3 radii_adjust | dft_treutler_atomic_radii_adjust (default) | dft_becke_atomic_radii_adjust | NULL : to switch off atomic radii adjustment grids$atomic_radii | dft$radi$BRAGG_RADII  (default) | dft$radi$COVALENT_RADII | NULL : to switch off atomic radii adjustment grids$radi_method  scheme for radial grids | dft_treutler  (default) | dft_delley | dft_mura_knowles | dft_gauss_chebyshev grids$becke_scheme  weight partition function | dft_original_becke  (default) | dft_stratmann grids$prune  scheme to reduce number of grids | dft_nwchem_prune  (default) | dft_sg1_prune | dft_treutler_prune | NULL : to switch off grids pruning grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO) grids$atom_grid  Set (radial, angular) grids for particular atoms. Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial grids and 110 angular grids for H atom.}
#'   \item{\code{small_rho_cutoff}}{float. Drop grids if their contribution to total electrons smaller than this cutoff value.  Default is 1e-7. (Installed default: \code{0}.)}
#'   \item{\code{second_grids}}{Grids object. Secondary grids for SCF linear response functions (CPHF, TDDFT, second-order SCF solvers, stability analysis, etc). If set, it is used by \code{mf$gen_response} in place of \code{x$grids}. A coarser grid like level 1 is often sufficiently accurate. Default is NULL (response functions use \code{x$grids}). Easy to assign with the helper method \code{mf$set_second_grids} (level 1 by default; 'sg1' for the SG1 standard grid). See the examples in section 'PySCF documentation'. (Installed default: \code{NULL}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.x2c.UKS} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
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
#' @seealso \code{\link{pyscf.x2c}} for an overview of all \code{x2c} wrappers; \code{pyscf_import("x2c")$UKS} for direct access to the Python object.
#' @noMd
#' @export
x2c_UKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.x2c", "UKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
