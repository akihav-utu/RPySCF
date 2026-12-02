# Density functional theory (Kohn-Sham)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module dft: Density functional theory (Kohn-Sham)
#'
#' The Python module \code{pyscf.dft} itself is loaded with \code{pyscf_import("dft")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.dft} has an R wrapper named \code{dft_<Python name>} (32 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{dft_DKS}}, \code{\link{dft_GKS}} and \code{\link{dft_GKS3C}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{dft_DKS}}}{Kramers unrestricted Dirac-Kohn-Sham.}
#'   \item{\code{\link{dft_GKS}}}{Generalized Kohn-Sham.}
#'   \item{\code{\link{dft_GKS3C}}}{Generalized Kohn-ShamCreate a GKS object with the composite 3c method applied.}
#'   \item{\code{\link{dft_Grids}}}{Atomic grids for DFT numerical integration.}
#'   \item{\code{\link{dft_KohnShamDFT}}}{Kohn-Sham DFT mixin class.}
#'   \item{\code{\link{dft_KS}}, \code{\link{dft_DFT}}}{A wrap function to create DFT object (RKS or UKS).}
#'   \item{\code{\link{dft_RDKS}}}{Kramers restricted Dirac-Kohn-Sham.}
#'   \item{\code{\link{dft_RKS}}}{Restricted Kohn-Sham SCF base class.}
#'   \item{\code{\link{dft_RKS3C}}}{Restricted Kohn-Sham SCF base class.}
#'   \item{\code{\link{dft_RKSpU}}}{DFT+U for RKS.}
#'   \item{\code{\link{dft_ROKS}}}{Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the...}
#'   \item{\code{\link{dft_ROKS3C}}}{Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the...}
#'   \item{\code{\link{dft_UDKS}}}{Kramers unrestricted Dirac-Kohn-Sham.}
#'   \item{\code{\link{dft_UKS}}}{Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the attributes.}
#'   \item{\code{\link{dft_UKS3C}}}{Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the...}
#'   \item{\code{\link{dft_UKSpU}}}{UKSpU class adapted for PBCs with k-point sampling.}
#'   \item{\code{\link{dft_X2C}}, \code{\link{dft_X2C_KS}}}{X2C Kohn-Sham.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{dft_becke_atomic_radii_adjust}}}{Becke atomic radii adjust function.}
#'   \item{\code{\link{dft_delley}}}{B.}
#'   \item{\code{\link{dft_density_fit}}}{Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e...}
#'   \item{\code{\link{dft_gauss_chebyshev}}}{Gauss-Chebyshev [JCP 108, 3226 (1998); DOI:10.1063/1.475719) radial grids.}
#'   \item{\code{\link{dft_mura_knowles}}}{Mura-Knowles [JCP 104, 9848 (1996); DOI:10.1063/1.471749] log3 quadrature radial grids.}
#'   \item{\code{\link{dft_nwchem_prune}}}{NWChem.}
#'   \item{\code{\link{dft_original_becke}}}{Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033.}
#'   \item{\code{\link{dft_sg1_prune}}}{SG1, CPL, 209, 506.}
#'   \item{\code{\link{dft_stratmann}}}{Stratmann, Scuseria, Frisch.}
#'   \item{\code{\link{dft_treutler_ahlrichs}}, \code{\link{dft_treutler}}}{Treutler-Ahlrichs [JCP 102, 346 (1995); DOI:10.1063/1.469408] (M4) radial grids.}
#'   \item{\code{\link{dft_treutler_atomic_radii_adjust}}}{Treutler atomic radii adjust function: [JCP 102, 346 (1995); DOI:10.1063/1.469408].}
#'   \item{\code{\link{dft_treutler_prune}}}{Treutler-Ahlrichs.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("dft.LebedevGrid")}: \code{LebedevGrid}, \code{dft3c}, \code{dks}, \code{gen_grid}, \code{gks}, \code{gks_symm}, \code{grid}, \code{libxc}, \code{numint}, \code{numint2c}, \code{r_numint}, \code{radi}, \code{rks}, \code{rks_symm}, \code{rkspu}, \code{roks}, \code{uks}, \code{uks_symm}, \code{ukspu}, \code{xc}, \code{xc_deriv}, \code{xcfun}.
#'
#' @section Constants:
#' Module-level constants, read as \code{pyscf_import("dft")$NAME}: \code{BRAGG_RADII}, \code{COVALENT_RADII}, \code{XC}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.dft
#' @noMd
NULL

#' Becke atomic radii adjust function (\code{pyscf.dft.becke_atomic_radii_adjust})
#'
#' Becke atomic radii adjust function R interface to the Python object \code{pyscf.dft.becke_atomic_radii_adjust}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.becke_atomic_radii_adjust} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atomic_radii Numeric 1-d array of atomic radii indexed by nuclear charge: the radius of the element with charge Z is at 0-based position Z (R element Z + 1), e.g. a numeric vector \code{r} (sent to Python as a 1-d array). Only the ratios of the radii of the atoms of \code{mol} enter the Becke size adjustment g + a (1 - g^2) of the returned function, with a = (R_j/R_i - R_i/R_j)/4 limited to [-0.5, 0.5] for atoms i, j (0-based). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.becke_atomic_radii_adjust} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Becke atomic radii adjust function
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$becke_atomic_radii_adjust} for direct access to the Python object.
#' @noMd
#' @export
dft_becke_atomic_radii_adjust <- function(mol, atomic_radii) {
  .pyscf_call("pyscf.dft", "becke_atomic_radii_adjust", .supplied_args())
}

#' B (\code{pyscf.dft.delley})
#'
#' B. Delley radial grids. Ref. JCP 104, 9848 (1996); DOI:10.1063/1.471749. log2 algorithm R interface to the Python object \code{pyscf.dft.delley}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.delley} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{n} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param n Integer. Number of radial grid points; the points lie between 0 and the outermost radius of 12 Bohr, which is the last point. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.delley} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' B. Delley radial grids. Ref. JCP 104, 9848 (1996); DOI:10.1063/1.471749. log2 algorithm
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$delley} for direct access to the Python object.
#' @noMd
#' @export
dft_delley <- function(n, ...) {
  .pyscf_call("pyscf.dft", "delley", .supplied_args(),
              int_args = c("n"))
}

#' Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e... (\code{pyscf.dft.density_fit})
#'
#' Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e integrals. R interface to the Python object \code{pyscf.dft.density_fit}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.density_fit} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param obj Object with a \code{density_fit} method: an SCF object (e.g. from \code{\link{scf_RHF}} or \code{\link{dft_RKS}}), an MCSCF object or a post-HF object (e.g. from \code{\link{mp_MP2}}). The function returns \code{obj$density_fit(...)}, a density-fitted version of it; further arguments (e.g. \code{auxbasis}) are passed on through \code{...}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.density_fit} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Given SCF/MCSCF or post-HF object, use density fitting technique to
#' approximate the 2e integrals.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$density_fit} for direct access to the Python object.
#' @noMd
#' @export
dft_density_fit <- function(obj, ...) {
  .pyscf_call("pyscf.dft", "density_fit", .supplied_args())
}

