# Integral transformation from atomic to molecular orbitals
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module ao2mo: Integral transformation from atomic to molecular orbitals
#'
#' The Python module \code{pyscf.ao2mo} itself is loaded with \code{pyscf_import("ao2mo")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.ao2mo} has an R wrapper named \code{ao2mo_<Python name>} (7 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{ao2mo_load}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{ao2mo_load}}}{load 2e integrals from hdf5 file.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{ao2mo_full}}}{MO integral transformation.}
#'   \item{\code{\link{ao2mo_general}}}{Given four sets of orbitals corresponding to the four MO indices, transfer arbitrary...}
#'   \item{\code{\link{ao2mo_get_ao_eri}}}{2-electron integrals in AO basis.}
#'   \item{\code{\link{ao2mo_kernel}}, \code{\link{ao2mo_get_mo_eri}}}{Transfer arbitrary spherical AO integrals to MO integrals, for given orbitals or four...}
#'   \item{\code{\link{ao2mo_restore}}}{Convert the 2e integrals (in Chemist's notation) between different level of...}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("ao2mo.addons")}: \code{addons}, \code{incore}, \code{nrr_outcore}, \code{outcore}, \code{r_outcore}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.ao2mo
#' @noMd
NULL

#' MO integral transformation (\code{pyscf.ao2mo.full})
#'
#' MO integral transformation. The four indices (ij|kl) are transformed with the same set of orbitals. R interface to the Python object \code{pyscf.ao2mo.full}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.full} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param eri_or_mol ndarray or Mole object. If AO integrals are given as ndarray, it can be either 8-fold or 4-fold symmetry.  The integral transformation are computed incore (ie all intermediate are held in memory). If Mole object is given, AO integrals are generated on the fly and outcore algorithm is used (ie intermediate data are held on disk).
#' @param mo_coeff ndarray. Orbital coefficients in 2D array
#' @param erifile str or h5py File or h5py Group object. *Note* this argument is effective when eri_or_mol is Mole object. The file to store the transformed integrals.  If not given, the transformed integrals are held in memory. PySCF default: \code{NULL}.
#' @param dataname str. *Note* this argument is effective when eri_or_mol is Mole object. The dataset name in the erifile (ref the hierarchy of HDF5 format http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning different dataname, the existed integral file can be reused.  If the erifile contains the dataname, the new integrals data will overwrite the old one. PySCF default: \code{"eri_mo"}.
#' @param intor str. *Note* this argument is effective when eri_or_mol is Mole object. Name of the 2-electron integral.  Ref to \code{getints_by_shell} for the complete list of available 2-electron integral names. PySCF default: \code{"int2e"}.
#' @param ... Further arguments passed to the Python function.
#' @return If eri_or_mol is array or erifile is not give,  the function returns 2D array (or 3D array if comp > 1) of transformed MO integrals.  The MO integrals may or may not have the permutation symmetry (controlled by the kwargs compact). Otherwise, return the file/fileobject where the MO integrals are saved.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.full} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' MO integral transformation. The four indices (ij|kl) are transformed
#' with the same set of orbitals.
#'
#' Args:
#'     eri_or_mol : ndarray or Mole object
#'         If AO integrals are given as ndarray, it can be either 8-fold or
#'         4-fold symmetry.  The integral transformation are computed incore
#'         (ie all intermediate are held in memory).
#'         If Mole object is given, AO integrals are generated on the fly and
#'         outcore algorithm is used (ie intermediate data are held on disk).
#'     mo_coeff : ndarray
#'         Orbital coefficients in 2D array
#'     erifile : str or h5py File or h5py Group object
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The file to store the transformed integrals.  If not given, the
#'         transformed integrals are held in memory.
#'
#' Kwargs:
#'     dataname : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The dataset name in the erifile (ref the hierarchy of HDF5 format
#'         http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning
#'         different dataname, the existed integral file can be reused.  If
#'         the erifile contains the dataname, the new integrals data will
#'         overwrite the old one.
#'     intor : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Name of the 2-electron integral.  Ref to getints_by_shell
#'         for the complete list of available 2-electron integral names
#'     aosym : int or str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Permutation symmetry for the AO integrals
#'
#'         | 4 or '4' or 's4': 4-fold symmetry (default)
#'         | '2ij' or 's2ij' : symmetry between i, j in (ij|kl)
#'         | '2kl' or 's2kl' : symmetry between k, l in (ij|kl)
#'         | 1 or '1' or 's1': no symmetry
#'         | 'a4ij' : 4-fold symmetry with anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a4kl' : 4-fold symmetry with anti-symmetry between k, l in (ij|kl) (TODO)
#'         | 'a2ij' : anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a2kl' : anti-symmetry between k, l in (ij|kl) (TODO)
#'
#'     comp : int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Components of the integrals, e.g. int2e_ip_sph has 3 components.
#'     max_memory : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The maximum size of cache to use (in MB), large cache may **not**
#'         improve performance.
#'     ioblk_size : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The block size for IO, large block size may **not** improve performance
#'     verbose : int
#'         Print level
#'     compact : bool
#'         When compact is TRUE, depending on the four orbital sets, the
#'         returned MO integrals has (up to 4-fold) permutation symmetry.
#'         If it's FALSE, the function will abandon any permutation symmetry,
#'         and return the "plain" MO integrals
#'
#' Returns:
#'     If eri_or_mol is array or erifile is not give,  the function returns 2D
#'     array (or 3D array if comp > 1) of transformed MO integrals.  The MO
#'     integrals may or may not have the permutation symmetry (controlled by
#'     the kwargs compact).
#'     Otherwise, return the file/fileobject where the MO integrals are saved.
#'
#'
#' Examples:
#'
#' > library(RPySCF)
#' > h5py <- reticulate::import("h5py")
#' > view <- function(h5file, dataname = "eri_mo") \{
#' +   f5 <- h5py$File(h5file, "r")
#' +   on.exit(f5$close())
#' +   cat(sprintf("dataset \%s, shape \%s\\n",
#' +       paste(reticulate::iterate(f5$keys()), collapse = ", "),
#' +       paste(f5[[dataname]]$shape, collapse = " x ")))
#' + \}
#' > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
#' > mo1 <- matrix(runif(mol$nao_nr() * 10), mol$nao_nr(), 10)
#'
#' > eri1 <- ao2mo_full(mol, mo1)
#' > print(dim(eri1))
#' (55, 55)
#'
#' > eri <- mol$intor("int2e_sph", aosym = "s8")
#' > eri1 <- ao2mo_full(eri, mo1, compact = FALSE)
#' > print(dim(eri1))
#' (100, 100)
#'
#' > ao2mo_full(mol, mo1, "full.h5")
#' > view("full.h5")
#' dataset ['eri_mo'], shape (55, 55)
#'
#' > ao2mo_full(mol, mo1, "full.h5", dataname = "new", compact = FALSE)
#' > view("full.h5", "new")
#' dataset ['eri_mo', 'new'], shape (100, 100)
#'
#' > ao2mo_full(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
#' > view("full.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 100)
#'
#' > ao2mo_full(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
#' > view("full.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 55)
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$full} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_full <- function(eri_or_mol, mo_coeff, erifile = NULL,
                       dataname = "eri_mo", intor = "int2e", ...) {
  .pyscf_call("pyscf.ao2mo", "full", .supplied_args())
}

