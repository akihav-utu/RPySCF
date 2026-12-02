# Seminumerical exchange (SGX)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module sgx: Seminumerical exchange (SGX)
#'
#' The Python module \code{pyscf.sgx} itself is loaded with \code{pyscf_import("sgx")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.sgx} has an R wrapper named \code{sgx_<Python name>} (2 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{sgx_SGX}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{sgx_SGX}}}{Object to perform seminumerical evaluation of J/K matrix.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{sgx_sgx_fit}}}{For the given SCF object, update the J, K matrix constructor with corresponding SGX or...}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("sgx.sgx")}: \code{sgx}, \code{sgx_jk}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.sgx
#' @noMd
NULL

#' Object to perform seminumerical evaluation of J/K matrix (\code{pyscf.sgx.SGX})
#'
#' Object to perform seminumerical evaluation of J/K matrix. R interface to the Python object \code{pyscf.sgx.SGX}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.sgx.SGX} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{auxbasis} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("sgx")$SGX(mol, auxbasis)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param auxbasis Auxiliary basis set (a name, or a basis specification as for \code{mol$basis}) for the density-fitted Coulomb matrix J, which is used when \code{$dfj} is \code{TRUE}; the exchange matrix K is always evaluated seminumerically. With \code{NULL} a default auxiliary basis for \code{mol$basis} is chosen. Available as \code{$auxbasis}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.sgx.sgx.SGX} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.sgx.sgx.SGX} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$build}, \code{$dump_flags}, \code{$get_jk} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$build(level = NULL)}}{Generates the seminumerical-exchange integration grids (\code{$grids}, level \code{grids_level_f} unless \code{level} is given) and the integral optimizer, clears cached data and returns the SGX object.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$get_jk(dm, hermi = 1L, vhfopt = NULL, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)}}{Returns \code{list(vj, vk)} for density matrix \code{dm}, with exchange from seminumerical integration and Coulomb from density fitting, exact integrals or the grid; an entry not requested is \code{NULL}.}
#'   \item{\code{$kernel(...)}}{Kernel function is the main driver of a method}
#'   \item{\code{$reset(mol = NULL)}}{Reset mol and clean up relevant attributes for scanner mode}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{auxmol}}{(Installed default: \code{NULL}.)}
#'   \item{\code{blockdim}}{(Installed default: \code{1200}.)}
#'   \item{\code{bound_algo}}{(Installed default: \code{"sample_pos"}.)}
#'   \item{\code{debug}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{dfj}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{direct_j}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{fit_ovlp}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{grids_level_f}}{(Installed default: \code{2}.)}
#'   \item{\code{grids_level_i}}{(Installed default: \code{2}.)}
#'   \item{\code{grids_switch_thrd}}{(Installed default: \code{0.03}.)}
#'   \item{\code{grids_thrd}}{(Installed default: \code{1e-10}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{optk}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{sgx_tol_energy}}{(Installed default: \code{"auto"}.)}
#'   \item{\code{sgx_tol_potential}}{(Installed default: \code{"auto"}.)}
#'   \item{\code{use_opt_grids}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.sgx.SGX} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Object to perform seminumerical evaluation of J/K matrix.
#'
#' Basic attributes:
#'     grids_thrd : float
#'         Remove grids with small weights using this threshold.
#'         Default is 1e-10.
#'     grids_level_i : int
#'         Initial grids level (coarse grid for early SCF iterations).
#'         Default is 2.
#'     grids_level_f : int
#'         Final grids level (dense grid for final SCF iterations).
#'         Default is 2.
#'     use_opt_grids : bool
#'         Use optimized grids for SGX based on ORCA. Default is TRUE.
#'     fit_ovlp : bool
#'         Numerically fit overlap matrix to improve numerical precision.
#'         Default is TRUE.
#'     grids_switch_thrd : float
#'         Threshold of density matrix convergence to switch from the coarse
#'         initial grid (grids_level_i) to the denser final grid
#'         (grids_level_f). Ignored if grids_level_i == grids_level_f.
#'         Default is 0.03.
#'     dfj : bool
#'         Compute J matrix using DF and K matrix using SGX, like in the
#'         RIJCOSX method in ORCA. Default is TRUE.
#'
#' Optimized SGX-K Attributes:
#'     optk : bool
#'         Turn on optimization for evaluating the K-matrix with SGX.
#'         Only has an effect if dfj is TRUE. Default is TRUE.
#'     sgx_tol_energy : float or str
#'         DM screening error tolerance for the energy. "auto" means
#'         set automatically using direct_scf_tol. Default="auto".
#'     sgx_tol_potential : float or str
#'         DM screening error tolerance for the potential (K-matrix).
#'         "auto" means set to sqrt(sgx_tol_energy), or sqrt(direct_scf_tol)
#'         if sgx_tol_energy is NULL. Default="auto".
#'     bound_algo : str
#'         Bound algo determines how the three-center integral upper bounds
#'         are estimated. Default is "sample_pos".
#'
#' If (sgx_tol_energy, sgx_tol_potential) is
#'     (float/"auto", float/"auto"): Bound energy and potential error;
#'     (float/"auto", NULL): Bound energy error only;
#'     (NULL, float/"auto"): Bound potential error only;
#'     (NULL, NULL): Turn off DM screening (no energy or potential error).
#' It is recommended to bound both energy and potential error
#' for numerical stability.
#'
#' Attribute bound_algo can be
#'     "ovlp":
#'         Screen integrals based on overlap of
#'         orbital pairs. Overlap serves as a rough
#'         approximation of the maximum ESP integral.
#'     "sample":
#'         Provide an approximate but accurate
#'         upper bound for the ESP integrals by sampling
#'         _nquad points for each shell pair.
#'     "sample_pos":
#'         Same as sample, but the ESP
#'         bounds are position-dependent, which gives
#'         a slight speed increase for large systems
#'         and a significant speed increase for
#'         short-range hybrids.
#' Default is "sample_pos" and is recommended for most cases.
#'
#' Debugging Attributes:
#'     debug : bool
#'         Whether to use debug mode. Default is FALSE.
#'     blockdim : int
#'         Max block size for grids when debug=TRUE. Default 1200.
#'     direct_j : bool
#'         Run the calculation with direct integral J-matrix. Default FALSE.
#'     _symm_ovlp_fit: bool
#'         Default TRUE. Perform a "symmetric" overlap fit when optk is TRUE.
#'         When fit_ovlp=TRUE, _symm_ovlp_fit=TRUE is required for exact
#'         analytical gradients. Note that symmetric overlap fitting is not
#'         "exact" overlap fitting. It fits the overlap correctly to
#'         first order in the difference between the exact and numerical
#'         overlap matrix. This difference is quite small for any reasonable
#'         grid, so this approximation typically works well. Set to FALSE
#'         (not typically recommended) to obtain "exact" overlap fitting
#'         and abandon exact analytical gradients.
#' }
#' @seealso \code{\link{pyscf.sgx}} for an overview of all \code{sgx} wrappers; \code{pyscf_import("sgx")$SGX} for direct access to the Python object.
#' @noMd
#' @export
sgx_SGX <- function(mol, auxbasis = NULL, ...) {
  obj <- .pyscf_call("pyscf.sgx", "SGX", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' For the given SCF object, update the J, K matrix constructor with corresponding SGX or... (\code{pyscf.sgx.sgx_fit})
#'
#' For the given SCF object, update the J, K matrix constructor with corresponding SGX or density fitting integrals. R interface to the Python object \code{pyscf.sgx.sgx_fit}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.sgx.sgx_fit} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf an SCF object
#' @param auxbasis str or basis dict. Same format to the input attribute mol$basis.  If auxbasis is NULL, optimal auxiliary basis based on AO basis (if possible) or even-tempered Gaussian basis will be used. PySCF default: \code{NULL}.
#' @param with_df SGX. Existing SGX object for the system. PySCF default: \code{NULL}.
#' @param pjs bool. If TRUE, the SGX object is set up to screen negligible integrals using the density matrix (i.e. P-junction screening), and density fitting is used for the J-matrix. If FALSE, no P-junction screening is performed, and SGX is used for the J-matrix. Screening settings can also be adjusted after initialization. See dfj, optk, sgx_tol_energy, and sgx_tol_potential for details. PySCF default: \code{FALSE}.
#' @return An SCF object with a modified J, K matrix constructor which uses density fitting and seminumerical integrals to compute J and K
#' @section PySCF documentation:
#' Docstring of \code{pyscf.sgx.sgx_fit} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' For the given SCF object, update the J, K matrix constructor with
#' corresponding SGX or density fitting integrals.
#'
#' Args:
#'     mf : an SCF object
#'
#' Kwargs:
#'     auxbasis : str or basis dict
#'         Same format to the input attribute mol$basis.  If auxbasis is
#'         NULL, optimal auxiliary basis based on AO basis (if possible) or
#'         even-tempered Gaussian basis will be used.
#'     with_df : SGX
#'         Existing SGX object for the system.
#'     pjs : bool
#'         If TRUE, the SGX object is set up to screen negligible integrals
#'         using the density matrix (i.e. P-junction screening), and density
#'         fitting is used for the J-matrix. If FALSE, no P-junction
#'         screening is performed, and SGX is used for the J-matrix.
#'         Screening settings can also be adjusted after initialization.
#'         See dfj, optk, sgx_tol_energy, and sgx_tol_potential for details.
#'
#' Returns:
#'     An SCF object with a modified J, K matrix constructor which uses density
#'     fitting and seminumerical integrals to compute J and K
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "ccpvdz", verbose = 0L)
#' > mf <- sgx_sgx_fit(scf_RHF(mol))
#' > mf$scf()
#' -100.00978770917165
#'
#' > mol$symmetry <- 1
#' > mol$build(0L, 0L)
#' > mf <- sgx_sgx_fit(scf_UHF(mol))
#' > mf$scf()
#' -100.00978770951018
#' }
#' @seealso \code{\link{pyscf.sgx}} for an overview of all \code{sgx} wrappers; \code{pyscf_import("sgx")$sgx_fit} for direct access to the Python object.
#' @noMd
#' @export
sgx_sgx_fit <- function(mf, auxbasis = NULL, with_df = NULL, pjs = FALSE) {
  .pyscf_call("pyscf.sgx", "sgx_fit", .supplied_args())
}
