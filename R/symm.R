# Point-group symmetry
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module symm: Point-group symmetry
#'
#' The Python module \code{pyscf.symm} itself is loaded with \code{pyscf_import("symm")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.symm} has an R wrapper named \code{symm_<Python name>} (41 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{symm_SymmSys}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{symm_SymmSys}}}{Creates a SymmSys object, an internal helper of symmetry detection that holds the...}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{symm_alias_axes}}}{Rename axes, make it as close as possible to the ref axes.}
#'   \item{\code{\link{symm_argsort_coords}}}{Returns the 0-based integer indices that sort the rows of a coordinate matrix, first...}
#'   \item{\code{\link{symm_as_subgroup}}}{Determines the Abelian subgroup of a point group that PySCF uses (as in...}
#'   \item{\code{\link{symm_casimir_tensors}}}{Computes the charge-weighted Cartesian moment tensor of a set of points.}
#'   \item{\code{\link{symm_check_symm}}, \code{\link{symm_check_given_symm}}}{Check whether the declared symmetry (gpname) exists in the system.}
#'   \item{\code{\link{symm_closest_axes}}}{Finds which rows of axes are closest to the z, x and y axes of the reference frame ref...}
#'   \item{\code{\link{symm_detect_symm}}}{Detect the point group symmetry for given molecule.}
#'   \item{\code{\link{symm_direct_prod}}}{Computes the irreducible representation (irrep ID) of the direct product of every pair...}
#'   \item{\code{\link{symm_dump_symm_adapted_basis}}}{Placeholder that is not implemented in PySCF 2.15.0.}
#'   \item{\code{\link{symm_eigh}}}{Solve eigenvalue problem based on the symmetry information for basis.}
#'   \item{\code{\link{symm_find_symmetric_mo}}}{Find the list of MO of that thransform like particular irrep.}
#'   \item{\code{\link{symm_get_subgroup}}, \code{\link{symm_subgroup}}}{Returns the Abelian subgroup that PySCF uses for a point group (D2h or one of its...}
#'   \item{\code{\link{symm_householder}}}{Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the normalized vector...}
#'   \item{\code{\link{symm_irrep_id2name}}}{Convert the internal irrep ID to irrep symbol.}
#'   \item{\code{\link{symm_irrep_name}}}{Obsolete.}
#'   \item{\code{\link{symm_irrep_name2id}}}{Convert the irrep symbol to internal irrep ID.}
#'   \item{\code{\link{symm_is_identical_geometry}}}{A fast check to compare the geometry of two molecules using Casimir tensors.}
#'   \item{\code{\link{symm_label_orb_symm}}}{Label the symmetry of given orbitals.}
#'   \item{\code{\link{symm_linearmole_irrep_id2symb}}}{Converts an integer irrep ID of the linear-molecule groups "Dooh" or "Coov" to its...}
#'   \item{\code{\link{symm_linearmole_irrep_symb2id}}}{Converts an irrep symbol of the linear-molecule groups "Dooh" or "Coov" (e.g.}
#'   \item{\code{\link{symm_linearmole_symm_adapted_basis}}}{Builds symmetry-adapted linear combinations of the AOs of a linear molecule for the...}
#'   \item{\code{\link{symm_linearmole_symm_descent}}}{Map irreps to D2h or C2v.}
#'   \item{\code{\link{symm_parallel_vectors}}}{Tests whether two 3-vectors are parallel or antiparallel.}
#'   \item{\code{\link{symm_rotation_mat}}}{rotate angle theta along vec new(x,y,z) = R * old(x,y,z).}
#'   \item{\code{\link{symm_route}}}{Pick orbitals to form a determinant which has the right symmetry.}
#'   \item{\code{\link{symm_shift_atom}}}{Moves atoms to a new frame.}
#'   \item{\code{\link{symm_so3_irrep_id2symb}}}{Converts an integer irrep ID of the "SO3" group (atoms) to its symbol, e.g.}
#'   \item{\code{\link{symm_so3_irrep_symb2id}}}{Converts an irrep symbol of the "SO3" group (atoms), such as "d-2" or "p+0", to its...}
#'   \item{\code{\link{symm_sort_coords}}}{Returns the coordinate matrix with its rows sorted by x, then y, then z, using the...}
#'   \item{\code{\link{symm_std_symb}}}{std_symb('d2h') returns D2h; std_symb('D2H') returns D2h.}
#'   \item{\code{\link{symm_symm_adapted_basis}}}{Builds the symmetry-adapted basis (symmetry orbitals as linear combinations of AOs) of...}
#'   \item{\code{\link{symm_symm_identical_atoms}}}{Symmetry identical atoms.}
#'   \item{\code{\link{symm_symm_ops}}}{Returns the symmetry operations of D2h in the standard orientation as a named list (E,...}
#'   \item{\code{\link{symm_symmetrize_matrix}}}{Transforms a matrix in the AO basis to the symmetry-adapted basis, block by block.}
#'   \item{\code{\link{symm_symmetrize_multidim}}}{Symmetrize orbitals with respect to multidimensional irreps.}
#'   \item{\code{\link{symm_symmetrize_orb}}}{Symmetrize the given orbitals.}
#'   \item{\code{\link{symm_symmetrize_space}}}{Symmetrize the given orbital space.}
#'   \item{\code{\link{symm_tot_parity_odd}}}{Tells whether the real spherical harmonic with angular momentum l and component m...}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("symm.Dmatrix")}: \code{Dmatrix}, \code{addons}, \code{basis}, \code{cg}, \code{geom}, \code{param}, \code{sph}.
#'
#' @section Constants:
#' Module-level constants, read as \code{pyscf_import("symm")$NAME}: \code{MULTI_IRREPS}, \code{OPERATOR_TABLE}, \code{TOLERANCE}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.symm
#' @noMd
NULL

#' Rename axes, make it as close as possible to the ref axes (\code{pyscf.symm.alias_axes})
#'
#' Rename axes, make it as close as possible to the ref axes R interface to the Python object \code{pyscf.symm.alias_axes}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.alias_axes} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param axes 3 x 3 numeric matrix; its rows are the x, y and z axes to rename. [Reconstructed based on pyscf source code, tested to work.]
#' @param ref 3 x 3 numeric matrix; reference axes (rows), e.g. \code{diag(3)}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.alias_axes} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Rename axes, make it as close as possible to the ref axes
#'
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$alias_axes} for direct access to the Python object.
#' @noMd
#' @export
symm_alias_axes <- function(axes, ref) {
  .pyscf_call("pyscf.symm", "alias_axes", .supplied_args())
}

