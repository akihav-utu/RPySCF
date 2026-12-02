"""Descriptions and argument texts for pyscf.symm functions/classes without
docstrings (PySCF 2.15.0). Rd text (roxygen with @noMd). Written from the
PySCF 2.15.0 source of each object."""

_AXES = ("Numeric 3 x 3 matrix whose rows are the x, y and z axes of the "
         "molecular frame (as returned by \\code{\\link{symm_detect_symm}}).")
_ORIG_SAB = ("Numeric vector of length 3 (or 0). Origin of the symmetry frame in Bohr, in the "
             "coordinate system of \\code{mol}; it is subtracted from the atomic "
             "coordinates before they are rotated to the frame given by \\code{coordinates}.")
_COORDS = "Numeric matrix of coordinates, one row (x, y, z) per point (atom)."

DESCRIPTIONS = {
    "pyscf.symm.argsort_coords":
        "Returns the 0-based integer indices that sort the rows of a coordinate matrix, "
        "first by x, then by y, then by z. The coordinates are rounded on a grid "
        "(set by \\code{tol} or \\code{decimals}) before sorting, so that nearly equal "
        "values compare as equal.",
    "pyscf.symm.as_subgroup":
        "Determines the Abelian subgroup of a point group that PySCF uses (as in "
        "\\code{\\link{symm_get_subgroup}}), or the requested \\code{subgroup}, and the axes "
        "adapted to it. Returns a list of the subgroup symbol and the (possibly rotated or "
        "reordered) 3 x 3 axes matrix; an error is raised if \\code{subgroup} is not an Abelian "
        "subgroup of \\code{topgroup}.",
    "pyscf.symm.casimir_tensors":
        "Computes the charge-weighted Cartesian moment tensor of a set of points: for "
        "\\code{order} 1 the vector sum of q_i r_i, for order 2 the 3 x 3 matrix sum of "
        "q_i r_i r_i, and for order 3 the 3 x 3 x 3 array. Other orders raise an error.",
    "pyscf.symm.closest_axes":
        "Finds which rows of \\code{axes} are closest to the z, x and y axes of the reference "
        "frame \\code{ref} (z is chosen first, then x, then y). Returns three 0-based row indices "
        "(x_id, y_id, z_id).",
    "pyscf.symm.direct_prod":
        "Computes the irreducible representation (irrep ID) of the direct product of every "
        "pair of irreps in \\code{orbsym1} and \\code{orbsym2}. Returns an integer matrix of "
        "size length(orbsym1) x length(orbsym2); for the groups \\code{\"SO3\"}, "
        "\\code{\"Dooh\"} and \\code{\"Coov\"} products that are not a single irrep are marked "
        "with -1.",
    "pyscf.symm.dump_symm_adapted_basis":
        "Placeholder that is not implemented in PySCF 2.15.0: calling it always raises a "
        "\\code{PointGroupSymmetryError} (\"TODO\").",
    "pyscf.symm.get_subgroup":
        "Returns the Abelian subgroup that PySCF uses for a point group (D2h or one of its "
        "subgroups; \\code{\"SO3\"}, \\code{\"Dooh\"} and \\code{\"Coov\"} are kept), together "
        "with the axes adapted to it. The result is a list of the subgroup symbol and the "
        "3 x 3 axes matrix (rows may be reordered).",
    "pyscf.symm.householder":
        "Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the normalized vector "
        "v, i.e. the mirror operation for the plane perpendicular to \\code{vec}.",
    "pyscf.symm.irrep_name":
        "Obsolete: calling it always raises a \\code{PointGroupSymmetryError}. Use "
        "\\code{\\link{symm_irrep_id2name}} instead.",
    "pyscf.symm.linearmole_irrep_id2symb":
        "Converts an integer irrep ID of the linear-molecule groups \\code{\"Dooh\"} or "
        "\\code{\"Coov\"} to its symbol (e.g. \\code{\"A1g\"}, \\code{\"E1ux\"}). Returns a "
        "character string; an unknown group or ID raises an error.",
    "pyscf.symm.linearmole_irrep_symb2id":
        "Converts an irrep symbol of the linear-molecule groups \\code{\"Dooh\"} or "
        "\\code{\"Coov\"} (e.g. \\code{\"E1x\"}) to its integer irrep ID. An unknown group or "
        "symbol raises an error.",
    "pyscf.symm.linearmole_symm_adapted_basis":
        "Builds symmetry-adapted linear combinations of the AOs of a linear molecule for the "
        "groups \\code{\"Dooh\"} or \\code{\"Coov\"} (spherical GTOs only). Returns a list of "
        "two elements: a list of coefficient matrices (AOs in rows, one matrix per irrep) and "
        "the integer vector of the corresponding irrep IDs.",
    "pyscf.symm.parallel_vectors":
        "Tests whether two 3-vectors are parallel or antiparallel. Returns TRUE also when "
        "either vector is zero within \\code{tol}.",
    "pyscf.symm.shift_atom":
        "Moves atoms to a new frame: subtracts \\code{orig} from each atomic position and "
        "projects the result on the rows of \\code{axis}. Returns the atoms as a list of "
        "(symbol, coordinates) pairs in the same length unit as the input.",
    "pyscf.symm.so3_irrep_id2symb":
        "Converts an integer irrep ID of the \\code{\"SO3\"} group (atoms) to its symbol, "
        "e.g. 211 gives \\code{\"d-2\"}. An unknown ID raises an error.",
    "pyscf.symm.so3_irrep_symb2id":
        "Converts an irrep symbol of the \\code{\"SO3\"} group (atoms), such as "
        "\\code{\"d-2\"} or \\code{\"p+0\"}, to its integer irrep ID. The symbol is not "
        "case sensitive; an unknown symbol raises an error.",
    "pyscf.symm.sort_coords":
        "Returns the coordinate matrix with its rows sorted by x, then y, then z, using the "
        "ordering of \\code{\\link{symm_argsort_coords}} with tolerance \\code{tol}.",
    "pyscf.symm.symm_adapted_basis":
        "Builds the symmetry-adapted basis (symmetry orbitals as linear combinations of AOs) "
        "of a molecule for a point group (D2h and its subgroups; \\code{\"SO3\"}, "
        "\\code{\"Dooh\"} and \\code{\"Coov\"} are delegated to the specialised functions). "
        "Returns a list of two elements: a list of coefficient matrices (AOs in rows, one "
        "matrix per irrep present) and the integer vector of their irrep IDs.",
    "pyscf.symm.symm_ops":
        "Returns the symmetry operations of D2h in the standard orientation as a named list "
        "(\\code{E}, \\code{C2z}, \\code{C2x}, \\code{C2y}, \\code{i}, \\code{sz}, \\code{sx}, "
        "\\code{sy}); the entries are 3 x 3 matrices, except \\code{i}, which is the number -1. "
        "The list is the same for every \\code{gpname}; a non-NULL \\code{axes} raises an error.",
    "pyscf.symm.symmetrize_matrix":
        "Transforms a matrix in the AO basis to the symmetry-adapted basis, block by block: for "
        "each coefficient matrix C in \\code{so} it computes Conj(t(C)) \\%*\\% mat \\%*\\% C. "
        "Returns a list of matrices, one per irrep.",
    "pyscf.symm.SymmSys":
        "Creates a \\code{SymmSys} object, an internal helper of symmetry detection that holds "
        "the atoms grouped by type and distance from the charge center. Its methods "
        "(e.g. \\code{$has_rotation()}, \\code{$has_mirror()}, \\code{$has_icenter()}, "
        "\\code{$search_possible_rotations()}) test candidate symmetry operations; it is used "
        "by \\code{\\link{symm_detect_symm}}.",
    "pyscf.symm.tot_parity_odd":
        "Tells whether the real spherical harmonic with angular momentum \\code{l} and "
        "component \\code{m} changes sign under a D2h symmetry operation. Returns 1 (odd) or "
        "0 (even).",
}