#' Kramers unrestricted Dirac-Kohn-Sham (\code{pyscf.dft.DKS})
#'
#' Creates a Dirac-Kohn-Sham (four-component relativistic DFT) object for the molecule \code{mol}: a \code{\link{dft_RDKS}} object if the optional zquatev library is available and \code{mol$spin} is 0, otherwise a \code{\link{dft_UDKS}} object. Run it with \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.dft.DKS}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.dft.DKS}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$DKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{screening}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{ssss_approx}}{(Installed default: \code{"Visscher"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{with_breit}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_gaunt}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_ssss}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$DKS} for direct access to the Python object.
#' @noMd
#' @export
dft_DKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "DKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Gauss-Chebyshev [JCP 108, 3226 (1998); DOI:10.1063/1.475719) radial grids (\code{pyscf.dft.gauss_chebyshev})
#'
#' Gauss-Chebyshev [JCP 108, 3226 (1998); DOI:10.1063/1.475719) radial grids R interface to the Python object \code{pyscf.dft.gauss_chebyshev}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.gauss_chebyshev} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{n} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param n Integer. Number of radial grid points. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.gauss_chebyshev} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Gauss-Chebyshev [JCP 108, 3226 (1998); DOI:10.1063/1.475719) radial grids
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$gauss_chebyshev} for direct access to the Python object.
#' @noMd
#' @export
dft_gauss_chebyshev <- function(n, ...) {
  .pyscf_call("pyscf.dft", "gauss_chebyshev", .supplied_args(),
              int_args = c("n"))
}

