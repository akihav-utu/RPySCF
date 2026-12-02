# Density fitting
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module df: Density fitting
#'
#' The Python module \code{pyscf.df} itself is loaded with \code{pyscf_import("df")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.df} has an R wrapper named \code{df_<Python name>} (11 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{df_DF}}, \code{\link{df_DF4C}} and \code{\link{df_load}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{df_DF}}, \code{\link{df_GDF}}}{Object to hold 3-index tensor.}
#'   \item{\code{\link{df_DF4C}}, \code{\link{df_GDF4C}}}{Relativistic 4-component.}
#'   \item{\code{\link{df_load}}}{load 3c2e integrals from hdf5 file.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{df_aug_etb}}}{To generate the even-tempered auxiliary Gaussian basis.}
#'   \item{\code{\link{df_autoabs}}}{Create a Coulomb fitting basis set for the given orbital basis set.}
#'   \item{\code{\link{df_autoaux}}}{Create an auxiliary basis set for the given orbital basis set using the Auto-Aux algorithm.}
#'   \item{\code{\link{df_density_fit}}}{Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e...}
#'   \item{\code{\link{df_make_auxbasis}}}{Depending on the orbital basis, generating even-tempered Gaussians or the optimized...}
#'   \item{\code{\link{df_make_auxmol}}}{Generate a fake Mole object which uses the density fitting auxbasis as the basis sets.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("df.addons")}: \code{addons}, \code{df}, \code{df_jk}, \code{incore}, \code{outcore}, \code{r_incore}.
#'
#' @section Constants:
#' Module-level constants, read as \code{pyscf_import("df")$NAME}: \code{DEFAULT_AUXBASIS}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.df
#' @noMd
NULL

#' To generate the even-tempered auxiliary Gaussian basis (\code{pyscf.df.aug_etb})
#'
#' To generate the even-tempered auxiliary Gaussian basis R interface to the Python object \code{pyscf.df.aug_etb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.aug_etb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param beta PySCF default: \code{2.0}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.aug_etb} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' To generate the even-tempered auxiliary Gaussian basis
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$aug_etb} for direct access to the Python object.
#' @noMd
#' @export
df_aug_etb <- function(mol, beta = 2.0) {
  .pyscf_call("pyscf.df", "aug_etb", .supplied_args())
}

#' Create a Coulomb fitting basis set for the given orbital basis set (\code{pyscf.df.autoabs})
#'
#' Create a Coulomb fitting basis set for the given orbital basis set. R interface to the Python object \code{pyscf.df.autoabs}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.autoabs} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.autoabs} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Create a Coulomb fitting basis set for the given orbital basis set.
#' See also:
#' R. Yang, A. P. Rendell, and M. J. Frisch
#' Automatically generated Coulomb fitting basis sets: Design and accuracy for systems containing H to Kr
#' J. Chem. Phys. 127, 074102 (2007)
#' http://doi.org/10.1063/1.2752807
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$autoabs} for direct access to the Python object.
#' @noMd
#' @export
df_autoabs <- function(mol) {
  .pyscf_call("pyscf.df", "autoabs", .supplied_args())
}

#' Create an auxiliary basis set for the given orbital basis set using the Auto-Aux algorithm (\code{pyscf.df.autoaux})
#'
#' Create an auxiliary basis set for the given orbital basis set using the Auto-Aux algorithm. R interface to the Python object \code{pyscf.df.autoaux}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.autoaux} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.autoaux} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Create an auxiliary basis set for the given orbital basis set using
#' the Auto-Aux algorithm.
#'
#' See also: G. L. Stoychev, A. A. Auer, and F. Neese
#' Automatic Generation of Auxiliary Basis Sets
#' J. Chem. Theory Comput. 13, 554 (2017)
#' http://doi.org/10.1021/acs.jctc.6b01041
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$autoaux} for direct access to the Python object.
#' @noMd
#' @export
df_autoaux <- function(mol) {
  .pyscf_call("pyscf.df", "autoaux", .supplied_args())
}

#' Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e... (\code{pyscf.df.density_fit})
#'
#' Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e integrals. R interface to the Python object \code{pyscf.df.density_fit}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.density_fit} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param obj Object with a \code{density_fit} method: an SCF object (e.g. from \code{\link{scf_RHF}} or \code{\link{dft_RKS}}), an MCSCF object or a post-HF object (e.g. from \code{\link{mp_MP2}}). The function returns \code{obj$density_fit(...)}, a density-fitted version of it; further arguments (e.g. \code{auxbasis}) are passed on through \code{...}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.density_fit} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Given SCF/MCSCF or post-HF object, use density fitting technique to
#' approximate the 2e integrals.
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$density_fit} for direct access to the Python object.
#' @noMd
#' @export
df_density_fit <- function(obj, ...) {
  .pyscf_call("pyscf.df", "density_fit", .supplied_args())
}