BY_FUNCTION = {
    "pyscf.symm.argsort_coords": {
        "coords": _COORDS,
        "decimals": "Integer or NULL. Number of decimal places for the rounding grid "
                    "(grid spacing 1/2^floor(3.3219281 * decimals), about 10^-decimals); if NULL, "
                    "the spacing is derived from \\code{tol}.",
    },
    "pyscf.symm.as_subgroup": {
        "topgroup": "Character. Symbol of the full point group, e.g. \\code{\"D6h\"} or "
                    "\\code{\"Td\"}, as found by \\code{\\link{symm_detect_symm}}.",
        "axes": _AXES,
        "subgroup": "Character or NULL. Symbol of the wanted Abelian subgroup, e.g. \\code{\"C2v\"} or \\code{\"Cs\"}; if NULL (or not a string), the subgroup chosen by \\code{\\link{symm_get_subgroup}} is used.",
    },
    "pyscf.symm.casimir_tensors": {
        "r": _COORDS,
        "q": "Numeric vector of weights (charges), one per row of \\code{r}.",
        "order": "Integer 1, 2 or 3. Rank of the returned tensor; any other value raises an error.",
    },
    "pyscf.symm.closest_axes": {
        "axes": "Numeric 3 x 3 matrix whose rows are the axes to be matched to \\code{ref}.",
        "ref": "Numeric 3 x 3 matrix whose rows are the reference x, y and z axes.",
    },
    "pyscf.symm.direct_prod": {
        "orbsym1": "Integer vector of irrep IDs (as from \\code{\\link{symm_irrep_name2id}}).",
        "orbsym2": "Integer vector of irrep IDs (as from \\code{\\link{symm_irrep_name2id}}).",
        "groupname": "Character. Point group of the irrep IDs: \\code{\"SO3\"}, \\code{\"Dooh\"}, \\code{\"Coov\"}, or any other value for D2h and its subgroups (the product is then the bitwise XOR of the IDs).",
    },
    "pyscf.symm.irrep_name": {
        "pgname": "Character. Point group symbol; not used, since the function always raises "
                  "an error.",
        "irrep_id": "Not used: the function always raises an error.",
    },
    "pyscf.symm.linearmole_symm_adapted_basis": {
        "orig": _ORIG_SAB,
        "coordinates": "NULL or a numeric 3 x 3 matrix whose rows are the axes of the symmetry frame (the molecular axis is z), e.g. the axes from \\code{\\link{symm_detect_symm}}; NULL means the identity matrix.",
    },
    "pyscf.symm.parallel_vectors": {
        "v1": "Numeric vector of length 3.",
        "v2": "Numeric vector of length 3.",
        "tol": "Numeric. Tolerance below which all components of a vector count as zero.",
    },
    "pyscf.symm.shift_atom": {
        "atoms": "Atoms as a list of (symbol, coordinates) pairs, e.g. \\code{mol$`_atom`}.",
        "orig": "Numeric vector of length 3. New origin, subtracted from every atomic position "
                "(same length unit as \\code{atoms}).",
        "axis": "Numeric 3 x 3 matrix whose rows are the new x, y and z axes; the shifted positions are projected on these rows.",
    },
    "pyscf.symm.sort_coords": {
        "coords": _COORDS,
        "decimals": "Accepted but not used in PySCF 2.15.0: the sorting always uses \\code{tol}.",
    },
    "pyscf.symm.symm_adapted_basis": {
        "orig": _ORIG_SAB,
        "coordinates": "NULL or a numeric 3 x 3 matrix whose rows are the x, y and z axes of the symmetry frame, e.g. the axes from \\code{\\link{symm_detect_symm}}; NULL means the identity matrix.",
    },
    "pyscf.symm.symmetrize_matrix": {
        "mat": "Square matrix in the AO basis (e.g. a Fock or overlap matrix).",
        "so": "List of symmetry-adapted coefficient matrices (AOs in rows, one matrix per irrep), e.g. the first element of the result of \\code{\\link{symm_symm_adapted_basis}}.",
    },
    "pyscf.symm.SymmSys": {
        "atoms": "Atoms as a list of (symbol, coordinates) pairs, e.g. \\code{mol$`_atom`}.",
        "basis": "NULL or a named list of basis sets keyed by atom symbol (as "
                 "\\code{mol$basis}); atoms with the same element but different basis sets "
                 "are then treated as different atom types.",
    },
    "pyscf.symm.tot_parity_odd": {
        "op": "Character. Name of a D2h operation: \\code{\"E\"}, \\code{\"C2x\"}, "
              "\\code{\"C2y\"}, \\code{\"C2z\"}, \\code{\"i\"}, \\code{\"sx\"}, "
              "\\code{\"sy\"} or \\code{\"sz\"}.",
        "m": "Integer magnetic quantum number of the real spherical harmonic, from -l to l.",
    },
    "pyscf.symm.dump_symm_adapted_basis": {
        "so": "Not used: the function always raises an error.",
    },
    "pyscf.symm.get_subgroup": {
        "axes": "Numeric 3 x 3 matrix whose rows are the x, y and z axes of the molecular frame (as returned by \\code{\\link{symm_detect_symm}}); returned unchanged or with reordered rows.",
    },
    "pyscf.symm.householder": {
        "vec": "Numeric vector of length 3, the normal of the mirror plane; it is normalized internally.",
    },
    "pyscf.symm.linearmole_irrep_id2symb": {
        "irrep_id": "Integer irrep ID of the group \\code{gpname} (\\code{\"Dooh\"} or \\code{\"Coov\"}).",
    },
    "pyscf.symm.linearmole_irrep_symb2id": {
        "symb": "Character. Irrep symbol of the group \\code{gpname}, e.g. \\code{\"A1g\"} or \\code{\"E1ux\"} for \\code{\"Dooh\"} and \\code{\"E1x\"} for \\code{\"Coov\"}.",
    },
    "pyscf.symm.so3_irrep_id2symb": {
        "irrep_id": "Integer irrep ID of the \\code{\"SO3\"} group, e.g. 211.",
    },
    "pyscf.symm.so3_irrep_symb2id": {
        "symb": "Character. Irrep symbol of the \\code{\"SO3\"} group: an angular momentum letter followed by the signed m value, e.g. \\code{\"d-2\"} or \\code{\"p+0\"}.",
    },
    "pyscf.symm.symm_ops": {
        "axes": "Must be NULL (standard orientation); any other value raises an error.",
    },
}