#' Generalized Kohn-Sham (\code{pyscf.dft.GKS})
#'
#' Generalized Kohn-Sham R interface to the Python object \code{pyscf.dft.GKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.GKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$GKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{with_soc}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.GKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generalized Kohn-Sham
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$GKS} for direct access to the Python object.
#' @noMd
#' @export
dft_GKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "GKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Generalized Kohn-ShamCreate a GKS object with the composite 3c method applied (\code{pyscf.dft.GKS3C})
#'
#' Generalized Kohn-ShamCreate a GKS object with the composite 3c method applied. R interface to the Python object \code{pyscf.dft.GKS3C}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.GKS3C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$GKS3C(mol, method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param method Character. Name of the composite 3c method: \code{"b97-3c"} (B97 functional with D3(BJ) dispersion and SRB corrections, def2-mTZVP basis), \code{"r2scan-3c"} (r2SCAN with D4 dispersion and gCP corrections, def2-mTZVPP basis) or \code{"wb97x-3c"} (based on wB97X-V with D4 dispersion, vDZP basis with ECPs; needs the optional Python package basis_set_exchange). Case-insensitive; \code{"_"} may replace \code{"-"}. The basis set and \code{xc} of the object are set from it, so \code{mol} must use the default basis (STO-3G) or a basis of a 3c method; other names raise an error. Running the calculation needs the optional Python package pyscf-dispersion. [Taken from pyscf help prose]. PySCF default: \code{"b97-3c"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lib.misc.DFT3CGKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lib.misc.DFT3CGKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{method3c}}{str. The name of the composite 3c method (b97-3c, r2scan-3c or wb97x-3c). (Installed default: \code{"b97-3c"}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{with_soc}}{(Installed default: \code{NULL}.)}
#'   \item{\code{xc}}{(Installed default: \code{"b97-3c"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.GKS3C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generalized Kohn-ShamCreate a GKS object with the composite 3c method applied.
#'
#' See dft$dft3c$dft3c for the supported methods.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$GKS3C} for direct access to the Python object.
#' @noMd
#' @export
dft_GKS3C <- function(mol, method = "b97-3c", ...) {
  obj <- .pyscf_call("pyscf.dft", "GKS3C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Atomic grids for DFT numerical integration (\code{pyscf.dft.Grids})
#'
#' Atomic grids for DFT numerical integration R interface to the Python object \code{pyscf.dft.Grids}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.Grids} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$Grids(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.gen_grid.Grids} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.gen_grid.Grids} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$build}, \code{$dump_flags} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$build(mol = NULL, with_non0tab = FALSE, sort_grids = TRUE, ...)}}{Generates the atomic grids and Becke partitioning, sets \code{$coords} (n x 3 matrix), \code{$weights}, \code{$atm_idx} and \code{$quadrature_weights} (and \code{$non0tab} if \code{with_non0tab = TRUE}), and returns the Grids object.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$gen_atomic_grids(mol = NULL, atom_grid = NULL, radi_method = NULL, level = NULL, prune = NULL, ...)}}{Generate radial and angular grids for each atom within a molecule}
#'   \item{\code{$gen_partition(mol, atom_grids_tab = NULL, radii_adjust = NULL, atomic_radii = <array>, becke_scheme = <function>, concat = TRUE)}}{Generate the mesh grid coordinates and weights for DFT numerical integration}
#'   \item{\code{$get_partition(mol, atom_grids_tab = NULL, radii_adjust = NULL, atomic_radii = <array>, becke_scheme = <function>, concat = TRUE)}}{Generate the mesh grid coordinates and weights for DFT numerical integration}
#'   \item{\code{$kernel(mol = NULL, with_non0tab = FALSE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_mask(mol = NULL, coords = NULL, relativity = 0L, shls_slice = NULL, cutoff = NULL, verbose = NULL)}}{Mask to indicate whether a shell is ignorable on grids}
#'   \item{\code{$prune_by_density_(rho, threshold = 0L)}}{Prune grids if the electron density on the grid is small}
#'   \item{\code{$reset(mol = NULL)}}{Reset mol and clean up relevant attributes for scanner mode}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{level}}{int. To control the number of radial and angular grids. Large number leads to large mesh grids. The default level 3 corresponds to (50,302) for H, He; (75,302) for second row; (80~105,434) for rest. Grids settings at other levels can be found in dft$gen_grid$RAD_GRIDS and dft$gen_grid$ANG_ORDER. (Installed default: \code{3}.)}
#'   \item{\code{atomic_radii}}{1D array. | dft$radi$BRAGG_RADII  (default) | dft$radi$COVALENT_RADII | NULL : to switch off atomic radii adjustment.}
#'   \item{\code{symmetry}}{bool. whether to symmetrize mesh grids (TODO). (Installed default: \code{FALSE}.)}
#'   \item{\code{atom_grid}}{dict. Set (radial, angular) grids for particular atoms. Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial grids and 110 angular grids for H atom.}
#'   \item{\code{alignment}}{(Installed default: \code{8}.)}
#'   \item{\code{atm_idx}}{(Installed default: \code{NULL}.)}
#'   \item{\code{coords}}{(Installed default: \code{NULL}.)}
#'   \item{\code{cutoff}}{(Installed default: \code{1e-15}.)}
#'   \item{\code{non0tab}}{(Installed default: \code{NULL}.)}
#'   \item{\code{quadrature_weights}}{(Installed default: \code{NULL}.)}
#'   \item{\code{screen_index}}{(Installed default: \code{NULL}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{weights}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.Grids} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Atomic grids for DFT numerical integration
#'
#' Attributes for Grids:
#'     level : int
#'         To control the number of radial and angular grids. Large number
#'         leads to large mesh grids. The default level 3 corresponds to
#'         (50,302) for H, He;
#'         (75,302) for second row;
#'         (80~105,434) for rest.
#'
#'         Grids settings at other levels can be found in
#'         dft$gen_grid$RAD_GRIDS and dft$gen_grid$ANG_ORDER
#'
#'     atomic_radii : 1D array
#'         | dft$radi$BRAGG_RADII  (default)
#'         | dft$radi$COVALENT_RADII
#'         | NULL : to switch off atomic radii adjustment
#'
#'     radii_adjust : function(mol, atomic_radii) => (function(atom_id, atom_id, g) => array_like_g)
#'         Function to adjust atomic radii, can be one of
#'         | dft_treutler_atomic_radii_adjust
#'         | dft_becke_atomic_radii_adjust
#'         | NULL : to switch off atomic radii adjustment
#'
#'     radi_method : function(n) => (rad_grids, rad_weights)
#'         scheme for radial grids, can be one of
#'         | dft_treutler  (default)
#'         | dft_delley
#'         | dft_mura_knowles
#'         | dft_gauss_chebyshev
#'
#'     becke_scheme : function(v) => array_like_v
#'         weight partition function, can be one of
#'         | dft_original_becke  (default)
#'         | dft_stratmann
#'
#'     prune : function(nuc, rad_grids, n_ang) => list_n_ang_for_each_rad_grid
#'         scheme to reduce number of grids, can be one of
#'         | dft_nwchem_prune  (default)
#'         | dft_sg1_prune
#'         | dft_treutler_prune
#'         | NULL : to switch off grid pruning
#'
#'     symmetry : bool
#'         whether to symmetrize mesh grids (TODO)
#'
#'     atom_grid : dict
#'         Set (radial, angular) grids for particular atoms.
#'         Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial
#'         grids and 110 angular grids for H atom.
#'
#' Saved results:
#'     coords : ndarray
#'         Coordinates of the integration grids.
#'     weights : ndarray
#'         Integration weights of the integration grids.
#'
#' Intermediate Attributes (These attributes are generated during calculations
#' and should not be modified. Additionally, they may not be compatible between
#' GPU and CPU implementations):
#'     non0tab :
#'         The important grids for each AO shell.
#'     screen_index :
#'         An estimation of the AO values on the grids.
#'     atm_idx :
#'         Atom ID for each grid.
#'     quadrature_weights :
#'         Volume of each grid, not scaled by the Becke partitioning.
#'
#' Examples:
#'
#'     > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1")
#'     > grids <- dft_Grids(mol)
#'     > grids$level <- 4
#'     > grids$build()
#'
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$Grids} for direct access to the Python object.
#' @noMd
#' @export
dft_Grids <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.dft", "Grids", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Kohn-Sham DFT mixin class (\code{pyscf.dft.KohnShamDFT})
#'
#' Kohn-Sham DFT mixin class: the part shared by all Kohn-Sham objects (restricted, unrestricted, relativistic). It adds the exchange-correlation settings \code{xc}, \code{nlc}, \code{omega}, \code{grids} and \code{nlcgrids} (see the arguments) and the methods to compute the XC energy and potential. It cannot be created on its own: use \code{\link{dft_RKS}}, \code{\link{dft_UKS}}, \code{\link{dft_ROKS}}, \code{\link{dft_GKS}} or \code{\link{x2c_UKS}}, whose objects are all KohnShamDFT instances. \code{pyscf.dft.KohnShamDFT}, \code{pyscf.tddft.KohnShamDFT} and \code{pyscf.tdscf.KohnShamDFT} are the same Python class (\code{pyscf.dft.rks.KohnShamDFT}); in Python it is used with \code{isinstance(mf, KohnShamDFT)} to tell DFT from Hartree-Fock objects. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.dft.KohnShamDFT}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.KohnShamDFT} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$KohnShamDFT(xc)$set(...)}.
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
#' Docstring of \code{pyscf.dft.KohnShamDFT} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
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
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$KohnShamDFT} for direct access to the Python object.
#' @noMd
#' @export
dft_KohnShamDFT <- function(xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "KohnShamDFT", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' A wrap function to create DFT object (RKS or UKS) (\code{pyscf.dft.KS})
#'
#' A wrap function to create DFT object (RKS or UKS). R interface to the Python object \code{pyscf.dft.KS}.
#' The same Python object is also available as \code{DFT} (R: \code{dft_DFT}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.KS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$KS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.KS} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' A wrap function to create DFT object (RKS or UKS).
#'
#' Restricted Kohn-Sham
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
#'     Attributes for Kohn-Sham DFT:
#'         xc : str
#'             'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
#'         nlc : str
#'             'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
#'         omega : float
#'             Omega of the range-separated Coulomb operator e^\{-omega r_\{12\}^2\} / r_\{12\}
#'         grids : Grids object
#'             grids$level (0 - 9)  big number for large mesh grids. Default is 3
#'
#'             radii_adjust
#'                 | dft_treutler_atomic_radii_adjust (default)
#'                 | dft_becke_atomic_radii_adjust
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$atomic_radii
#'                 | dft$radi$BRAGG_RADII  (default)
#'                 | dft$radi$COVALENT_RADII
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$radi_method  scheme for radial grids
#'                 | dft_treutler  (default)
#'                 | dft_delley
#'                 | dft_mura_knowles
#'                 | dft_gauss_chebyshev
#'
#'             grids$becke_scheme  weight partition function
#'                 | dft_original_becke  (default)
#'                 | dft_stratmann
#'
#'             grids$prune  scheme to reduce number of grids
#'                 | dft_nwchem_prune  (default)
#'                 | dft_sg1_prune
#'                 | dft_treutler_prune
#'                 | NULL : to switch off grids pruning
#'
#'             grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)
#'
#'             grids$atom_grid  Set (radial, angular) grids for particular atoms.
#'             Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial
#'             grids and 110 angular grids for H atom.
#'
#'         small_rho_cutoff : float
#'             Drop grids if their contribution to total electrons smaller than
#'             this cutoff value.  Default is 1e-7.
#'
#'         second_grids : Grids object
#'             Secondary grids for SCF linear response functions (CPHF, TDDFT,
#'             second-order SCF solvers, stability analysis, etc). If set, it is
#'             used by mf$gen_response in place of x$grids. A coarser
#'             grid like level 1 is often sufficiently accurate.
#'             Default is NULL (response functions use x$grids).
#'             Easy to assign with the helper method mf$set_second_grids
#'             (level 1 by default; 'sg1' for the SG1 standard grid).
#'
#'             > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
#'             > mf <- dft_RKS(mol)$run()
#'             > mf$set_second_grids(1L)
#'
#'     Examples:
#'
#'     > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
#'     > mf <- dft_RKS(mol)
#'     > mf$xc <- "b3lyp"
#'     > mf$kernel()
#'     -76.415443079840458
#'
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$KS} for direct access to the Python object.
#' @noMd
#' @export
dft_KS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "KS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname dft_KS
#' @export
dft_DFT <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "DFT", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Mura-Knowles [JCP 104, 9848 (1996); DOI:10.1063/1.471749] log3 quadrature radial grids (\code{pyscf.dft.mura_knowles})
#'
#' Mura-Knowles [JCP 104, 9848 (1996); DOI:10.1063/1.471749] log3 quadrature radial grids R interface to the Python object \code{pyscf.dft.mura_knowles}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.mura_knowles} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{n}, \code{charge} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param n Integer. Number of radial grid points. [Reconstructed based on pyscf source code, tested to work.]
#' @param charge Nuclear charge of the atom. For Li, Be, Na, Mg, K and Ca (charges 3, 4, 11, 12, 19, 20) the radial scale factor is 7 instead of 5.2, which gives a more extended grid; any other value (or \code{NULL}) uses 5.2. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.mura_knowles} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Mura-Knowles [JCP 104, 9848 (1996); DOI:10.1063/1.471749] log3 quadrature radial grids
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$mura_knowles} for direct access to the Python object.
#' @noMd
#' @export
dft_mura_knowles <- function(n, charge = NULL, ...) {
  .pyscf_call("pyscf.dft", "mura_knowles", .supplied_args(),
              int_args = c("n", "charge"))
}