#' Returns the 0-based integer indices that sort the rows of a coordinate matrix, first... (\code{pyscf.symm.argsort_coords})
#'
#' Returns the 0-based integer indices that sort the rows of a coordinate matrix, first by x, then by y, then by z. Before sorting, the coordinates are put on a grid (spacing set by \code{tol} or \code{decimals}): they are divided by the spacing, shifted by 0.5 and truncated toward zero, so that nearly equal values compare as equal. Because of the truncation the grid cell around 0 is twice as wide as the others. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.argsort_coords}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.argsort_coords}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coords Numeric matrix of coordinates, one row (x, y, z) per point (atom). [Reconstructed based on pyscf source code, tested to work.]
#' @param decimals Integer or NULL. Number of decimal places for the rounding grid (grid spacing 1/2^floor(3.3219281 * decimals), about 10^-decimals); if NULL, the spacing is derived from \code{tol}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param tol PySCF default: \code{0.05}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$argsort_coords} for direct access to the Python object.
#' @noMd
#' @export
symm_argsort_coords <- function(coords, decimals = NULL, tol = 0.05) {
  .pyscf_call("pyscf.symm", "argsort_coords", .supplied_args())
}

#' Determines the Abelian subgroup of a point group that PySCF uses (as in... (\code{pyscf.symm.as_subgroup})
#'
#' Determines the Abelian subgroup of a point group that PySCF uses (as in \code{\link{symm_get_subgroup}}), or the requested \code{subgroup}, and the axes adapted to it. Returns a list of the subgroup symbol and the (possibly rotated or reordered) 3 x 3 axes matrix. An error is raised if \code{subgroup} is not among the subgroups that PySCF lists for that Abelian group (e.g. \code{"C3v"} for \code{"D6h"}). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.as_subgroup}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.as_subgroup}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param topgroup Character. Symbol of the full point group, e.g. \code{"D6h"} or \code{"Td"}, as found by \code{\link{symm_detect_symm}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param axes Numeric 3 x 3 matrix whose rows are the x, y and z axes of the molecular frame (as returned by \code{\link{symm_detect_symm}}). [Reconstructed based on pyscf source code, tested to work.]
#' @param subgroup Character or NULL. Symbol of the wanted Abelian subgroup, e.g. \code{"C2v"} or \code{"Cs"}; if NULL (or not a string), the subgroup chosen by \code{\link{symm_get_subgroup}} is used. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$as_subgroup} for direct access to the Python object.
#' @noMd
#' @export
symm_as_subgroup <- function(topgroup, axes, subgroup = NULL) {
  .pyscf_call("pyscf.symm", "as_subgroup", .supplied_args())
}

#' Computes the charge-weighted Cartesian moment tensor of a set of points (\code{pyscf.symm.casimir_tensors})
#'
#' Computes the charge-weighted Cartesian moment tensor of a set of points: for \code{order} 1 the vector sum of q_i r_i, for order 2 the 3 x 3 matrix sum of q_i r_i r_i, and for order 3 the 3 x 3 x 3 array. Other orders raise an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.casimir_tensors}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.casimir_tensors}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{order} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param r Numeric matrix of coordinates, one row (x, y, z) per point (atom). [Reconstructed based on pyscf source code, tested to work.]
#' @param q Numeric 1-d array of weights (charges), one per row of \code{r}, e.g. \code{as.array(c(1, 2, 1))}; a plain R vector of length > 1 is passed as a Python list and raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param order Integer 1, 2 or 3. Rank of the returned tensor; any other value raises an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$casimir_tensors} for direct access to the Python object.
#' @noMd
#' @export
symm_casimir_tensors <- function(r, q, order = 1L) {
  .pyscf_call("pyscf.symm", "casimir_tensors", .supplied_args(),
              int_args = c("order"))
}

#' Check whether the declared symmetry (gpname) exists in the system (\code{pyscf.symm.check_symm})
#'
#' Check whether the declared symmetry (gpname) exists in the system R interface to the Python object \code{pyscf.symm.check_symm}.
#' The same Python object is also available as \code{check_given_symm} (R: \code{symm_check_given_symm}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.check_symm} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname str. point group name
#' @param atoms list. [[symbol, [x, y, z]], [symbol, [x, y, z]], ...]
#' @param basis Named list mapping element symbols or atom labels to basis sets (e.g. \code{mol$`_basis`}). Used to decide which atoms are equivalent: atoms with different labels (such as \code{"H"} and \code{"H1"}) are equivalent only when \code{basis} gives them the same basis. The basis functions themselves are not checked. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.check_symm} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Check whether the declared symmetry (gpname) exists in the system
#'
#' If basis is specified, this function checks also the basis functions have
#' the required symmetry.
#'
#' Args:
#'     gpname: str
#'         point group name
#'     atoms: list
#'         [[symbol, [x, y, z]], [symbol, [x, y, z]], ...]
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$check_symm} for direct access to the Python object.
#' @noMd
#' @export
symm_check_symm <- function(gpname, atoms, basis = NULL) {
  .pyscf_call("pyscf.symm", "check_symm", .supplied_args())
}

#' @rdname symm_check_symm
#' @export
symm_check_given_symm <- function(gpname, atoms, basis = NULL) {
  .pyscf_call("pyscf.symm", "check_given_symm", .supplied_args())
}

#' Finds which rows of axes are closest to the z, x and y axes of the reference frame ref... (\code{pyscf.symm.closest_axes})
#'
#' Finds which rows of \code{axes} are closest to the z, x and y axes of the reference frame \code{ref} (z is chosen first, then x, then y). Returns three 0-based row indices (x_id, y_id, z_id). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.closest_axes}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.closest_axes}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param axes Numeric 3 x 3 matrix whose rows are the axes to be matched to \code{ref}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ref Numeric 3 x 3 matrix whose rows are the reference x, y and z axes. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$closest_axes} for direct access to the Python object.
#' @noMd
#' @export
symm_closest_axes <- function(axes, ref) {
  .pyscf_call("pyscf.symm", "closest_axes", .supplied_args())
}

#' Detect the point group symmetry for given molecule (\code{pyscf.symm.detect_symm})
#'
#' Detect the point group symmetry for given molecule. R interface to the Python object \code{pyscf.symm.detect_symm}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.detect_symm} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{verbose} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms List of atoms in PySCF internal format, one \code{list(symbol, c(x, y, z))} per atom (e.g. \code{mol$`_atom`}, Bohr). The result is \code{list(group name, charge center, axes)}, the axes as a 3 x 3 matrix with one row each for the new x, y and z axis. [Reconstructed based on pyscf source code, tested to work.]
#' @param basis Named list mapping element symbols or atom labels to basis sets (e.g. \code{mol$`_basis`}). Atoms with different labels (such as \code{"H"} and \code{"H1"}) count as equivalent only when they have the same basis; without \code{basis} differently labelled atoms are not equivalent. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param verbose Integer print level of the PySCF logger (0 = quiet, ..., 9 = most output); at 5 (debug) or higher the geometry tolerance, principal moments and highest rotation axis are printed. The result does not depend on it. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{2L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.detect_symm} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Detect the point group symmetry for given molecule.
#'
#' Return group name, charge center, and nex_axis (three rows for x,y,z)
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$detect_symm} for direct access to the Python object.
#' @noMd
#' @export
symm_detect_symm <- function(atoms, basis = NULL, verbose = 2L) {
  .pyscf_call("pyscf.symm", "detect_symm", .supplied_args(),
              int_args = c("verbose"))
}