#' Object to hold 3-index tensor (\code{pyscf.df.DF})
#'
#' Object to hold 3-index tensor R interface to the Python object \code{pyscf.df.DF}.
#' The same Python object is also available as \code{GDF} (R: \code{df_GDF}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.DF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{auxbasis} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("df")$DF(mol, auxbasis)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param auxbasis str or dict. Same format as the input attribute mol$basis. If auxbasis is set to NULL, an optimal auxiliary basis set will be selected based on the AO basis set, according to the records in the basis set exchange database and the predefined mappings in \code{df$addons$DEFAULT_AUXBASIS}. For DFT methods, the selection of auxiliary basis sets is also influenced by the xc functional. The J-FIT basis set will be used for local and semi-local functionals (LDA, GGA, and meta-GGA). JK-FIT basis set will be employed for hybrid and RSH functionals. If optimal auxiliary basis sets are not available, the PySCF built-in even-tempered Gaussian basis set will be used. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.df.df.DF} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.df.df.DF} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$build}, \code{$dump_flags}, \code{$get_ao_eri}, \code{$get_eri}, \code{$get_jk}, \code{$get_mo_eri}, \code{$get_naoaux}, \code{$loop}, \code{$prange} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeffs, compact = TRUE)}}{Transforms the density-fitted two-electron integrals to the MO basis of \code{mo_coeffs} (one matrix or a list of four) and returns them as a matrix over MO pairs, pair-packed when \code{compact = TRUE}.}
#'   \item{\code{$build()}}{Builds \code{$auxmol} and the Cholesky-decomposed three-index DF integrals (\code{$_cderi}, a naux x nao*(nao+1)/2 matrix in memory or an HDF5 file if large) and returns the DF object itself.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$get_ao_eri()}}{Returns the density-fitted AO two-electron integrals as an 8-fold symmetry-packed numeric vector of length npair*(npair+1)/2, with npair = nao*(nao+1)/2.}
#'   \item{\code{$get_eri()}}{Returns the density-fitted AO two-electron integrals as an 8-fold symmetry-packed numeric vector of length npair*(npair+1)/2, with npair = nao*(nao+1)/2.}
#'   \item{\code{$get_jk(dm, hermi = 1L, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)}}{Returns \code{list(vj, vk)}, the Coulomb and exchange matrices of density matrix \code{dm} built from the DF integrals; with \code{with_k = FALSE} \code{vk} is not computed (\code{NULL}, or zeros once the DF tensor exists).}
#'   \item{\code{$get_mo_eri(mo_coeffs, compact = TRUE)}}{Transforms the density-fitted two-electron integrals to the MO basis of \code{mo_coeffs} (one matrix or a list of four) and returns them as a matrix over MO pairs, pair-packed when \code{compact = TRUE}.}
#'   \item{\code{$get_naoaux()}}{Returns the number of auxiliary basis functions, building the DF integrals first if needed; on \code{\link{df_DF4C}} objects it fails in PySCF 2.15.0 (the pair of spinor tensors is not recognised).}
#'   \item{\code{$kernel(...)}}{Kernel function is the main driver of a method}
#'   \item{\code{$loop(blksize = NULL)}}{Returns a Python generator over row blocks (at most \code{blksize} auxiliary functions x nao*(nao+1)/2 pairs) of the Cholesky DF tensor, building it if needed; use \code{reticulate::iterate()} to get the blocks as a list of matrices.}
#'   \item{\code{$prange(start, end, step)}}{Returns a Python generator of index pairs (start, stop) splitting the range from \code{start} to \code{end} into blocks of \code{step}; \code{reticulate::iterate()} gives them as a list.}
#'   \item{\code{$range_coulomb(omega)}}{Creates a temporary density fitting object for RSH-DF integrals}
#'   \item{\code{$reset(mol = NULL)}}{Reset mol and clean up relevant attributes for scanner mode}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{_cderi_to_save}}{str. If _cderi_to_save is specified, the DF integral tensor will be saved in this file. (Installed default: \code{NULL}.)}
#'   \item{\code{_cderi}}{str or numpy array. If _cderi is specified, the DF integral tensor will be read from this HDF5 file (or numpy array). When the DF integral tensor is provided from the HDF5 file, its dataset name should be consistent with DF._dataname, which is 'j3c' by default. The DF integral tensor \code{V_\{x,ij\}} should be a 2D array in C (row-major) convention, where x corresponds to index of auxiliary basis, and the composite index ij is the orbital pair index. The hermitian symmetry is assumed for the composite ij index, ie the elements of \code{V_\{x,i,j\}} with \code{i\\geq j} are existed in the DF integral tensor.  Thus the shape of DF integral tensor is (M,N*(N+1)/2), where M is the number of auxbasis functions and N is the number of basis functions of the orbital basis. This attribute is not compatible between the CPU and GPU implementations. It will not be transferred during the to_cpu() and to_gpu() calls. (Installed default: \code{NULL}.)}
#'   \item{\code{blockdim}}{int. When reading DF integrals from disk the chunk size to load.  It is used to improve IO performance. (Installed default: \code{240}.)}
#'   \item{\code{auxmol}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.DF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Object to hold 3-index tensor
#'
#' Input Attributes:
#'     auxbasis : str or dict
#'         Same format as the input attribute mol$basis. If auxbasis is set to
#'         NULL, an optimal auxiliary basis set will be selected based on the
#'         AO basis set, according to the records in the basis set exchange
#'         database and the predefined mappings in df$addons$DEFAULT_AUXBASIS.
#'         For DFT methods, the selection of auxiliary basis sets is also
#'         influenced by the xc functional. The J-FIT basis set will be used for
#'         local and semi-local functionals (LDA, GGA, and meta-GGA). JK-FIT
#'         basis set will be employed for hybrid and RSH functionals.
#'         If optimal auxiliary basis sets are not available, the PySCF built-in
#'         even-tempered Gaussian basis set will be used.
#'     _cderi_to_save : str
#'         If _cderi_to_save is specified, the DF integral tensor will be
#'         saved in this file.
#'     _cderi : str or numpy array
#'         If _cderi is specified, the DF integral tensor will be read from
#'         this HDF5 file (or numpy array). When the DF integral tensor is
#'         provided from the HDF5 file, its dataset name should be consistent
#'         with DF._dataname, which is 'j3c' by default.
#'         The DF integral tensor V_\{x,ij\} should be a 2D array in C
#'         (row-major) convention, where x corresponds to index of auxiliary
#'         basis, and the composite index ij is the orbital pair index. The
#'         hermitian symmetry is assumed for the composite ij index, ie
#'         the elements of V_\{x,i,j\} with i\\geq j are existed
#'         in the DF integral tensor.  Thus the shape of DF integral tensor
#'         is (M,N*(N+1)/2), where M is the number of auxbasis functions and
#'         N is the number of basis functions of the orbital basis.
#'         This attribute is not compatible between the CPU and GPU implementations.
#'         It will not be transferred during the to_cpu() and to_gpu() calls.
#'     blockdim : int
#'         When reading DF integrals from disk the chunk size to load.  It is
#'         used to improve IO performance.
#'
#' Intermediate Attributes (These attributes are generated during calculations
#' and should not be modified. Additionally, they may not be compatible between
#' GPU and CPU implementations.)
#'     auxmol : Mole object
#'         Read only Mole object to hold the auxiliary basis.  auxmol is
#'         generated automatically in the initialization step based on the
#'         given auxbasis.  It is used in the rest part of the code to
#'         determine the problem size, the integral batches etc.  This object
#'         should NOT be modified.
#'     _vjopt : _VHFOpt instance
#'         An instance that caches precomputation variables to optimize the
#'         computation of the Coulomb matrix.
#'     _rsh_df : dict
#'         For range-separated DFT functionals, this object stores the density fitting
#'         instances for long-range or short-range Coulomb integrals.
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$DF} for direct access to the Python object.
#' @noMd
#' @export
df_DF <- function(mol, auxbasis = NULL, ...) {
  obj <- .pyscf_call("pyscf.df", "DF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname df_DF
#' @export
df_GDF <- function(mol, auxbasis = NULL, ...) {
  obj <- .pyscf_call("pyscf.df", "GDF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Relativistic 4-component (\code{pyscf.df.DF4C})
#'
#' Relativistic 4-component R interface to the Python object \code{pyscf.df.DF4C}.
#' The same Python object is also available as \code{GDF4C} (R: \code{df_GDF4C}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.DF4C} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{auxbasis} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("df")$DF4C(mol, auxbasis)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param auxbasis str or dict. Same format as the input attribute mol$basis. If auxbasis is set to NULL, an optimal auxiliary basis set will be selected based on the AO basis set, according to the records in the basis set exchange database and the predefined mappings in \code{df$addons$DEFAULT_AUXBASIS}. For DFT methods, the selection of auxiliary basis sets is also influenced by the xc functional. The J-FIT basis set will be used for local and semi-local functionals (LDA, GGA, and meta-GGA). JK-FIT basis set will be employed for hybrid and RSH functionals. If optimal auxiliary basis sets are not available, the PySCF built-in even-tempered Gaussian basis set will be used. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.df.df.DF4C} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.df.df.DF4C} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$ao2mo}, \code{$build}, \code{$dump_flags}, \code{$get_ao_eri}, \code{$get_eri}, \code{$get_jk}, \code{$get_mo_eri}, \code{$get_naoaux}, \code{$loop}, \code{$prange} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeffs)}}{Not implemented for \code{\link{df_DF4C}}: always raises a \code{NotImplementedError}.}
#'   \item{\code{$build()}}{Builds \code{$auxmol} and the large- and small-component spinor DF tensors (\code{$_cderi}, a list of two complex arrays) and returns the DF4C object; raises an error if they do not fit in \code{max_memory}.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$get_ao_eri()}}{Not implemented for \code{\link{df_DF4C}}: always raises a \code{NotImplementedError}.}
#'   \item{\code{$get_eri()}}{Not implemented for \code{\link{df_DF4C}}: always raises a \code{NotImplementedError}.}
#'   \item{\code{$get_jk(dm, hermi = 1L, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)}}{Returns \code{list(vj, vk)}, the four-component Coulomb and exchange matrices (complex, dimension 2*nao_2c) of a Dirac density matrix \code{dm}, computed from the spinor DF integrals.}
#'   \item{\code{$get_mo_eri(mo_coeffs)}}{Not implemented for \code{\link{df_DF4C}}: always raises a \code{NotImplementedError}.}
#'   \item{\code{$get_naoaux()}}{Returns the number of auxiliary basis functions, building the DF integrals first if needed; on \code{\link{df_DF4C}} objects it fails in PySCF 2.15.0 (the pair of spinor tensors is not recognised).}
#'   \item{\code{$kernel(...)}}{Kernel function is the main driver of a method}
#'   \item{\code{$loop(blksize = NULL)}}{Returns a Python generator over blocks of the spinor DF tensors, each item a list of the large- and small-component complex blocks; use \code{reticulate::iterate()} to collect them.}
#'   \item{\code{$prange(start, end, step)}}{Returns a Python generator of index pairs (start, stop) splitting the range from \code{start} to \code{end} into blocks of \code{step}; \code{reticulate::iterate()} gives them as a list.}
#'   \item{\code{$range_coulomb(omega)}}{Creates a temporary density fitting object for RSH-DF integrals}
#'   \item{\code{$reset(mol = NULL)}}{Reset mol and clean up relevant attributes for scanner mode}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{auxmol}}{(Installed default: \code{NULL}.)}
#'   \item{\code{blockdim}}{(Installed default: \code{240}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.DF4C} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Relativistic 4-component
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$DF4C} for direct access to the Python object.
#' @noMd
#' @export
df_DF4C <- function(mol, auxbasis = NULL, ...) {
  obj <- .pyscf_call("pyscf.df", "DF4C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname df_DF4C
#' @export
df_GDF4C <- function(mol, auxbasis = NULL, ...) {
  obj <- .pyscf_call("pyscf.df", "GDF4C", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' load 3c2e integrals from hdf5 file (\code{pyscf.df.load})
#'
#' load 3c2e integrals from hdf5 file. It can be used in the context manager: R interface to the Python object \code{pyscf.df.load}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.load} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{eri}, \code{dataname} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("df")$load(eri, dataname)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param eri The density-fitting 3-index (Cholesky-decomposed) integrals to read: the name of an HDF5 file (character), e.g. written by a \code{\link{df_DF}} object whose \code{_cderi_to_save} field was set to a file name before \code{$build()}, an open h5py File or Group, or an object with a \code{name} field holding a file name; the entry \code{dataname} is read from it (in files written by PySCF an h5py Group of blocks). An array (e.g. an R matrix) or an h5py Dataset is returned unchanged. The object is a context manager: \code{$__enter__()} opens the file and returns the data, \code{$__exit__(NULL, NULL, NULL)} closes the file; in R it can be used as \code{with(x \%as\% eri, ...)} of reticulate. [Reconstructed based on pyscf source code, tested to work.]
#' @param dataname Character. Name of the entry (dataset or group) inside the HDF5 file or group given as \code{eri}. With \code{NULL} the whole file or group (an h5py object) is returned. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"j3c"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.df.addons.load} object.
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{dataname}}{(Installed default: \code{"j3c"}.)}
#'   \item{\code{feri}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.load} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' load 3c2e integrals from hdf5 file. It can be used in the context
#' manager:
#'
#' > library(reticulate)
#' > with(df_load(cderifile) \%as\% eri, \{
#' +   print(eri$shape)
#' + \})
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$load} for direct access to the Python object.
#' @noMd
#' @export
df_load <- function(eri, dataname = "j3c", ...) {
  obj <- .pyscf_call("pyscf.df", "load", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Depending on the orbital basis, generating even-tempered Gaussians or the optimized... (\code{pyscf.df.make_auxbasis})
#'
#' Depending on the orbital basis, generating even-tempered Gaussians or the optimized auxiliary basis defined in DEFAULT_AUXBASIS R interface to the Python object \code{pyscf.df.make_auxbasis}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.make_auxbasis} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param xc Character. Name of the exchange-correlation functional the auxiliary basis is meant for. For an orbital basis with a predefined fitting basis, a hybrid functional (and \code{"HF"}) selects the JK-fitting basis (e.g. \code{"cc-pvdz-jkfit"}); a pure functional selects a J-fitting basis from the Basis Set Exchange if the optional Python package basis_set_exchange is installed, otherwise even-tempered Gaussians are generated. Not used when \code{mp2fit} is \code{TRUE}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"HF"}.
#' @param mp2fit Logical. If \code{TRUE}, the auxiliary basis for fitting the integrals of correlated methods such as MP2 (e.g. \code{"cc-pvdz-ri"}) is selected instead of a J/JK-fitting basis; \code{xc} is then not used. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.make_auxbasis} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Depending on the orbital basis, generating even-tempered Gaussians or
#' the optimized auxiliary basis defined in DEFAULT_AUXBASIS
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$make_auxbasis} for direct access to the Python object.
#' @noMd
#' @export
df_make_auxbasis <- function(mol, xc = "HF", mp2fit = FALSE) {
  .pyscf_call("pyscf.df", "make_auxbasis", .supplied_args())
}

#' Generate a fake Mole object which uses the density fitting auxbasis as the basis sets (\code{pyscf.df.make_auxmol})
#'
#' Generate a fake Mole object which uses the density fitting auxbasis as the basis sets.  If auxbasis is not specified, the optimized auxiliary fitting basis set will be generated according to the rules recorded in df$addons$DEFAULT_AUXBASIS.  If the optimized auxiliary basis is not available (either not specified in DEFAULT_AUXBASIS or the basis set of the required elements not defined in the optimized auxiliary basis), even-tempered Gaussian basis set will be generated. R interface to the Python object \code{pyscf.df.make_auxmol}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.df.make_auxmol} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param auxbasis str, list, tuple. Similar to the input of orbital basis in Mole object. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.df.make_auxmol} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate a fake Mole object which uses the density fitting auxbasis as
#' the basis sets.  If auxbasis is not specified, the optimized auxiliary fitting
#' basis set will be generated according to the rules recorded in
#' df$addons$DEFAULT_AUXBASIS.  If the optimized auxiliary basis is not
#' available (either not specified in DEFAULT_AUXBASIS or the basis set of the
#' required elements not defined in the optimized auxiliary basis),
#' even-tempered Gaussian basis set will be generated.
#'
#' See also the paper JCTC, 13, 554 about generating auxiliary fitting basis.
#'
#' Kwargs:
#'     auxbasis : str, list, tuple
#'         Similar to the input of orbital basis in Mole object.
#' }
#' @seealso \code{\link{pyscf.df}} for an overview of all \code{df} wrappers; \code{pyscf_import("df")$make_auxmol} for direct access to the Python object.
#' @noMd
#' @export
df_make_auxmol <- function(mol, auxbasis = NULL) {
  .pyscf_call("pyscf.df", "make_auxmol", .supplied_args())
}