#' Given four sets of orbitals corresponding to the four MO indices, transfer arbitrary... (\code{pyscf.ao2mo.general})
#'
#' Given four sets of orbitals corresponding to the four MO indices, transfer arbitrary spherical AO integrals to MO integrals. R interface to the Python object \code{pyscf.ao2mo.general}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.general} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param eri_or_mol ndarray or Mole object. If AO integrals are given as ndarray, it can be either 8-fold or 4-fold symmetry.  The integral transformation are computed incore (ie all intermediate are held in memory). If Mole object is given, AO integrals are generated on the fly and outcore algorithm is used (ie intermediate data are held on disk).
#' @param mo_coeffs 4-item list of ndarray. Four sets of orbital coefficients, corresponding to the four indices of (ij|kl)
#' @param erifile str or h5py File or h5py Group object. *Note* this argument is effective when eri_or_mol is Mole object. The file to store the transformed integrals.  If not given, the transformed integrals are held in memory. PySCF default: \code{NULL}.
#' @param dataname str. *Note* this argument is effective when eri_or_mol is Mole object. The dataset name in the erifile (ref the hierarchy of HDF5 format http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning different dataname, the existed integral file can be reused.  If the erifile contains the dataname, the new integrals data will overwrite the old one. PySCF default: \code{"eri_mo"}.
#' @param intor str. *Note* this argument is effective when eri_or_mol is Mole object. Name of the 2-electron integral.  Ref to \code{getints_by_shell} for the complete list of available 2-electron integral names. PySCF default: \code{"int2e"}.
#' @param ... Further arguments passed to the Python function.
#' @return If eri_or_mol is array or erifile is not give,  the function returns 2D array (or 3D array, if comp > 1) of transformed MO integrals.  The MO integrals may at most have 4-fold symmetry (if the four sets of orbitals are identical) or may not have the permutation symmetry (controlled by the kwargs compact). Otherwise, return the file/fileobject where the MO integrals are saved.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.general} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Given four sets of orbitals corresponding to the four MO indices,
#' transfer arbitrary spherical AO integrals to MO integrals.
#'
#' Args:
#'     eri_or_mol : ndarray or Mole object
#'         If AO integrals are given as ndarray, it can be either 8-fold or
#'         4-fold symmetry.  The integral transformation are computed incore
#'         (ie all intermediate are held in memory).
#'         If Mole object is given, AO integrals are generated on the fly and
#'         outcore algorithm is used (ie intermediate data are held on disk).
#'     mo_coeffs : 4-item list of ndarray
#'         Four sets of orbital coefficients, corresponding to the four
#'         indices of (ij|kl)
#'     erifile : str or h5py File or h5py Group object
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The file to store the transformed integrals.  If not given, the
#'         transformed integrals are held in memory.
#'
#' Kwargs:
#'     dataname : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The dataset name in the erifile (ref the hierarchy of HDF5 format
#'         http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning
#'         different dataname, the existed integral file can be reused.  If
#'         the erifile contains the dataname, the new integrals data will
#'         overwrite the old one.
#'     intor : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Name of the 2-electron integral.  Ref to getints_by_shell
#'         for the complete list of available 2-electron integral names
#'     aosym : int or str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Permutation symmetry for the AO integrals
#'
#'         | 4 or '4' or 's4': 4-fold symmetry (default)
#'         | '2ij' or 's2ij' : symmetry between i, j in (ij|kl)
#'         | '2kl' or 's2kl' : symmetry between k, l in (ij|kl)
#'         | 1 or '1' or 's1': no symmetry
#'         | 'a4ij' : 4-fold symmetry with anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a4kl' : 4-fold symmetry with anti-symmetry between k, l in (ij|kl) (TODO)
#'         | 'a2ij' : anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a2kl' : anti-symmetry between k, l in (ij|kl) (TODO)
#'
#'     comp : int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Components of the integrals, e.g. int2e_ip_sph has 3 components.
#'     max_memory : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The maximum size of cache to use (in MB), large cache may **not**
#'         improve performance.
#'     ioblk_size : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The block size for IO, large block size may **not** improve performance
#'     verbose : int
#'         Print level
#'     compact : bool
#'         When compact is TRUE, depending on the four orbital sets, the
#'         returned MO integrals has (up to 4-fold) permutation symmetry.
#'         If it's FALSE, the function will abandon any permutation symmetry,
#'         and return the "plain" MO integrals
#'
#' Returns:
#'     If eri_or_mol is array or erifile is not give,  the function returns 2D
#'     array (or 3D array, if comp > 1) of transformed MO integrals.  The MO
#'     integrals may at most have 4-fold symmetry (if the four sets of orbitals
#'     are identical) or may not have the permutation symmetry (controlled by
#'     the kwargs compact).
#'     Otherwise, return the file/fileobject where the MO integrals are saved.
#'
#'
#' Examples:
#'
#' > library(RPySCF)
#' > h5py <- reticulate::import("h5py")
#' > view <- function(h5file, dataname = "eri_mo") \{
#' +   f5 <- h5py$File(h5file, "r")
#' +   on.exit(f5$close())
#' +   cat(sprintf("dataset \%s, shape \%s\\n",
#' +       paste(reticulate::iterate(f5$keys()), collapse = ", "),
#' +       paste(f5[[dataname]]$shape, collapse = " x ")))
#' + \}
#' > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
#' > mo1 <- matrix(runif(mol$nao_nr() * 10), mol$nao_nr(), 10)
#' > mo2 <- matrix(runif(mol$nao_nr() * 8), mol$nao_nr(), 8)
#' > mo3 <- matrix(runif(mol$nao_nr() * 6), mol$nao_nr(), 6)
#' > mo4 <- matrix(runif(mol$nao_nr() * 4), mol$nao_nr(), 4)
#'
#' > eri1 <- ao2mo_general(eri, list(mo1, mo2, mo3, mo4))
#' > print(dim(eri1))
#' (80, 24)
#'
#' > eri1 <- ao2mo_general(eri, list(mo1, mo2, mo3, mo3))
#' > print(dim(eri1))
#' (80, 21)
#'
#' > eri1 <- ao2mo_general(eri, list(mo1, mo2, mo3, mo3), compact = FALSE)
#' > print(dim(eri1))
#' (80, 36)
#'
#' > eri1 <- ao2mo_general(eri, list(mo1, mo1, mo2, mo2))
#' > print(dim(eri1))
#' (55, 36)
#'
#' > eri1 <- ao2mo_general(eri, list(mo1, mo2, mo1, mo2))
#' > print(dim(eri1))
#' (80, 80)
#'
#' > ao2mo_general(mol, list(mo1, mo2, mo3, mo4), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 24)
#'
#' > ao2mo_general(mol, list(mo1, mo2, mo3, mo3), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 21)
#'
#' > ao2mo_general(mol, list(mo1, mo2, mo3, mo3), "oh2.h5", compact = FALSE)
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 36)
#'
#' > ao2mo_general(mol, list(mo1, mo1, mo2, mo2), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (55, 36)
#'
#' > ao2mo_general(mol, list(mo1, mo1, mo1, mo1), "oh2.h5", dataname = "new")
#' > view("oh2.h5", "new")
#' dataset ['eri_mo', 'new'], shape (55, 55)
#'
#' > ao2mo_general(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
#' +     intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
#' > view("oh2.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 100)
#'
#' > ao2mo_general(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
#' +     intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
#' > view("oh2.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 55)
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$general} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_general <- function(eri_or_mol, mo_coeffs, erifile = NULL,
                          dataname = "eri_mo", intor = "int2e", ...) {
  .pyscf_call("pyscf.ao2mo", "general", .supplied_args())
}