#' Computes the irreducible representation (irrep ID) of the direct product of every pair... (\code{pyscf.symm.direct_prod})
#'
#' Computes the irreducible representation (irrep ID) of the direct product of every pair of irreps in \code{orbsym1} and \code{orbsym2}. Returns an integer matrix of size length(orbsym1) x length(orbsym2). For the groups \code{"SO3"}, \code{"Dooh"} and \code{"Coov"}, the product of two different degenerate irreps (two E irreps, or two non-s irreps for \code{"SO3"}), which is not a single irrep, is marked with -1; the product of an irrep with itself is given as 0, the totally symmetric irrep. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.direct_prod}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.direct_prod}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param orbsym1 Integer 1-d array of irrep IDs (as from \code{\link{symm_irrep_name2id}}), e.g. \code{as.array(c(0L, 3L))}; a plain R vector of length > 1 is passed as a Python list and raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param orbsym2 Integer 1-d array of irrep IDs (as from \code{\link{symm_irrep_name2id}}), e.g. \code{as.array(c(0L, 3L))}. A plain R vector of length > 1 is passed as a Python list, which works only for D2h and its subgroups; for \code{"SO3"}, \code{"Dooh"} and \code{"Coov"} it raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param groupname Character. Point group of the irrep IDs: \code{"SO3"}, \code{"Dooh"}, \code{"Coov"}, or any other value for D2h and its subgroups (the product is then the bitwise XOR of the IDs). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"D2h"}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$direct_prod} for direct access to the Python object.
#' @noMd
#' @export
symm_direct_prod <- function(orbsym1, orbsym2, groupname = "D2h") {
  .pyscf_call("pyscf.symm", "direct_prod", .supplied_args())
}

#' Placeholder that is not implemented in PySCF 2.15.0 (\code{pyscf.symm.dump_symm_adapted_basis})
#'
#' Placeholder that is not implemented in PySCF 2.15.0: calling it always raises a \code{PointGroupSymmetryError} ("TODO"). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.dump_symm_adapted_basis}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.dump_symm_adapted_basis}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param so Not used: the function always raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$dump_symm_adapted_basis} for direct access to the Python object.
#' @noMd
#' @export
symm_dump_symm_adapted_basis <- function(mol, so) {
  .pyscf_call("pyscf.symm", "dump_symm_adapted_basis", .supplied_args())
}

#' Solve eigenvalue problem based on the symmetry information for basis (\code{pyscf.symm.eigh})
#'
#' Solve eigenvalue problem based on the symmetry information for basis. See also pyscf/lib/linalg_helper.py \code{eigh_by_blocks} R interface to the Python object \code{pyscf.symm.eigh}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.eigh} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param h Symmetric (Hermitian) matrix in a symmetry-adapted basis, e.g. a Fock or core Hamiltonian matrix transformed with \code{mol$symm_orb}. [Taken from pyscf help prose]
#' @param orbsym Integer vector. Irrep ID of each orbital (as in \code{\link{symm_label_orb_symm}} with \code{mol$irrep_id}). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.eigh} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Solve eigenvalue problem based on the symmetry information for basis.
#' See also pyscf/lib/linalg_helper.py eigh_by_blocks
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", symmetry = TRUE)
#' > c <- do.call(cbind, mol$symm_orb)
#' > vnuc_so <- t(c) \%*\% mol$intor("int1e_nuc_sph") \%*\% c
#' > orbsym <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, c)
#' > symm_eigh(vnuc_so, orbsym)
#' (array([-4.50766885, -1.80666351, -1.7808565 , -1.7808565 , -1.74189134,
#'         -0.98998583, -0.98998583, -0.40322226, -0.30242374, -0.07608981]),
#'  ...)
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$eigh} for direct access to the Python object.
#' @noMd
#' @export
symm_eigh <- function(h, orbsym) {
  .pyscf_call("pyscf.symm", "eigh", .supplied_args())
}

#' Find the list of MO of that thransform like particular irrep (\code{pyscf.symm.find_symmetric_mo})
#'
#' Find the list of MO of that thransform like particular irrep R interface to the Python object \code{pyscf.symm.find_symmetric_mo}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.find_symmetric_mo} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param moso 2D float array. Overlap matrix of symmetry-adapted AO and MO, it can be obtained by reduce(numpy$dot, (Conj(t(csym)), s, mo)), where csym taken from mol$symm_orb, and s is the AO overlap matrix
#' @param ovlpso 2D float array. Overlap matrix between symmetry-adapted AO, it can be obtained by reduce(numpy$dot, (Conj(t(csym)), s, csym))
#' @param thr float. Threshold to consider MO symmetry-adapted. PySCF default: \code{1e-08}.
#' @return 1D bool array to select symmetry adapted MO
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.find_symmetric_mo} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Find the list of MO of that thransform like particular irrep
#'
#' Args:
#'     moso : 2D float array
#'         Overlap matrix of symmetry-adapted AO and MO, it can be obtained
#'         by reduce(numpy$dot, (Conj(t(csym)), s, mo)), where csym taken from
#'         mol$symm_orb, and s is the AO overlap matrix
#'     ovlpso : 2D float array
#'         Overlap matrix between symmetry-adapted AO, it can be obtained
#'         by reduce(numpy$dot, (Conj(t(csym)), s, csym))
#'
#' Kwargs:
#'     thr : float
#'         Threshold to consider MO symmetry-adapted
#'
#' Returns:
#'     1D bool array to select symmetry adapted MO
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$find_symmetric_mo} for direct access to the Python object.
#' @noMd
#' @export
symm_find_symmetric_mo <- function(moso, ovlpso, thr = 1e-08) {
  .pyscf_call("pyscf.symm", "find_symmetric_mo", .supplied_args())
}

#' Returns the Abelian subgroup that PySCF uses for a point group (D2h or one of its... (\code{pyscf.symm.get_subgroup})
#'
#' Returns the Abelian subgroup that PySCF uses for a point group (D2h or one of its subgroups; \code{"SO3"}, \code{"Dooh"} and \code{"Coov"} are kept), together with the axes adapted to it. The result is a list of the subgroup symbol and the 3 x 3 axes matrix (rows may be reordered). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.get_subgroup}.
#' The same Python object is also available as \code{subgroup} (R: \code{symm_subgroup}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.get_subgroup}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param axes Numeric 3 x 3 matrix whose rows are the x, y and z axes of the molecular frame (as returned by \code{\link{symm_detect_symm}}); returned unchanged or with reordered rows. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$get_subgroup} for direct access to the Python object.
#' @noMd
#' @export
symm_get_subgroup <- function(gpname, axes) {
  .pyscf_call("pyscf.symm", "get_subgroup", .supplied_args())
}