#' NWChem (\code{pyscf.dft.nwchem_prune})
#'
#' NWChem R interface to the Python object \code{pyscf.dft.nwchem_prune}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.nwchem_prune} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{nuc}, \code{n_ang} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nuc int. Nuclear charge.
#' @param rads 1D array. Grid coordinates on radical axis.
#' @param n_ang int. Max number of grids over angular part.
#' @param radii 1D array. radii (in Bohr) for atoms in periodic table. PySCF default: \code{array([3.77945036, 0.66140414, 2.64561657, 2.74010288, 1....}.
#' @return A list has the same length as rads. The list element is the number of grids over angular part for each radial grid.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.nwchem_prune} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' NWChem
#'
#' Args:
#'     nuc : int
#'         Nuclear charge.
#'
#'     rads : 1D array
#'         Grid coordinates on radical axis.
#'
#'     n_ang : int
#'         Max number of grids over angular part.
#'
#' Kwargs:
#'     radii : 1D array
#'         radii (in Bohr) for atoms in periodic table
#'
#' Returns:
#'     A list has the same length as rads. The list element is the number of
#'     grids over angular part for each radial grid.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$nwchem_prune} for direct access to the Python object.
#' @noMd
#' @export
dft_nwchem_prune <- function(nuc, rads, n_ang, radii = NULL) {
  .pyscf_call("pyscf.dft", "nwchem_prune", .supplied_args(),
              int_args = c("nuc", "n_ang"))
}

#' Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033 (\code{pyscf.dft.original_becke})
#'
#' Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033 R interface to the Python object \code{pyscf.dft.original_becke}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.original_becke} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param g Not used: the function has an empty body and returns \code{NULL}. It serves as a marker: as \code{grids$becke_scheme} (the default of the DFT integration grids) it selects PySCF's compiled implementation of Becke's atomic partition, which computes the elliptical coordinate differences internally. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.original_becke} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$original_becke} for direct access to the Python object.
#' @noMd
#' @export
dft_original_becke <- function(g) {
  .pyscf_call("pyscf.dft", "original_becke", .supplied_args())
}