#' 2-electron integrals in AO basis (\code{pyscf.ao2mo.get_ao_eri})
#'
#' 2-electron integrals in AO basis R interface to the Python object \code{pyscf.ao2mo.get_ao_eri}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.get_ao_eri} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.get_ao_eri} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' 2-electron integrals in AO basis
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$get_ao_eri} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_get_ao_eri <- function(mol) {
  .pyscf_call("pyscf.ao2mo", "get_ao_eri", .supplied_args())
}

#' Transfer arbitrary spherical AO integrals to MO integrals, for given orbitals or four... (\code{pyscf.ao2mo.kernel})
#'
#' Transfer arbitrary spherical AO integrals to MO integrals, for given orbitals or four sets of orbitals.  See also \code{ao2mo_full} and \code{ao2mo_general}. R interface to the Python object \code{pyscf.ao2mo.kernel}.
#' The same Python object is also available as \code{get_mo_eri} (R: \code{ao2mo_get_mo_eri}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.kernel} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param eri_or_mol ndarray or Mole object. If AO integrals are given as ndarray, it can be either 8-fold or 4-fold symmetry.  The integral transformation are computed incore (ie all intermediate are held in memory). If Mole object is given, AO integrals are generated on the fly and outcore algorithm is used (ie intermediate data are held on disk).
#' @param mo_coeffs an np array or a list of arrays. A matrix of orbital coefficients if it is a numpy ndarray; Or four sets of orbital coefficients if it is a list of arrays, corresponding to the four indices of (ij|kl).
#' @param erifile str or h5py File or h5py Group object. *Note* this argument is effective when eri_or_mol is Mole object. The file to store the transformed integrals.  If not given, the return value is an array (in memory) of the transformed integrals. PySCF default: \code{NULL}.
#' @param dataname str. *Note* this argument is effective when eri_or_mol is Mole object. The dataset name in the erifile (ref the hierarchy of HDF5 format http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning different dataname, the existed integral file can be reused.  If the erifile contains the dataname, the new integrals data will overwrite the old one. PySCF default: \code{"eri_mo"}.
#' @param intor str. *Note* this argument is effective when eri_or_mol is Mole object. Name of the 2-electron integral.  Ref to \code{getints_by_shell} for the complete list of available 2-electron integral names. PySCF default: \code{"int2e"}.
#' @param ... Further arguments passed to the Python function.
#' @return If eri_or_mol is array or erifile is not give,  the function returns 2D array (or 3D array, if comp > 1) of transformed MO integrals.  The MO integrals may at most have 4-fold symmetry (if the four sets of orbitals are identical) or may not have the permutation symmetry (controlled by the kwargs compact). Otherwise, return the file/fileobject where the MO integrals are saved.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.kernel} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Transfer arbitrary spherical AO integrals to MO integrals, for given
#' orbitals or four sets of orbitals.  See also ao2mo_full and ao2mo_general.
#'
#' Args:
#'     eri_or_mol : ndarray or Mole object
#'         If AO integrals are given as ndarray, it can be either 8-fold or
#'         4-fold symmetry.  The integral transformation are computed incore
#'         (ie all intermediate are held in memory).
#'         If Mole object is given, AO integrals are generated on the fly and
#'         outcore algorithm is used (ie intermediate data are held on disk).
#'     mo_coeffs : an np array or a list of arrays
#'         A matrix of orbital coefficients if it is a numpy ndarray; Or four
#'         sets of orbital coefficients if it is a list of arrays,
#'         corresponding to the four indices of (ij|kl).
#'
#' Kwargs:
#'     erifile : str or h5py File or h5py Group object
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The file to store the transformed integrals.  If not given, the
#'         return value is an array (in memory) of the transformed integrals.
#'     dataname : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The dataset name in the erifile (ref the hierarchy of HDF5 format
#'         http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning
#'         different dataname, the existed integral file can be reused.  If
#'         the erifile contains the dataname, the new integrals data will
#'         overwrite the old one.
#'     intor : str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Name of the 2-electron integral.  Ref to getints_by_shell
#'         for the complete list of available 2-electron integral names
#'     aosym : int or str
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Permutation symmetry for the AO integrals
#'
#'         | 4 or '4' or 's4': 4-fold symmetry (default)
#'         | '2ij' or 's2ij' : symmetry between i, j in (ij|kl)
#'         | '2kl' or 's2kl' : symmetry between k, l in (ij|kl)
#'         | 1 or '1' or 's1': no symmetry
#'         | 'a4ij' : 4-fold symmetry with anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a4kl' : 4-fold symmetry with anti-symmetry between k, l in (ij|kl) (TODO)
#'         | 'a2ij' : anti-symmetry between i, j in (ij|kl) (TODO)
#'         | 'a2kl' : anti-symmetry between k, l in (ij|kl) (TODO)
#'
#'     comp : int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         Components of the integrals, e.g. int2e_ip_sph has 3 components.
#'     max_memory : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The maximum size of cache to use (in MB), large cache may **not**
#'         improve performance.
#'     ioblk_size : float or int
#'         *Note* this argument is effective when eri_or_mol is Mole object.
#'         The block size for IO, large block size may **not** improve performance
#'     verbose : int
#'         Print level
#'     compact : bool
#'         When compact is TRUE, depending on the four orbital sets, the
#'         returned MO integrals has (up to 4-fold) permutation symmetry.
#'         If it's FALSE, the function will abandon any permutation symmetry,
#'         and return the "plain" MO integrals
#'
#' Returns:
#'     If eri_or_mol is array or erifile is not give,  the function returns 2D
#'     array (or 3D array, if comp > 1) of transformed MO integrals.  The MO
#'     integrals may at most have 4-fold symmetry (if the four sets of orbitals
#'     are identical) or may not have the permutation symmetry (controlled by
#'     the kwargs compact).
#'     Otherwise, return the file/fileobject where the MO integrals are saved.
#'
#'
#' Examples:
#'
#' > library(RPySCF)
#' > h5py <- reticulate::import("h5py")
#' > view <- function(h5file, dataname = "eri_mo") \{
#' +   f5 <- h5py$File(h5file, "r")
#' +   on.exit(f5$close())
#' +   cat(sprintf("dataset \%s, shape \%s\\n",
#' +       paste(reticulate::iterate(f5$keys()), collapse = ", "),
#' +       paste(f5[[dataname]]$shape, collapse = " x ")))
#' + \}
#' > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
#' > mo1 <- matrix(runif(mol$nao_nr() * 10), mol$nao_nr(), 10)
#' > mo2 <- matrix(runif(mol$nao_nr() * 8), mol$nao_nr(), 8)
#' > mo3 <- matrix(runif(mol$nao_nr() * 6), mol$nao_nr(), 6)
#' > mo4 <- matrix(runif(mol$nao_nr() * 4), mol$nao_nr(), 4)
#'
#' > eri1 <- ao2mo_kernel(mol, mo1)
#' > print(dim(eri1))
#' (55, 55)
#'
#' > eri <- mol$intor("int2e_sph", aosym = "s8")
#' > eri1 <- ao2mo_kernel(eri, mo1, compact = FALSE)
#' > print(dim(eri1))
#' (100, 100)
#'
#' > ao2mo_kernel(mol, mo1, erifile = "full.h5")
#' > view("full.h5")
#' dataset ['eri_mo'], shape (55, 55)
#'
#' > ao2mo_kernel(mol, mo1, "full.h5", dataname = "new", compact = FALSE)
#' > view("full.h5", "new")
#' dataset ['eri_mo', 'new'], shape (100, 100)
#'
#' > ao2mo_kernel(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
#' > view("full.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 100)
#'
#' > ao2mo_kernel(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
#' > view("full.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 55)
#'
#' > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo4))
#' > print(dim(eri1))
#' (80, 24)
#'
#' > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo3))
#' > print(dim(eri1))
#' (80, 21)
#'
#' > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo3), compact = FALSE)
#' > print(dim(eri1))
#' (80, 36)
#'
#' > eri1 <- ao2mo_kernel(eri, list(mo1, mo1, mo2, mo2))
#' > print(dim(eri1))
#' (55, 36)
#'
#' > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo1, mo2))
#' > print(dim(eri1))
#' (80, 80)
#'
#' > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo4), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 24)
#'
#' > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo3), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 21)
#'
#' > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo3), "oh2.h5", compact = FALSE)
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (80, 36)
#'
#' > ao2mo_kernel(mol, list(mo1, mo1, mo2, mo2), "oh2.h5")
#' > view("oh2.h5")
#' dataset ['eri_mo'], shape (55, 36)
#'
#' > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5", dataname = "new")
#' > view("oh2.h5", "new")
#' dataset ['eri_mo', 'new'], shape (55, 55)
#'
#' > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
#' +     intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
#' > view("oh2.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 100)
#'
#' > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
#' +     intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
#' > view("oh2.h5")
#' dataset ['eri_mo', 'new'], shape (3, 100, 55)
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$kernel} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_kernel <- function(eri_or_mol, mo_coeffs, erifile = NULL,
                         dataname = "eri_mo", intor = "int2e", ...) {
  .pyscf_call("pyscf.ao2mo", "kernel", .supplied_args())
}