#' @rdname symm_get_subgroup
#' @export
symm_subgroup <- function(gpname, axes) {
  .pyscf_call("pyscf.symm", "subgroup", .supplied_args())
}

#' Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the normalized vector... (\code{pyscf.symm.householder})
#'
#' Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the normalized vector v, i.e. the mirror operation for the plane perpendicular to \code{vec}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.householder}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.householder}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param vec Numeric vector of length 3, the normal of the mirror plane; it is normalized internally. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$householder} for direct access to the Python object.
#' @noMd
#' @export
symm_householder <- function(vec) {
  .pyscf_call("pyscf.symm", "householder", .supplied_args())
}

#' Convert the internal irrep ID to irrep symbol (\code{pyscf.symm.irrep_id2name})
#'
#' Convert the internal irrep ID to irrep symbol R interface to the Python object \code{pyscf.symm.irrep_id2name}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.irrep_id2name} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{irrep_id} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname str. The point group symbol
#' @param irrep_id int. See IRREP_ID_TABLE in pyscf/symm/param.py
#' @return Irrep symbol, str
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.irrep_id2name} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the internal irrep ID to irrep symbol
#'
#' Args:
#'     gpname : str
#'         The point group symbol
#'     irrep_id : int
#'         See IRREP_ID_TABLE in pyscf/symm/param.py
#'
#' Returns:
#'     Irrep symbol, str
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$irrep_id2name} for direct access to the Python object.
#' @noMd
#' @export
symm_irrep_id2name <- function(gpname, irrep_id) {
  .pyscf_call("pyscf.symm", "irrep_id2name", .supplied_args(),
              int_args = c("irrep_id"))
}

#' Obsolete (\code{pyscf.symm.irrep_name})
#'
#' Obsolete: calling it always raises a \code{PointGroupSymmetryError}. Use \code{\link{symm_irrep_id2name}} instead. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.irrep_name}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.irrep_name}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param pgname Character. Point group symbol; not used, since the function always raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param irrep_id Not used: the function always raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$irrep_name} for direct access to the Python object.
#' @noMd
#' @export
symm_irrep_name <- function(pgname, irrep_id) {
  .pyscf_call("pyscf.symm", "irrep_name", .supplied_args())
}

#' Convert the irrep symbol to internal irrep ID (\code{pyscf.symm.irrep_name2id})
#'
#' Convert the irrep symbol to internal irrep ID R interface to the Python object \code{pyscf.symm.irrep_name2id}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.irrep_name2id} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname str. The point group symbol
#' @param symb str. Irrep symbol
#' @return Irrep ID, int
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.irrep_name2id} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the irrep symbol to internal irrep ID
#'
#' Args:
#'     gpname : str
#'         The point group symbol
#'     symb : str
#'         Irrep symbol
#'
#' Returns:
#'     Irrep ID, int
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$irrep_name2id} for direct access to the Python object.
#' @noMd
#' @export
symm_irrep_name2id <- function(gpname, symb) {
  .pyscf_call("pyscf.symm", "irrep_name2id", .supplied_args())
}

#' A fast check to compare the geometry of two molecules using Casimir tensors (\code{pyscf.symm.is_identical_geometry})
#'
#' A fast check to compare the geometry of two molecules using Casimir tensors R interface to the Python object \code{pyscf.symm.is_identical_geometry}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.is_identical_geometry} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coords1 Numeric matrix of the first geometry, one row (x, y, z) per atom. [Reconstructed based on pyscf source code, tested to work.]
#' @param coords2 Numeric matrix of the second geometry, same shape as \code{coords1}. [Reconstructed based on pyscf source code, tested to work.]
#' @param weights Numeric 1-d array with one weight per atom, e.g. \code{mol$atom_charges()} (PySCF uses the nuclear charges), used in the Casimir tensors that are compared; wrap a plain R vector in \code{as.array()}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.is_identical_geometry} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' A fast check to compare the geometry of two molecules using Casimir tensors
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$is_identical_geometry} for direct access to the Python object.
#' @noMd
#' @export
symm_is_identical_geometry <- function(coords1, coords2, weights) {
  .pyscf_call("pyscf.symm", "is_identical_geometry", .supplied_args())
}

#' Label the symmetry of given orbitals (\code{pyscf.symm.label_orb_symm})
#'
#' Label the symmetry of given orbitals R interface to the Python object \code{pyscf.symm.label_orb_symm}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.label_orb_symm} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param irrep_name list of str or int. A list of irrep ID or name,  it can be either mol$irrep_id or mol$irrep_name.  It can affect the return "label".
#' @param symm_orb list of 2d array. the symmetry adapted basis
#' @param mo 2d array. the orbitals to label
#' @param s AO overlap matrix (\code{mol$nao_nr()} x \code{mol$nao_nr()}) used as the metric when projecting the orbitals on the symmetry-adapted basis. \code{NULL} computes the overlap of \code{mol}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param check Logical. If \code{TRUE}, an orbital whose weight in its dominant irrep is below \code{1 - 100 * tol} gives an error, and below \code{1 - tol} a warning. If \code{FALSE}, each orbital gets the label of its dominant irrep without a check. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param tol Numeric tolerance for the check of symmetry purity (used when \code{check = TRUE}): error when the weight of the dominant irrep is below \code{1 - 100 * tol}, warning when below \code{1 - tol}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-09}.
#' @return list of symbols or integers to represent the irreps for the given orbitals
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.label_orb_symm} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Label the symmetry of given orbitals
#'
#' irrep_name can be either the symbol or the ID of the irreducible
#' representation.  If the ID is provided, it returns the numeric code
#' associated with XOR operator, see symm$param$IRREP_ID_TABLE
#'
#' Args:
#'     mol : an instance of Mole
#'
#'     irrep_name : list of str or int
#'         A list of irrep ID or name,  it can be either mol$irrep_id or
#'         mol$irrep_name.  It can affect the return "label".
#'     symm_orb : list of 2d array
#'         the symmetry adapted basis
#'     mo : 2d array
#'         the orbitals to label
#'
#' Returns:
#'     list of symbols or integers to represent the irreps for the given
#'     orbitals
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", verbose = 0L, symmetry = 1L)
#' > mf <- scf_RHF(mol)
#' > mf$kernel()
#' > symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mf$mo_coeff)
#' ['Ag', 'B1u', 'Ag', 'B1u', 'B2u', 'B3u', 'Ag', 'B2g', 'B3g', 'B1u']
#' > symm_label_orb_symm(mol, mol$irrep_id, mol$symm_orb, mf$mo_coeff)
#' [0, 5, 0, 5, 6, 7, 0, 2, 3, 5]
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$label_orb_symm} for direct access to the Python object.
#' @noMd
#' @export
symm_label_orb_symm <- function(mol, irrep_name, symm_orb, mo, s = NULL,
                                check = TRUE, tol = 1e-09) {
  .pyscf_call("pyscf.symm", "label_orb_symm", .supplied_args())
}