#' Kramers restricted Dirac-Kohn-Sham (\code{pyscf.dft.RDKS})
#'
#' Kramers restricted Dirac-Kohn-Sham R interface to the Python object \code{pyscf.dft.RDKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.RDKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$RDKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.dks.RDKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.dks.RDKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$CCSDT}, \code{$CCSDTQ}, \code{$TDA}, \code{$TDDFT}, \code{$build}, \code{$check_linear_dependency}, \code{$check_sanity}, \code{$define_xc_}, \code{$dump_flags}, \code{$dump_scf_summary}, \code{$energy_nuc}, \code{$get_hcore}, \code{$get_init_guess}, \code{$get_ovlp}, \code{$init_direct_scf}, \code{$reset}, \code{$sfx2c1e}, \code{$to_dks}, \code{$to_ks} reconstructed from the PySCF source code and tested to work; of \code{$x2c}, \code{$x2c1e} reconstructed from the PySCF source code, not tested; of \code{$density_fit} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$CCSD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted CCSD}
#'   \item{\code{$CCSDT(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run CCSDT object for this mean-field object: \code{\link{cc_UCCSDT}} for UHF-type references, otherwise \code{\link{cc_RCCSDT}} (GHF-type references give an error).}
#'   \item{\code{$CCSDTQ(frozen = NULL, mo_coeff = NULL, mo_occ = NULL, compact_tamps = TRUE)}}{Returns a new, not yet run \code{\link{cc_RCCSDTQ}} object for this mean-field object; UHF- and GHF-type references give an error.}
#'   \item{\code{$COSX(auxbasis = NULL, with_df = NULL, pjs = FALSE)}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals}
#'   \item{\code{$DDCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$Gradients(...)}}{Unrestricted Dirac-Hartree-Fock gradients}
#'   \item{\code{$PCM(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$QCISD(frozen = NULL, mo_coeff = NULL, mo_occ = NULL)}}{restricted QCISD}
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Embedding the one-electron (non-relativistic) potential generated by MM point charges into QM Hamiltonian}
#'   \item{\code{$TDA(...)}}{Creates a Tamm-Dancoff time-dependent Dirac-Kohn-Sham object (Python class \code{pyscf.tdscf.dks.TDA}) for this SCF object; run it with \code{$kernel()}.}
#'   \item{\code{$TDDFT(...)}}{Creates a full (RPA-type) time-dependent Dirac-Kohn-Sham object (Python class \code{pyscf.tdscf.dks.TDDFT}) for this SCF object; run it with \code{$kernel()}.}
#'   \item{\code{$analyze(verbose = NULL)}}{Analyze the given SCF object:  print orbital energies, occupancies; print orbital coefficients; Mulliken population analysis; Diople moment}
#'   \item{\code{$apply(fn, ...)}}{Apply the fn to rest arguments:  return \code{fn(...)}}
#'   \item{\code{$as_scanner()}}{Generating a scanner/solver for HF PES}
#'   \item{\code{$build(mol = NULL)}}{Runs \code{$check_sanity()} when \code{verbose} is at least the warning level and returns the object itself; no integrals or orbitals are computed.}
#'   \item{\code{$canonicalize(mo_coeff, mo_occ, fock = NULL)}}{Canonicalization diagonalizes the Fock matrix within occupied, open, virtual subspaces separatedly (without change occupancy)}
#'   \item{\code{$check_linear_dependency(s, verbose = NULL)}}{Returns the Kramers-paired canonical orthogonalisation matrix of the four-component overlap matrix \code{s}, dropping near-zero eigenvalues; needs the optional zquatev package, as do \code{\link{dft_RDKS}} objects.}
#'   \item{\code{$check_sanity()}}{Runs the SCF sanity checks and also warns when a nonlocal (VV10) functional is combined with a dispersion correction (\code{$disp}); returns the object itself.}
#'   \item{\code{$cm5_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Charge Model 5 (CM5) charges}
#'   \item{\code{$convert_from_(mf)}}{Convert the abinput mean-field object to the associated KS object}
#'   \item{\code{$ddCOSMO(solvent_obj = NULL, dm = NULL)}}{Add solvent model to SCF (HF and DFT) method}
#'   \item{\code{$define_xc_(description, xctype = "LDA", hyb = 0L, rsh = c(0L, 0L, 0L))}}{Defines a custom exchange-correlation functional from \code{description} (with \code{xctype}, hybrid fraction \code{hyb} and range-separation \code{rsh}) by replacing \code{$_numint}; modifies and returns the object.}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)}}{Returns a new copy of this mean-field object that builds the Coulomb and exchange matrices with density fitting (auxiliary basis \code{auxbasis}, default chosen from the orbital basis; \code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.}
#'   \item{\code{$dft3c(method = "b97-3c")}}{Apply a composite 3c method (B97-3c, r2SCAN-3c or wB97X-3c) to this object}
#'   \item{\code{$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, ...)}}{Dipole moment calculation}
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
#'   \item{\code{$gen_response(mo_coeff = NULL, mo_occ = NULL, dm0 = NULL, with_j = TRUE, hermi = 0L, max_memory = NULL, with_nlc = TRUE, grids = NULL)}}{Generate a function to compute the product of DHF response function and DHF density matrices}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{Calculate the dispersion correction energy}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{Calculate the gCP/SRB correction energy}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the four-component Dirac core Hamiltonian (large- and small-component blocks) of \code{mol} (default: the molecule of the object) as a complex matrix of dimension 2 * \code{mol$nao_2c()}.}
#'   \item{\code{$get_init_guess(mol = NULL, key = "minao", ...)}}{Returns the initial density matrix for method \code{key} (\code{\"minao\"} default, \code{\"atom\"}, \code{\"1e\"}, \code{\"huckel\"}, \code{\"sap\"}, \code{\"chk\"}, ...; unknown keys use MINAO); a non-character \code{key} is returned unchanged.}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute J matrices for all input density matrices}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)}}{Compute K matrices for all input density matrices}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the four-component overlap matrix of \code{mol} as a complex block-diagonal matrix of dimension 2 * \code{mol$nao_2c()}: spinor overlap (large component) and kinetic metric divided by twice the squared speed of light (small component).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional}
#'   \item{\code{$hirshfeld_charges(mol = NULL, dm = NULL, grids = NULL, verbose = 5L)}}{Hirshfeld charges}
#'   \item{\code{$init_direct_scf(mol = NULL)}}{Creates and returns a list of five integral-screening optimizers for direct SCF: LLLL, SSLL and SSSS Coulomb, and Gaunt LSLS and LSSL (\code{NULL} unless \code{with_gaunt = TRUE}).}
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
#'   \item{\code{$scf(dm0 = NULL)}}{SCF main driver}
#'   \item{\code{$set_second_grids(level = 1L)}}{Assign the secondary grids for SCF linear response functions}
#'   \item{\code{$sfx2c1e()}}{Not implemented for this class in PySCF 2.15.0; calling it raises an error.}
#'   \item{\code{$smearing(sigma = NULL, method = "fermi", mu0 = NULL, fix_spin = FALSE)}}{Fermi-Dirac or Gaussian smearing}
#'   \item{\code{$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)}}{DHF/DKS stability analysis}
#'   \item{\code{$to_dhf()}}{Convert the input mean-field object to a DHF object}
#'   \item{\code{$to_dks(xc = NULL)}}{Returns the object itself; in PySCF 2.15.0 a different \code{xc} is ignored (the modified copy is discarded), so set \code{$xc} directly instead.}
#'   \item{\code{$to_ghf()}}{Convert the input mean-field object to a GHF object}
#'   \item{\code{$to_gks(xc = NULL)}}{Convert the input mean-field object to a GKS object}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$to_hf()}}{Convert the input mean-field object to a DHF object}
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
#'   \item{\code{$x2c()}}{Returns a new two-component X2C Kohn-Sham object (\code{\link{x2c_RKS}}) with the settings of this object, not yet run; like \code{\link{dft_RDKS}} itself, it requires the optional zquatev library.}
#'   \item{\code{$x2c1e()}}{Returns a new two-component X2C Kohn-Sham object (\code{\link{x2c_RKS}}) with the settings of this object, not yet run; like \code{\link{dft_RDKS}} itself, it requires the optional zquatev library.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.RDKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Kramers restricted Dirac-Kohn-Sham
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$RDKS} for direct access to the Python object.
#' @noMd
#' @export
dft_RDKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "RDKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted Kohn-Sham SCF base class (\code{pyscf.dft.RKS})
#'
#' Restricted Kohn-Sham SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.dft.RKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.RKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$RKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.RKS} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Restricted Kohn-Sham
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
#'     Attributes for Kohn-Sham DFT:
#'         xc : str
#'             'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
#'         nlc : str
#'             'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
#'         omega : float
#'             Omega of the range-separated Coulomb operator e^\{-omega r_\{12\}^2\} / r_\{12\}
#'         grids : Grids object
#'             grids$level (0 - 9)  big number for large mesh grids. Default is 3
#'
#'             radii_adjust
#'                 | dft_treutler_atomic_radii_adjust (default)
#'                 | dft_becke_atomic_radii_adjust
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$atomic_radii
#'                 | dft$radi$BRAGG_RADII  (default)
#'                 | dft$radi$COVALENT_RADII
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$radi_method  scheme for radial grids
#'                 | dft_treutler  (default)
#'                 | dft_delley
#'                 | dft_mura_knowles
#'                 | dft_gauss_chebyshev
#'
#'             grids$becke_scheme  weight partition function
#'                 | dft_original_becke  (default)
#'                 | dft_stratmann
#'
#'             grids$prune  scheme to reduce number of grids
#'                 | dft_nwchem_prune  (default)
#'                 | dft_sg1_prune
#'                 | dft_treutler_prune
#'                 | NULL : to switch off grids pruning
#'
#'             grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)
#'
#'             grids$atom_grid  Set (radial, angular) grids for particular atoms.
#'             Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial
#'             grids and 110 angular grids for H atom.
#'
#'         small_rho_cutoff : float
#'             Drop grids if their contribution to total electrons smaller than
#'             this cutoff value.  Default is 1e-7.
#'
#'         second_grids : Grids object
#'             Secondary grids for SCF linear response functions (CPHF, TDDFT,
#'             second-order SCF solvers, stability analysis, etc). If set, it is
#'             used by mf$gen_response in place of x$grids. A coarser
#'             grid like level 1 is often sufficiently accurate.
#'             Default is NULL (response functions use x$grids).
#'             Easy to assign with the helper method mf$set_second_grids
#'             (level 1 by default; 'sg1' for the SG1 standard grid).
#'
#'             > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
#'             > mf <- dft_RKS(mol)$run()
#'             > mf$set_second_grids(1L)
#'
#'     Examples:
#'
#'     > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
#'     > mf <- dft_RKS(mol)
#'     > mf$xc <- "b3lyp"
#'     > mf$kernel()
#'     -76.415443079840458
#'
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$RKS} for direct access to the Python object.
#' @noMd
#' @export
dft_RKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "RKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted Kohn-Sham SCF base class (\code{pyscf.dft.RKS3C})
#'
#' Restricted Kohn-Sham SCF base class.   non-relativistic RHF. R interface to the Python object \code{pyscf.dft.RKS3C}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.RKS3C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$RKS3C(mol, method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param method Character. Name of the composite 3c method: \code{"b97-3c"} (B97 functional with D3(BJ) dispersion and SRB corrections, def2-mTZVP basis), \code{"r2scan-3c"} (r2SCAN with D4 dispersion and gCP corrections, def2-mTZVPP basis) or \code{"wb97x-3c"} (based on wB97X-V with D4 dispersion, vDZP basis with ECPs; needs the optional Python package basis_set_exchange). Case-insensitive; \code{"_"} may replace \code{"-"}. The basis set and \code{xc} of the object are set from it, so \code{mol} must use the default basis (STO-3G) or a basis of a 3c method; other names raise an error. Running the calculation needs the optional Python package pyscf-dispersion. [Taken from pyscf help prose]. PySCF default: \code{"b97-3c"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lib.misc.DFT3CRKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lib.misc.DFT3CRKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{method3c}}{str. The name of the composite 3c method (b97-3c, r2scan-3c or wb97x-3c). (Installed default: \code{"b97-3c"}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"b97-3c"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.RKS3C} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Restricted Kohn-Sham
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
#'     Attributes for Kohn-Sham DFT:
#'         xc : str
#'             'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
#'         nlc : str
#'             'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
#'         omega : float
#'             Omega of the range-separated Coulomb operator e^\{-omega r_\{12\}^2\} / r_\{12\}
#'         grids : Grids object
#'             grids$level (0 - 9)  big number for large mesh grids. Default is 3
#'
#'             radii_adjust
#'                 | dft_treutler_atomic_radii_adjust (default)
#'                 | dft_becke_atomic_radii_adjust
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$atomic_radii
#'                 | dft$radi$BRAGG_RADII  (default)
#'                 | dft$radi$COVALENT_RADII
#'                 | NULL : to switch off atomic radii adjustment
#'
#'             grids$radi_method  scheme for radial grids
#'                 | dft_treutler  (default)
#'                 | dft_delley
#'                 | dft_mura_knowles
#'                 | dft_gauss_chebyshev
#'
#'             grids$becke_scheme  weight partition function
#'                 | dft_original_becke  (default)
#'                 | dft_stratmann
#'
#'             grids$prune  scheme to reduce number of grids
#'                 | dft_nwchem_prune  (default)
#'                 | dft_sg1_prune
#'                 | dft_treutler_prune
#'                 | NULL : to switch off grids pruning
#'
#'             grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)
#'
#'             grids$atom_grid  Set (radial, angular) grids for particular atoms.
#'             Eg, grids$atom_grid = \{'H': (20,110)\} will generate 20 radial
#'             grids and 110 angular grids for H atom.
#'
#'         small_rho_cutoff : float
#'             Drop grids if their contribution to total electrons smaller than
#'             this cutoff value.  Default is 1e-7.
#'
#'         second_grids : Grids object
#'             Secondary grids for SCF linear response functions (CPHF, TDDFT,
#'             second-order SCF solvers, stability analysis, etc). If set, it is
#'             used by mf$gen_response in place of x$grids. A coarser
#'             grid like level 1 is often sufficiently accurate.
#'             Default is NULL (response functions use x$grids).
#'             Easy to assign with the helper method mf$set_second_grids
#'             (level 1 by default; 'sg1' for the SG1 standard grid).
#'
#'             > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
#'             > mf <- dft_RKS(mol)$run()
#'             > mf$set_second_grids(1L)
#'
#'     Examples:
#'
#'     > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
#'     > mf <- dft_RKS(mol)
#'     > mf$xc <- "b3lyp"
#'     > mf$kernel()
#'     -76.415443079840458
#'     Create a RKS object with the composite 3c method applied.
#'
#'     Examples:
#'
#'     > mf <- mol$RKS3C()$density_fit()$run()
#'     > mf <- mol$RKS3C(method = "r2scan-3c")$density_fit()$run()
#'
#'     See dft$dft3c$dft3c for the supported methods.
#'
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$RKS3C} for direct access to the Python object.
#' @noMd
#' @export
dft_RKS3C <- function(mol, method = "b97-3c", ...) {
  obj <- .pyscf_call("pyscf.dft", "RKS3C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' DFT+U for RKS (\code{pyscf.dft.RKSpU})
#'
#' Creates a restricted Kohn-Sham DFT+U object (Dudarev's DFT+U with a Hubbard U correction on local orbitals) for the molecule \code{mol}. Further named arguments of the constructor are \code{U_idx} (a list whose entries are AO index vectors or labels such as \code{"Ni 3d"} of the corrected local orbitals), \code{U_val} (effective U-J values in eV, one per \code{U_idx} entry; give a single value as a list, e.g. \code{list(5)}, because a bare number gives an error), \code{C_ao_lo} (custom local orbital coefficients) and \code{minao_ref} (default \code{"MINAO"}). Run it with \code{$kernel()}. [Taken from pyscf help prose] R interface to the Python object \code{pyscf.dft.RKSpU}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.dft.RKSpU}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$RKSpU(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.rkspu.RKSpU} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.rkspu.RKSpU} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional + Hubbard U terms for RKS+U}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{F = h^\{core\} + V^\{HF\}}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Label the occupancies for each orbital}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(h, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic energy for RKSpU}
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
#'   \item{\code{C_ao_lo}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{alpha}}{(Installed default: \code{NULL}.)}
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
#'   \item{\code{minao_ref}}{(Installed default: \code{"MINAO"}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$RKSpU} for direct access to the Python object.
#' @noMd
#' @export
dft_RKSpU <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "RKSpU", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the... (\code{pyscf.dft.ROKS})
#'
#' Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the attributes R interface to the Python object \code{pyscf.dft.ROKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.ROKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$ROKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.ROKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Restricted open-shell Kohn-Sham
#' See pyscf/dft/rks.py RKS class for the usage of the attributes
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$ROKS} for direct access to the Python object.
#' @noMd
#' @export
dft_ROKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "ROKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the... (\code{pyscf.dft.ROKS3C})
#'
#' Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the usage of the attributesCreate a ROKS object with the composite 3c method applied. R interface to the Python object \code{pyscf.dft.ROKS3C}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.ROKS3C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$ROKS3C(mol, method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param method Character. Name of the composite 3c method: \code{"b97-3c"} (B97 functional with D3(BJ) dispersion and SRB corrections, def2-mTZVP basis), \code{"r2scan-3c"} (r2SCAN with D4 dispersion and gCP corrections, def2-mTZVPP basis) or \code{"wb97x-3c"} (based on wB97X-V with D4 dispersion, vDZP basis with ECPs; needs the optional Python package basis_set_exchange). Case-insensitive; \code{"_"} may replace \code{"-"}. The basis set and \code{xc} of the object are set from it, so \code{mol} must use the default basis (STO-3G) or a basis of a 3c method; other names raise an error. Running the calculation needs the optional Python package pyscf-dispersion. [Taken from pyscf help prose]. PySCF default: \code{"b97-3c"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lib.misc.DFT3CROKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lib.misc.DFT3CROKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{method3c}}{str. The name of the composite 3c method (b97-3c, r2scan-3c or wb97x-3c). (Installed default: \code{"b97-3c"}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"b97-3c"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.ROKS3C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Restricted open-shell Kohn-Sham
#' See pyscf/dft/rks.py RKS class for the usage of the attributesCreate a ROKS object with the composite 3c method applied.
#'
#' See dft$dft3c$dft3c for the supported methods.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$ROKS3C} for direct access to the Python object.
#' @noMd
#' @export
dft_ROKS3C <- function(mol, method = "b97-3c", ...) {
  obj <- .pyscf_call("pyscf.dft", "ROKS3C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' SG1, CPL, 209, 506 (\code{pyscf.dft.sg1_prune})
#'
#' SG1, CPL, 209, 506 R interface to the Python object \code{pyscf.dft.sg1_prune}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.sg1_prune} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{nuc}, \code{n_ang} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nuc int. Nuclear charge.
#' @param rads 1D array. Grid coordinates on radical axis.
#' @param n_ang int. Max number of grids over angular part.
#' @param radii 1D array. radii (in Bohr) for atoms in periodic table. PySCF default: \code{array([1.    , 1.    , 0.5882, 3.0769, 2.0513, 1.5385, 1....}.
#' @return A list has the same length as rads. The list element is the number of grids over angular part for each radial grid.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.sg1_prune} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' SG1, CPL, 209, 506
#'
#' Args:
#'     nuc : int
#'         Nuclear charge.
#'
#'     rads : 1D array
#'         Grid coordinates on radical axis.
#'
#'     n_ang : int
#'         Max number of grids over angular part.
#'
#' Kwargs:
#'     radii : 1D array
#'         radii (in Bohr) for atoms in periodic table
#'
#' Returns:
#'     A list has the same length as rads. The list element is the number of
#'     grids over angular part for each radial grid.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$sg1_prune} for direct access to the Python object.
#' @noMd
#' @export
dft_sg1_prune <- function(nuc, rads, n_ang, radii = NULL) {
  .pyscf_call("pyscf.dft", "sg1_prune", .supplied_args(),
              int_args = c("nuc", "n_ang"))
}

#' Stratmann, Scuseria, Frisch (\code{pyscf.dft.stratmann})
#'
#' Stratmann, Scuseria, Frisch. CPL, 257, 213 (1996); DOI:10.1016/0009-2614(96)00600-8 R interface to the Python object \code{pyscf.dft.stratmann}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.stratmann} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param g Numeric vector of the elliptical coordinate differences mu (between -1 and 1) of the atomic partition; the function is applied to them. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.stratmann} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Stratmann, Scuseria, Frisch. CPL, 257, 213 (1996); DOI:10.1016/0009-2614(96)00600-8
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$stratmann} for direct access to the Python object.
#' @noMd
#' @export
dft_stratmann <- function(g) {
  .pyscf_call("pyscf.dft", "stratmann", .supplied_args())
}

#' Treutler-Ahlrichs [JCP 102, 346 (1995); DOI:10.1063/1.469408] (M4) radial grids (\code{pyscf.dft.treutler_ahlrichs})
#'
#' Treutler-Ahlrichs [JCP 102, 346 (1995); DOI:10.1063/1.469408] (M4) radial grids R interface to the Python object \code{pyscf.dft.treutler_ahlrichs}.
#' The same Python object is also available as \code{treutler} (R: \code{dft_treutler}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.treutler_ahlrichs} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{n} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param n Integer. Number of radial grid points; they are returned in increasing order of the radius. [Reconstructed based on pyscf source code, tested to work.]
#' @param chg Integer. Nuclear charge of the atom; it selects the atom-specific scaling factor xi of Treutler and Ahlrichs (e.g. 0.8 for H, 0.9 for He, 1.8 for Li), by which all radii are scaled. If the module setting \code{ATOM_SPECIFIC_TREUTLER_GRIDS} of pyscf.dft.radi is switched off, xi = 1 for every atom and \code{chg} has no effect. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.treutler_ahlrichs} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Treutler-Ahlrichs [JCP 102, 346 (1995); DOI:10.1063/1.469408] (M4) radial grids
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$treutler_ahlrichs} for direct access to the Python object.
#' @noMd
#' @export
dft_treutler_ahlrichs <- function(n, chg, ...) {
  .pyscf_call("pyscf.dft", "treutler_ahlrichs", .supplied_args(),
              int_args = c("n"))
}

#' @rdname dft_treutler_ahlrichs
#' @export
dft_treutler <- function(n, chg, ...) {
  .pyscf_call("pyscf.dft", "treutler", .supplied_args(),
              int_args = c("n"))
}

#' Treutler atomic radii adjust function: [JCP 102, 346 (1995); DOI:10.1063/1.469408] (\code{pyscf.dft.treutler_atomic_radii_adjust})
#'
#' Treutler atomic radii adjust function: [JCP 102, 346 (1995); DOI:10.1063/1.469408] R interface to the Python object \code{pyscf.dft.treutler_atomic_radii_adjust}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.treutler_atomic_radii_adjust} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atomic_radii Numeric 1-d array of atomic radii indexed by nuclear charge: the radius of the element with charge Z is at 0-based position Z (R element Z + 1), e.g. a numeric vector \code{r} (sent to Python as a 1-d array). Only the ratios of the square roots of the radii of the atoms of \code{mol} enter the Treutler size adjustment g + a (1 - g^2) of the returned function, with a = (s_j/s_i - s_i/s_j)/4 limited to [-0.5, 0.5], s = sqrt(R), for atoms i, j (0-based). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.treutler_atomic_radii_adjust} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Treutler atomic radii adjust function: [JCP 102, 346 (1995); DOI:10.1063/1.469408]
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$treutler_atomic_radii_adjust} for direct access to the Python object.
#' @noMd
#' @export
dft_treutler_atomic_radii_adjust <- function(mol, atomic_radii) {
  .pyscf_call("pyscf.dft", "treutler_atomic_radii_adjust", .supplied_args())
}