#' @rdname ao2mo_kernel
#' @export
ao2mo_get_mo_eri <- function(eri_or_mol, mo_coeffs, erifile = NULL,
                             dataname = "eri_mo", intor = "int2e", ...) {
  .pyscf_call("pyscf.ao2mo", "get_mo_eri", .supplied_args())
}

#' load 2e integrals from hdf5 file (\code{pyscf.ao2mo.load})
#'
#' load 2e integrals from hdf5 file R interface to the Python object \code{pyscf.ao2mo.load}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.load} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{eri}, \code{dataname} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("ao2mo")$load(eri, dataname)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param eri The 2-electron integrals to read: the name of an HDF5 file (character, e.g. written by \code{\link{ao2mo_full}} with a file name), an open h5py File or Group, or an object with a \code{name} field holding a file name; the dataset \code{dataname} is read from it. An array (e.g. an R matrix) or an h5py Dataset is returned unchanged. The object is a context manager: \code{$__enter__()} opens the file and returns the data, \code{$__exit__(NULL, NULL, NULL)} closes the file; in R it can be used as \code{with(x \%as\% eri, ...)} of reticulate. [Reconstructed based on pyscf source code, tested to work.]
#' @param dataname Character. Name of the dataset inside the HDF5 file or group given as \code{eri}. With \code{NULL} the whole file or group (an h5py object) is returned instead of a dataset. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"eri_mo"}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.ao2mo.addons.load} object.
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{dataname}}{(Installed default: \code{"eri_mo"}.)}
#'   \item{\code{feri}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.load} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' load 2e integrals from hdf5 file
#'
#' Usage:
#'     > library(reticulate)
#'     > with(ao2mo_load(erifile) \%as\% eri, \{
#'     +   print(eri$shape)
#'     + \})
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$load} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_load <- function(eri, dataname = "eri_mo", ...) {
  obj <- .pyscf_call("pyscf.ao2mo", "load", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Convert the 2e integrals (in Chemist's notation) between different level of... (\code{pyscf.ao2mo.restore})
#'
#' Convert the 2e integrals (in Chemist's notation) between different level of permutation symmetry (8-fold, 4-fold, or no symmetry) R interface to the Python object \code{pyscf.ao2mo.restore}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.ao2mo.restore} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{symmetry}, \code{norb} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param symmetry int or str. code to present the target symmetry of 2e integrals | 's8' or '8' or 8 : 8-fold symmetry | 's4' or '4' or 4 : 4-fold symmetry | 's1' or '1' or 1 : no symmetry | 's2ij' or '2ij' : symmetric ij pair for (ij|kl) (TODO) | 's2ij' or '2kl' : symmetric kl pair for (ij|kl) (TODO) Note the 4-fold symmetry requires (ij|kl) == (ij|lk) == (ij|lk) while (ij|kl) != (kl|ij) is not required.
#' @param eri ndarray. The symmetry of eri is determined by the size of eri and norb
#' @param norb int. The symmetry of eri is determined by the size of eri and norb
#' @param tao Not used by the function; accepted for compatibility. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return ndarray.  The shape depends on the target symmetry.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.ao2mo.restore} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the 2e integrals (in Chemist's notation) between different
#' level of permutation symmetry (8-fold, 4-fold, or no symmetry)
#'
#' Args:
#'     symmetry : int or str
#'         code to present the target symmetry of 2e integrals
#'
#'         | 's8' or '8' or 8 : 8-fold symmetry
#'         | 's4' or '4' or 4 : 4-fold symmetry
#'         | 's1' or '1' or 1 : no symmetry
#'         | 's2ij' or '2ij' : symmetric ij pair for (ij|kl) (TODO)
#'         | 's2ij' or '2kl' : symmetric kl pair for (ij|kl) (TODO)
#'
#'         Note the 4-fold symmetry requires (ij|kl) == (ij|lk) == (ij|lk)
#'         while (ij|kl) != (kl|ij) is not required.
#'
#'     eri : ndarray
#'         The symmetry of eri is determined by the size of eri and norb
#'     norb : int
#'         The symmetry of eri is determined by the size of eri and norb
#'
#' Returns:
#'     ndarray.  The shape depends on the target symmetry.
#'
#'         | 8 : (norb*(norb+1)/2)*(norb*(norb+1)/2+1)/2
#'         | 4 : (norb*(norb+1)/2, norb*(norb+1)/2)
#'         | 1 : (norb, norb, norb, norb)
#'
#' Examples:
#'
#' > library(RPySCF)
#' > library(RPySCF)
#' > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
#' > eri <- mol$intor("int2e")
#' > eri1 <- ao2mo_restore(1L, eri, mol$nao_nr())
#' > eri4 <- ao2mo_restore(4L, eri, mol$nao_nr())
#' > eri8 <- ao2mo_restore(8L, eri, mol$nao_nr())
#' > print(dim(eri1))
#' (7, 7, 7, 7)
#' > print(dim(eri1))
#' (28, 28)
#' > print(dim(eri1))
#' (406,)
#' }
#' @seealso \code{\link{pyscf.ao2mo}} for an overview of all \code{ao2mo} wrappers; \code{pyscf_import("ao2mo")$restore} for direct access to the Python object.
#' @noMd
#' @export
ao2mo_restore <- function(symmetry, eri, norb, tao = NULL) {
  .pyscf_call("pyscf.ao2mo", "restore", .supplied_args(),
              int_args = c("symmetry", "norb"))
}