#' Converts an integer irrep ID of the linear-molecule groups "Dooh" or "Coov" to its... (\code{pyscf.symm.linearmole_irrep_id2symb})
#'
#' Converts an integer irrep ID of the linear-molecule groups \code{"Dooh"} or \code{"Coov"} to its symbol (e.g. \code{"A1g"}, \code{"E1ux"}). Returns a character string; an unknown group or ID raises an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.linearmole_irrep_id2symb}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.linearmole_irrep_id2symb}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param irrep_id Integer irrep ID of the group \code{gpname} (\code{"Dooh"} or \code{"Coov"}). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$linearmole_irrep_id2symb} for direct access to the Python object.
#' @noMd
#' @export
symm_linearmole_irrep_id2symb <- function(gpname, irrep_id) {
  .pyscf_call("pyscf.symm", "linearmole_irrep_id2symb", .supplied_args())
}

#' Converts an irrep symbol of the linear-molecule groups "Dooh" or "Coov" (e.g (\code{pyscf.symm.linearmole_irrep_symb2id})
#'
#' Converts an irrep symbol of the linear-molecule groups \code{"Dooh"} or \code{"Coov"} (e.g. \code{"E1x"}) to its integer irrep ID. An unknown group or symbol raises an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.linearmole_irrep_symb2id}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.linearmole_irrep_symb2id}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param symb Character. Irrep symbol of the group \code{gpname}, e.g. \code{"A1g"} or \code{"E1ux"} for \code{"Dooh"} and \code{"E1x"} for \code{"Coov"}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$linearmole_irrep_symb2id} for direct access to the Python object.
#' @noMd
#' @export
symm_linearmole_irrep_symb2id <- function(gpname, symb) {
  .pyscf_call("pyscf.symm", "linearmole_irrep_symb2id", .supplied_args())
}

#' Builds symmetry-adapted linear combinations of the AOs of a linear molecule for the... (\code{pyscf.symm.linearmole_symm_adapted_basis})
#'
#' Builds symmetry-adapted linear combinations of the AOs of a linear molecule for the groups \code{"Dooh"} or \code{"Coov"} (spherical GTOs only). Returns a list of two elements: a list of coefficient matrices (AOs in rows, one matrix per irrep) and the integer vector of the corresponding irrep IDs. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.linearmole_symm_adapted_basis}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.linearmole_symm_adapted_basis}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{orig} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param orig Numeric vector of length 3 (or 0). Origin of the symmetry frame in Bohr, in the coordinate system of \code{mol}; it is subtracted from the atomic coordinates before they are rotated to the frame given by \code{coordinates}. For the linear groups the shifted coordinates are only used to pair the atoms related by the mirror plane perpendicular to the axis, which is done by sorting, so for an ordinary linear molecule the result is the same for any \code{orig}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param coordinates NULL or a numeric 3 x 3 matrix whose rows are the axes of the symmetry frame (the molecular axis is z), e.g. the axes from \code{\link{symm_detect_symm}}; NULL means the identity matrix. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$linearmole_symm_adapted_basis} for direct access to the Python object.
#' @noMd
#' @export
symm_linearmole_symm_adapted_basis <- function(mol, gpname, orig = 0L,
                                               coordinates = NULL) {
  .pyscf_call("pyscf.symm", "linearmole_symm_adapted_basis", .supplied_args(),
              int_args = c("orig"))
}

#' Map irreps to D2h or C2v (\code{pyscf.symm.linearmole_symm_descent})
#'
#' Map irreps to D2h or C2v R interface to the Python object \code{pyscf.symm.linearmole_symm_descent}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.linearmole_symm_descent} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group of the linear molecule, \code{"Dooh"} or \code{"Coov"}. [Taken from pyscf help prose]
#' @param irrep_id Integer. One irrep ID in the linear group (a vector of IDs is not accepted); the result is the ID in D2h (for \code{"Dooh"}) or C2v (for \code{"Coov"}). [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.linearmole_symm_descent} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Map irreps to D2h or C2v
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$linearmole_symm_descent} for direct access to the Python object.
#' @noMd
#' @export
symm_linearmole_symm_descent <- function(gpname, irrep_id) {
  .pyscf_call("pyscf.symm", "linearmole_symm_descent", .supplied_args())
}

#' Tests whether two 3-vectors are parallel or antiparallel (\code{pyscf.symm.parallel_vectors})
#'
#' Tests whether two 3-vectors are parallel or antiparallel. Returns TRUE also when either vector is zero within \code{tol}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.parallel_vectors}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.parallel_vectors}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param v1 Numeric vector of length 3. [Reconstructed based on pyscf source code, tested to work.]
#' @param v2 Numeric vector of length 3. [Reconstructed based on pyscf source code, tested to work.]
#' @param tol Numeric. Tolerance below which all components of a vector count as zero. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1e-05}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$parallel_vectors} for direct access to the Python object.
#' @noMd
#' @export
symm_parallel_vectors <- function(v1, v2, tol = 1e-05) {
  .pyscf_call("pyscf.symm", "parallel_vectors", .supplied_args())
}

#' rotate angle theta along vec new(x,y,z) = R * old(x,y,z) (\code{pyscf.symm.rotation_mat})
#'
#' rotate angle theta along vec new(x,y,z) = R * old(x,y,z) R interface to the Python object \code{pyscf.symm.rotation_mat}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.rotation_mat} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param vec Numeric vector of length 3, the rotation axis (normalized internally). [Taken from pyscf help prose]
#' @param theta Rotation angle in radians. [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.rotation_mat} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' rotate angle theta along vec
#' new(x,y,z) = R * old(x,y,z)
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$rotation_mat} for direct access to the Python object.
#' @noMd
#' @export
symm_rotation_mat <- function(vec, theta) {
  .pyscf_call("pyscf.symm", "rotation_mat", .supplied_args())
}