#' Treutler-Ahlrichs (\code{pyscf.dft.treutler_prune})
#'
#' Treutler-Ahlrichs R interface to the Python object \code{pyscf.dft.treutler_prune}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.treutler_prune} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{nuc}, \code{n_ang} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nuc int. Nuclear charge.
#' @param rads 1D array. Grid coordinates on radical axis.
#' @param n_ang int. Max number of grids over angular part.
#' @param radii Not used by the function; accepted for compatibility with the other pruning functions. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return A list has the same length as rads. The list element is the number of grids over angular part for each radial grid.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.treutler_prune} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Treutler-Ahlrichs
#'
#' Args:
#'     nuc : int
#'         Nuclear charge.
#'
#'     rads : 1D array
#'         Grid coordinates on radical axis.
#'
#'     n_ang : int
#'         Max number of grids over angular part.
#'
#' Returns:
#'     A list has the same length as rads. The list element is the number of
#'     grids over angular part for each radial grid.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$treutler_prune} for direct access to the Python object.
#' @noMd
#' @export
dft_treutler_prune <- function(nuc, rads, n_ang, radii = NULL) {
  .pyscf_call("pyscf.dft", "treutler_prune", .supplied_args(),
              int_args = c("nuc", "n_ang"))
}

#' Kramers unrestricted Dirac-Kohn-Sham (\code{pyscf.dft.UDKS})
#'
#' Kramers unrestricted Dirac-Kohn-Sham R interface to the Python object \code{pyscf.dft.UDKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.UDKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$UDKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{screening}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{ssss_approx}}{(Installed default: \code{"Visscher"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{with_breit}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_gaunt}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{with_ssss}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.UDKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Kramers unrestricted Dirac-Kohn-Sham
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$UDKS} for direct access to the Python object.
#' @noMd
#' @export
dft_UDKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "UDKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the attributes (\code{pyscf.dft.UKS})
#'
#' Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the attributes R interface to the Python object \code{pyscf.dft.UKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.UKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$UKS(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.UKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unrestricted Kohn-Sham
#' See pyscf/dft/rks.py RKS class for document of the attributes
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$UKS} for direct access to the Python object.
#' @noMd
#' @export
dft_UKS <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "UKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the... (\code{pyscf.dft.UKS3C})
#'
#' Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of the attributesCreate a UKS object with the composite 3c method applied. R interface to the Python object \code{pyscf.dft.UKS3C}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.UKS3C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$UKS3C(mol, method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param method Character. Name of the composite 3c method: \code{"b97-3c"} (B97 functional with D3(BJ) dispersion and SRB corrections, def2-mTZVP basis), \code{"r2scan-3c"} (r2SCAN with D4 dispersion and gCP corrections, def2-mTZVPP basis) or \code{"wb97x-3c"} (based on wB97X-V with D4 dispersion, vDZP basis with ECPs; needs the optional Python package basis_set_exchange). Case-insensitive; \code{"_"} may replace \code{"-"}. The basis set and \code{xc} of the object are set from it, so \code{mol} must use the default basis (STO-3G) or a basis of a 3c method; other names raise an error. Running the calculation needs the optional Python package pyscf-dispersion. [Taken from pyscf help prose]. PySCF default: \code{"b97-3c"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lib.misc.DFT3CUKS} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lib.misc.DFT3CUKS} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{method3c}}{str. The name of the composite 3c method (b97-3c, r2scan-3c or wb97x-3c). (Installed default: \code{"b97-3c"}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"b97-3c"}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.UKS3C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unrestricted Kohn-Sham
#' See pyscf/dft/rks.py RKS class for document of the attributesCreate a UKS object with the composite 3c method applied.
#'
#' See dft$dft3c$dft3c for the supported methods.
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$UKS3C} for direct access to the Python object.
#' @noMd
#' @export
dft_UKS3C <- function(mol, method = "b97-3c", ...) {
  obj <- .pyscf_call("pyscf.dft", "UKS3C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' UKSpU class adapted for PBCs with k-point sampling (\code{pyscf.dft.UKSpU})
#'
#' Creates an unrestricted Kohn-Sham DFT+U object (Dudarev's DFT+U with a Hubbard U correction on local orbitals) for the molecule \code{mol}. Further named arguments of the constructor are \code{U_idx} (a list whose entries are AO index vectors or labels such as \code{"Ni 3d"} of the corrected local orbitals), \code{U_val} (effective U-J values in eV, one per \code{U_idx} entry; give a single value as a list, e.g. \code{list(5)}, because a bare number gives an error), \code{C_ao_lo} (custom local orbital coefficients) and \code{minao_ref} (default \code{"MINAO"}). Run it with \code{$kernel()}. [Taken from pyscf help prose] R interface to the Python object \code{pyscf.dft.UKSpU}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.dft.UKSpU}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{mol}, \code{xc} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$UKSpU(mol, xc)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc str. 'X_name,C_name' for the XC functional.  Default is 'lda,vwn'. PySCF default: \code{"LDA,VWN"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.dft.ukspu.UKSpU} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.dft.ukspu.UKSpU} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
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
#'   \item{\code{$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)}}{Coulomb + XC functional + (Hubbard - double counting) for UKS+U}
#'   \item{\code{$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)}}{Returns the alpha and beta Fock matrices as a 2 x nao x nao array; inside SCF iterations (\code{cycle >= 0} or a DIIS object) it also applies damping, DIIS extrapolation and level shift.}
#'   \item{\code{$get_occ(mo_energy = NULL, mo_coeff = NULL)}}{Returns a 2 x nmo occupation matrix (alpha and beta rows) filling the lowest orbitals of each spin according to \code{$nelec}, and stores the HOMO-LUMO gap in \code{$scf_summary}.}
#'   \item{\code{$get_grad(mo_coeff, mo_occ, fock = NULL)}}{RHF orbital gradients}
#'   \item{\code{$eig(fock, s, overwrite = FALSE, x = NULL)}}{Solver for generalized eigenvalue problem}
#'   \item{\code{$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)}}{Electronic energy for UKSpU}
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
#'   \item{\code{C_ao_lo}}{(Installed default: \code{NULL}.)}
#'   \item{\code{TDHF}}{(Installed default: \code{NULL}.)}
#'   \item{\code{alpha}}{(Installed default: \code{NULL}.)}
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
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{minao_ref}}{(Installed default: \code{"MINAO"}.)}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{nlc}}{(Installed default: \code{""}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{second_grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{small_rho_cutoff}}{(Installed default: \code{0}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#'   \item{\code{xc}}{(Installed default: \code{"LDA,VWN"}.)}
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$UKSpU} for direct access to the Python object.
#' @noMd
#' @export
dft_UKSpU <- function(mol, xc = "LDA,VWN", ...) {
  obj <- .pyscf_call("pyscf.dft", "UKSpU", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' X2C Kohn-Sham (\code{pyscf.dft.X2C})
#'
#' X2C Kohn-Sham R interface to the Python object \code{pyscf.dft.X2C}.
#' The same Python object is also available as \code{X2C_KS} (R: \code{dft_X2C_KS}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.dft.X2C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("dft")$X2C(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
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
#'   \item{\code{max_memory}}{Memory limit in MB for intermediate arrays (e.g. two-electron integrals kept in memory). The initial value is \code{mol$max_memory}: 4000 unless set in \code{gto_M(max_memory = ...)} or by the environment variable \code{PYSCF_MAX_MEMORY}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{mo_coeff}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_energy}}{(Installed default: \code{NULL}.)}
#'   \item{\code{mo_occ}}{(Installed default: \code{NULL}.)}
#'   \item{\code{sap_basis}}{(Installed default: \code{"sapgrasplarge"}.)}
#'   \item{\code{verbose}}{Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 increasing debug output (the constants \code{QUIET}, \code{ERROR}, \code{WARN}, \code{NOTE}, \code{INFO}, \code{DEBUG} ... \code{DEBUG4} of \code{pyscf_import("lib.logger")}). The initial value is \code{mol$verbose}. [Reconstructed based on pyscf source code, tested to work.]}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.dft.X2C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' X2C Kohn-Sham
#' }
#' @seealso \code{\link{pyscf.dft}} for an overview of all \code{dft} wrappers; \code{pyscf_import("dft")$X2C} for direct access to the Python object.
#' @noMd
#' @export
dft_X2C <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.dft", "X2C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname dft_X2C
#' @export
dft_X2C_KS <- function(mol, ...) {
  obj <- .pyscf_call("pyscf.dft", "X2C_KS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