#' Pick orbitals to form a determinant which has the right symmetry (\code{pyscf.symm.route})
#'
#' Pick orbitals to form a determinant which has the right symmetry. If solution is not found, return list() R interface to the Python object \code{pyscf.symm.route}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.route} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param target Integer irrep ID of the wanted determinant (product of the occupied orbitals' irreps). [Reconstructed based on pyscf source code, tested to work.]
#' @param nelec Integer. Number of orbitals (electrons) to pick. [Reconstructed based on pyscf source code, tested to work.]
#' @param orbsym Integer vector. Irrep ID of each orbital (as in \code{\link{symm_label_orb_symm}} with \code{mol$irrep_id}). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.route} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Pick orbitals to form a determinant which has the right symmetry.
#' If solution is not found, return list()
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$route} for direct access to the Python object.
#' @noMd
#' @export
symm_route <- function(target, nelec, orbsym) {
  .pyscf_call("pyscf.symm", "route", .supplied_args())
}

#' Moves atoms to a new frame (\code{pyscf.symm.shift_atom})
#'
#' Moves atoms to a new frame: subtracts \code{orig} from each atomic position and projects the result on the rows of \code{axis}. Returns the atoms as a list of (symbol, coordinates) pairs in the same length unit as the input. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.shift_atom}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.shift_atom}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms Atoms as a list of (symbol, coordinates) pairs, e.g. \code{mol$`_atom`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param orig Numeric vector of length 3. New origin, subtracted from every atomic position (same length unit as \code{atoms}). [Reconstructed based on pyscf source code, tested to work.]
#' @param axis Numeric 3 x 3 matrix whose rows are the new x, y and z axes; the shifted positions are projected on these rows. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$shift_atom} for direct access to the Python object.
#' @noMd
#' @export
symm_shift_atom <- function(atoms, orig, axis) {
  .pyscf_call("pyscf.symm", "shift_atom", .supplied_args())
}

#' Converts an integer irrep ID of the "SO3" group (atoms) to its symbol, e.g (\code{pyscf.symm.so3_irrep_id2symb})
#'
#' Converts an integer irrep ID of the \code{"SO3"} group (atoms) to its symbol, e.g. 211 gives \code{"d-2"}. An unknown ID raises an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.so3_irrep_id2symb}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.so3_irrep_id2symb}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param irrep_id Integer irrep ID of the \code{"SO3"} group, e.g. 211. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$so3_irrep_id2symb} for direct access to the Python object.
#' @noMd
#' @export
symm_so3_irrep_id2symb <- function(irrep_id) {
  .pyscf_call("pyscf.symm", "so3_irrep_id2symb", .supplied_args())
}

#' Converts an irrep symbol of the "SO3" group (atoms), such as "d-2" or "p+0", to its... (\code{pyscf.symm.so3_irrep_symb2id})
#'
#' Converts an irrep symbol of the \code{"SO3"} group (atoms), such as \code{"d-2"} or \code{"p+0"}, to its integer irrep ID. The symbol is not case sensitive; an unknown symbol raises an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.so3_irrep_symb2id}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.so3_irrep_symb2id}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param symb Character. Irrep symbol of the \code{"SO3"} group: an angular momentum letter followed by the signed m value, e.g. \code{"d-2"} or \code{"p+0"}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$so3_irrep_symb2id} for direct access to the Python object.
#' @noMd
#' @export
symm_so3_irrep_symb2id <- function(symb) {
  .pyscf_call("pyscf.symm", "so3_irrep_symb2id", .supplied_args())
}

#' Returns the coordinate matrix with its rows sorted by x, then y, then z, using the... (\code{pyscf.symm.sort_coords})
#'
#' Returns the coordinate matrix with its rows sorted by x, then y, then z, using the ordering of \code{\link{symm_argsort_coords}} with tolerance \code{tol}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.sort_coords}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.sort_coords}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coords Numeric matrix of coordinates, one row (x, y, z) per point (atom). [Reconstructed based on pyscf source code, tested to work.]
#' @param decimals Accepted but not used in PySCF 2.15.0: the sorting always uses \code{tol}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param tol PySCF default: \code{0.05}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$sort_coords} for direct access to the Python object.
#' @noMd
#' @export
symm_sort_coords <- function(coords, decimals = NULL, tol = 0.05) {
  .pyscf_call("pyscf.symm", "sort_coords", .supplied_args())
}

#' std_symb('d2h') returns D2h; std_symb('D2H') returns D2h (\code{pyscf.symm.std_symb})
#'
#' std_symb('d2h') returns D2h; std_symb('D2H') returns D2h R interface to the Python object \code{pyscf.symm.std_symb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.std_symb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol in any letter case, e.g. \code{"d2h"}; returned as \code{"D2h"}. [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.std_symb} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' std_symb('d2h') returns D2h; std_symb('D2H') returns D2h
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$std_symb} for direct access to the Python object.
#' @noMd
#' @export
symm_std_symb <- function(gpname) {
  .pyscf_call("pyscf.symm", "std_symb", .supplied_args())
}

#' Builds the symmetry-adapted basis (symmetry orbitals as linear combinations of AOs) of... (\code{pyscf.symm.symm_adapted_basis})
#'
#' Builds the symmetry-adapted basis (symmetry orbitals as linear combinations of AOs) of a molecule for a point group (D2h and its subgroups; \code{"SO3"}, \code{"Dooh"} and \code{"Coov"} are delegated to the specialised functions). Returns a list of two elements: a list of coefficient matrices (AOs in rows, one matrix per irrep present) and the integer vector of their irrep IDs. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.symm_adapted_basis}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.symm_adapted_basis}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{orig} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param orig Numeric vector of length 3 (or 0). Origin of the symmetry frame in Bohr, in the coordinate system of \code{mol}; it is subtracted from the atomic coordinates before they are rotated to the frame given by \code{coordinates}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param coordinates NULL or a numeric 3 x 3 matrix whose rows are the x, y and z axes of the symmetry frame, e.g. the axes from \code{\link{symm_detect_symm}}; NULL means the identity matrix. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symm_adapted_basis} for direct access to the Python object.
#' @noMd
#' @export
symm_symm_adapted_basis <- function(mol, gpname, orig = 0L,
                                    coordinates = NULL) {
  .pyscf_call("pyscf.symm", "symm_adapted_basis", .supplied_args(),
              int_args = c("orig"))
}

#' Symmetry identical atoms (\code{pyscf.symm.symm_identical_atoms})
#'
#' Symmetry identical atoms R interface to the Python object \code{pyscf.symm.symm_identical_atoms}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.symm_identical_atoms} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param atoms Atoms in PySCF's internal format, as in \code{mol$`_atom`}: a list of \code{list(symbol, c(x, y, z))}, in the symmetry frame. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.symm_identical_atoms} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Symmetry identical atoms
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symm_identical_atoms} for direct access to the Python object.
#' @noMd
#' @export
symm_symm_identical_atoms <- function(gpname, atoms) {
  .pyscf_call("pyscf.symm", "symm_identical_atoms", .supplied_args())
}

#' Returns the symmetry operations of D2h in the standard orientation as a named list (E,... (\code{pyscf.symm.symm_ops})
#'
#' Returns the symmetry operations of D2h in the standard orientation as a named list (\code{E}, \code{C2z}, \code{C2x}, \code{C2y}, \code{i}, \code{sz}, \code{sx}, \code{sy}); the entries are 3 x 3 matrices, except \code{i}, which is the number -1. The list is the same for every \code{gpname}; a non-NULL \code{axes} raises an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.symm_ops}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.symm_ops}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param gpname Character. Point group symbol, e.g. \code{"D2h"}, \code{"C2v"}, \code{"Dooh"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param axes Must be NULL (standard orientation); any other value raises an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symm_ops} for direct access to the Python object.
#' @noMd
#' @export
symm_symm_ops <- function(gpname, axes = NULL) {
  .pyscf_call("pyscf.symm", "symm_ops", .supplied_args())
}

#' Transforms a matrix in the AO basis to the symmetry-adapted basis, block by block (\code{pyscf.symm.symmetrize_matrix})
#'
#' Transforms a matrix in the AO basis to the symmetry-adapted basis, block by block: for each coefficient matrix C in \code{so} it computes Conj(t(C)) \%*\% mat \%*\% C. Returns a list of matrices, one per irrep. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.symmetrize_matrix}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.symmetrize_matrix}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mat Square matrix in the AO basis (e.g. a Fock or overlap matrix). [Reconstructed based on pyscf source code, tested to work.]
#' @param so List of symmetry-adapted coefficient matrices (AOs in rows, one matrix per irrep), e.g. the first element of the result of \code{\link{symm_symm_adapted_basis}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symmetrize_matrix} for direct access to the Python object.
#' @noMd
#' @export
symm_symmetrize_matrix <- function(mat, so) {
  .pyscf_call("pyscf.symm", "symmetrize_matrix", .supplied_args())
}

#' Symmetrize orbitals with respect to multidimensional irreps (\code{pyscf.symm.symmetrize_multidim})
#'
#' Symmetrize orbitals with respect to multidimensional irreps. R interface to the Python object \code{pyscf.symm.symmetrize_multidim}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.symmetrize_multidim} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo 2D float array. The orbital space to symmetrize
#' @param s 2D float array. Overlap matrix.  If not given, overlap is computed with the input mol. PySCF default: \code{NULL}.
#' @param check bool. Whether to check orthogonality of input orbitals and try to fix it. PySCF default: \code{TRUE}.
#' @param tol float. Orthogonality tolerance. PySCF default: \code{1e-10}.
#' @param keep_phase bool. Whether to keep original orbital phases, rather then make them coherent with the first partner. PySCF default: \code{TRUE}.
#' @return 2D orbital coefficients
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.symmetrize_multidim} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Symmetrize orbitals with respect to multidimensional irreps.
#'
#' Make coefficients of partner functions of multidimensional irreps to be the same.
#' The functions uses the convention of the libmsym interface, that introduces underscores to
#' the labels of multidimensional irreps partners.
#'
#' Args:
#'     mol : an instance of Mole
#'         Symmetry-adapted basis with multidimensional irreps should be generated by libmsym
#'     mo : 2D float array
#'         The orbital space to symmetrize
#'
#' Kwargs:
#'     s : 2D float array
#'         Overlap matrix.  If not given, overlap is computed with the input mol.
#'     check : bool
#'         Whether to check orthogonality of input orbitals and try to fix it
#'     tol : float
#'         Orthogonality tolerance
#'     keep_phase : bool
#'         Whether to keep original orbital phases, rather then make them coherent with the first partner
#'
#' Returns:
#'     2D orbital coefficients
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symmetrize_multidim} for direct access to the Python object.
#' @noMd
#' @export
symm_symmetrize_multidim <- function(mol, mo, s = NULL, check = TRUE,
                                     tol = 1e-10, keep_phase = TRUE) {
  .pyscf_call("pyscf.symm", "symmetrize_multidim", .supplied_args())
}

#' Symmetrize the given orbitals (\code{pyscf.symm.symmetrize_orb})
#'
#' Symmetrize the given orbitals. R interface to the Python object \code{pyscf.symm.symmetrize_orb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.symmetrize_orb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo 2D float array. The orbital space to symmetrize
#' @param orbsym integer list. Irrep id for each orbital.  If not given, the irreps are guessed by calling \code{label_orb_symm}. PySCF default: \code{NULL}.
#' @param s 2D float array. Overlap matrix.  If given, use this overlap than the the overlap of the input mol. PySCF default: \code{NULL}.
#' @param check Logical, used only when \code{orbsym} is \code{NULL} (the irreps are then found with \code{\link{symm_label_orb_symm}}): \code{TRUE} gives an error if an orbital is far from symmetry-pure; \code{FALSE} assigns each orbital to its dominant irrep without checking. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return 2D orbital coefficients
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.symmetrize_orb} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Symmetrize the given orbitals.
#'
#' This function is different to the symmetrize_space:  In this
#' function, each orbital is symmetrized by removing non-symmetric components.
#' symmetrize_space symmetrizes the entire space by mixing different
#' orbitals.
#'
#' Note this function might return non-orthogonal orbitals.
#' Call symmetrize_space to find the symmetrized orbitals that are
#' close to the given orbitals.
#'
#' Args:
#'     mo : 2D float array
#'         The orbital space to symmetrize
#'
#' Kwargs:
#'     orbsym : integer list
#'         Irrep id for each orbital.  If not given, the irreps are guessed
#'         by calling label_orb_symm.
#'     s : 2D float array
#'         Overlap matrix.  If given, use this overlap than the the overlap
#'         of the input mol.
#'
#' Returns:
#'     2D orbital coefficients
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "C  0  0  0; H  1  1  1; H -1 -1  1; H  1 -1 -1; H -1  1 -1", basis = "sto3g")
#' > mf <- scf_RHF(mol)$run()
#' > mol$build(0L, 0L, symmetry = "D2")
#' > mo <- symm_symmetrize_orb(mol, mf$mo_coeff)
#' > print(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo))
#' ['A', 'A', 'B1', 'B2', 'B3', 'A', 'B1', 'B2', 'B3']
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symmetrize_orb} for direct access to the Python object.
#' @noMd
#' @export
symm_symmetrize_orb <- function(mol, mo, orbsym = NULL, s = NULL,
                                check = FALSE) {
  .pyscf_call("pyscf.symm", "symmetrize_orb", .supplied_args())
}

#' Symmetrize the given orbital space (\code{pyscf.symm.symmetrize_space})
#'
#' Symmetrize the given orbital space. R interface to the Python object \code{pyscf.symm.symmetrize_space}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.symm.symmetrize_space} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo 2D float array. The orbital space to symmetrize
#' @param s 2D float array. Overlap matrix.  If not given, overlap is computed with the input mol. PySCF default: \code{NULL}.
#' @param check bool. Whether to check orthogonality of input orbitals and try to fix it. PySCF default: \code{TRUE}.
#' @param tol float. Orthogonality tolerance. PySCF default: \code{1e-09}.
#' @param clean bool. Whether to zero out symmetry forbidden orbital coefficients. PySCF default: \code{FALSE}.
#' @return 2D orbital coefficients
#' @section PySCF documentation:
#' Docstring of \code{pyscf.symm.symmetrize_space} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Symmetrize the given orbital space.
#'
#' This function is different to the symmetrize_orb:  In this function,
#' the given orbitals are mixed to reveal the symmetry; symmetrize_orb
#' projects out non-symmetric components for each orbital.
#'
#' Args:
#'     mol : an instance of Mole
#'
#'     mo : 2D float array
#'         The orbital space to symmetrize
#'
#' Kwargs:
#'     s : 2D float array
#'         Overlap matrix.  If not given, overlap is computed with the input mol.
#'     check : bool
#'         Whether to check orthogonality of input orbitals and try to fix it
#'     tol : float
#'         Orthogonality tolerance
#'     clean : bool
#'         Whether to zero out symmetry forbidden orbital coefficients
#'
#' Returns:
#'     2D orbital coefficients
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "C  0  0  0; H  1  1  1; H -1 -1  1; H  1 -1 -1; H -1  1 -1", basis = "sto3g")
#' > mf <- scf_RHF(mol)$run()
#' > mol$build(0L, 0L, symmetry = "D2")
#' > mo <- symm_symmetrize_space(mol, mf$mo_coeff)
#' > print(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo))
#' ['A', 'A', 'A', 'B1', 'B1', 'B2', 'B2', 'B3', 'B3']
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$symmetrize_space} for direct access to the Python object.
#' @noMd
#' @export
symm_symmetrize_space <- function(mol, mo, s = NULL, check = TRUE, tol = 1e-09,
                                  clean = FALSE) {
  .pyscf_call("pyscf.symm", "symmetrize_space", .supplied_args())
}

#' Creates a SymmSys object, an internal helper of symmetry detection that holds the... (\code{pyscf.symm.SymmSys})
#'
#' Creates a \code{SymmSys} object, an internal helper of symmetry detection that holds the atoms grouped by type and distance from the charge center. Its methods (e.g. \code{$has_rotation()}, \code{$has_mirror()}, \code{$has_icenter()}, \code{$search_possible_rotations()}) test candidate symmetry operations; it is used by \code{\link{symm_detect_symm}}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.SymmSys}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.SymmSys}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object from \code{atoms}, \code{basis} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("symm")$SymmSys(atoms, basis)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms Atoms as a list of (symbol, coordinates) pairs, e.g. \code{mol$`_atom`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param basis NULL or a named list of basis sets keyed by atom label (as \code{mol$basis}). With NULL, atoms are grouped into types by their labels as given, so \code{"H1"} and \code{"H"} are different types. With a basis list, a labelled atom (e.g. \code{"H1"}) whose basis equals that of its plain element is merged into the element's type, while one with a different basis is kept as its own type. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.symm.geom.SymmSys} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.symm.geom.SymmSys} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$cartesian_tensor}, \code{$has_icenter}, \code{$has_improper_rotation}, \code{$has_mirror}, \code{$has_rotation}, \code{$search_c_highest}, \code{$symmetric_for} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$cartesian_tensor(n)}}{Returns a list of the largest (n+1)(n+2)/2 eigenvalues and the eigenvector matrix of the charge-weighted rank-\code{n} Cartesian moment tensor of the atoms, used to find principal axes; \code{n} must be an integer (e.g. \code{1L}).}
#'   \item{\code{$has_icenter()}}{Returns \code{TRUE} if the atoms are invariant under inversion through the origin, else \code{FALSE}.}
#'   \item{\code{$has_improper_rotation(axis, n)}}{Returns \code{TRUE} if the atoms are invariant under the improper rotation S_2n (rotation by pi/n about \code{axis} followed by reflection in the plane perpendicular to it), else \code{FALSE}.}
#'   \item{\code{$has_mirror(perp_vec)}}{Returns \code{TRUE} if the atoms are invariant under reflection in the plane perpendicular to the vector \code{perp_vec}, else \code{FALSE}.}
#'   \item{\code{$has_rotation(axis, n)}}{Returns \code{TRUE} if the atoms are invariant under the rotation C_n by 2 pi/n about \code{axis}, else \code{FALSE}.}
#'   \item{\code{$search_c2x(zaxis, n)}}{C2 axis which is perpendicular to z-axis}
#'   \item{\code{$search_c_highest(zaxis = NULL)}}{Returns a list of the axis (a numeric vector of length 3) and order n of the highest-order proper rotation axis C_n of the atoms (\code{c(0, 0, 1)} and 1 if none is found); fails with a ValueError when no two atoms are equidistant from the centre.}
#'   \item{\code{$search_mirrorx(zaxis, n)}}{mirror which is parallel to z-axis}
#'   \item{\code{$search_possible_rotations(zaxis = NULL)}}{If zaxis is given, the rotation axis is parallel to zaxis}
#'   \item{\code{$symmetric_for(op)}}{Returns a Python generator yielding, for each group of symmetry-equivalent atom candidates, \code{TRUE} if the group is invariant under the 3 x 3 operation matrix \code{op} (atom coordinates are multiplied by \code{op} on the right); iterate it with \code{reticulate::iterate()}.}
#' }
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$SymmSys} for direct access to the Python object.
#' @noMd
#' @export
symm_SymmSys <- function(atoms, basis = NULL, ...) {
  obj <- .pyscf_call("pyscf.symm", "SymmSys", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Tells whether the real spherical harmonic with angular momentum l and component m... (\code{pyscf.symm.tot_parity_odd})
#'
#' Tells whether the real spherical harmonic with angular momentum \code{l} and component \code{m} changes sign under a D2h symmetry operation. Returns 1 (odd) or 0 (even). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.symm.tot_parity_odd}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.symm.tot_parity_odd}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param op Character. Name of a D2h operation: \code{"E"}, \code{"C2x"}, \code{"C2y"}, \code{"C2z"}, \code{"i"}, \code{"sx"}, \code{"sy"} or \code{"sz"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param m Integer from -l to l selecting the real spherical GTO component: \code{l + m} is its 0-based position in PySCF's ordering of the 2l + 1 components (for l = 1 the order is p_x, p_y, p_z, so m = -1 is p_x; for l = 2 m = -2 is d_xy and m = 0 is d_z2). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.symm}} for an overview of all \code{symm} wrappers; \code{pyscf_import("symm")$tot_parity_odd} for direct access to the Python object.
#' @noMd
#' @export
symm_tot_parity_odd <- function(op, l, m) {
  .pyscf_call("pyscf.symm", "tot_parity_odd", .supplied_args(),
              int_args = c("l"))
}
