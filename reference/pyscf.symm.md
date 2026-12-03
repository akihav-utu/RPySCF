# The PySCF module symm: Point-group symmetry

The Python module `pyscf.symm` itself is loaded with
`pyscf_import("symm")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.symm` has an R wrapper named
`symm_<Python name>` (41 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`symm_SymmSys`](https://akihav-utu.github.io/RPySCF/reference/symm_SymmSys.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`symm_SymmSys`](https://akihav-utu.github.io/RPySCF/reference/symm_SymmSys.md):

  Creates a SymmSys object, an internal helper of symmetry detection
  that holds the...

## Functions

- [`symm_alias_axes`](https://akihav-utu.github.io/RPySCF/reference/symm_alias_axes.md):

  Rename axes, make it as close as possible to the ref axes.

- [`symm_argsort_coords`](https://akihav-utu.github.io/RPySCF/reference/symm_argsort_coords.md):

  Returns the 0-based integer indices that sort the rows of a coordinate
  matrix, first...

- [`symm_as_subgroup`](https://akihav-utu.github.io/RPySCF/reference/symm_as_subgroup.md):

  Determines the Abelian subgroup of a point group that PySCF uses (as
  in...

- [`symm_casimir_tensors`](https://akihav-utu.github.io/RPySCF/reference/symm_casimir_tensors.md):

  Computes the charge-weighted Cartesian moment tensor of a set of
  points.

- [`symm_check_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_check_symm.md),
  [`symm_check_given_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_check_symm.md):

  Check whether the declared symmetry (gpname) exists in the system.

- [`symm_closest_axes`](https://akihav-utu.github.io/RPySCF/reference/symm_closest_axes.md):

  Finds which rows of axes are closest to the z, x and y axes of the
  reference frame ref...

- [`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md):

  Detect the point group symmetry for given molecule.

- [`symm_direct_prod`](https://akihav-utu.github.io/RPySCF/reference/symm_direct_prod.md):

  Computes the irreducible representation (irrep ID) of the direct
  product of every pair...

- [`symm_dump_symm_adapted_basis`](https://akihav-utu.github.io/RPySCF/reference/symm_dump_symm_adapted_basis.md):

  Placeholder that is not implemented in PySCF 2.15.0.

- [`symm_eigh`](https://akihav-utu.github.io/RPySCF/reference/symm_eigh.md):

  Solve eigenvalue problem based on the symmetry information for basis.

- [`symm_find_symmetric_mo`](https://akihav-utu.github.io/RPySCF/reference/symm_find_symmetric_mo.md):

  Find the list of MO of that thransform like particular irrep.

- [`symm_get_subgroup`](https://akihav-utu.github.io/RPySCF/reference/symm_get_subgroup.md),
  [`symm_subgroup`](https://akihav-utu.github.io/RPySCF/reference/symm_get_subgroup.md):

  Returns the Abelian subgroup that PySCF uses for a point group (D2h or
  one of its...

- [`symm_householder`](https://akihav-utu.github.io/RPySCF/reference/symm_householder.md):

  Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the
  normalized vector...

- [`symm_irrep_id2name`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_id2name.md):

  Convert the internal irrep ID to irrep symbol.

- [`symm_irrep_name`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_name.md):

  Obsolete.

- [`symm_irrep_name2id`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_name2id.md):

  Convert the irrep symbol to internal irrep ID.

- [`symm_is_identical_geometry`](https://akihav-utu.github.io/RPySCF/reference/symm_is_identical_geometry.md):

  A fast check to compare the geometry of two molecules using Casimir
  tensors.

- [`symm_label_orb_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_label_orb_symm.md):

  Label the symmetry of given orbitals.

- [`symm_linearmole_irrep_id2symb`](https://akihav-utu.github.io/RPySCF/reference/symm_linearmole_irrep_id2symb.md):

  Converts an integer irrep ID of the linear-molecule groups "Dooh" or
  "Coov" to its...

- [`symm_linearmole_irrep_symb2id`](https://akihav-utu.github.io/RPySCF/reference/symm_linearmole_irrep_symb2id.md):

  Converts an irrep symbol of the linear-molecule groups "Dooh" or
  "Coov" (e.g.

- [`symm_linearmole_symm_adapted_basis`](https://akihav-utu.github.io/RPySCF/reference/symm_linearmole_symm_adapted_basis.md):

  Builds symmetry-adapted linear combinations of the AOs of a linear
  molecule for the...

- [`symm_linearmole_symm_descent`](https://akihav-utu.github.io/RPySCF/reference/symm_linearmole_symm_descent.md):

  Map irreps to D2h or C2v.

- [`symm_parallel_vectors`](https://akihav-utu.github.io/RPySCF/reference/symm_parallel_vectors.md):

  Tests whether two 3-vectors are parallel or antiparallel.

- [`symm_rotation_mat`](https://akihav-utu.github.io/RPySCF/reference/symm_rotation_mat.md):

  rotate angle theta along vec new(x,y,z) = R \* old(x,y,z).

- [`symm_route`](https://akihav-utu.github.io/RPySCF/reference/symm_route.md):

  Pick orbitals to form a determinant which has the right symmetry.

- [`symm_shift_atom`](https://akihav-utu.github.io/RPySCF/reference/symm_shift_atom.md):

  Moves atoms to a new frame.

- [`symm_so3_irrep_id2symb`](https://akihav-utu.github.io/RPySCF/reference/symm_so3_irrep_id2symb.md):

  Converts an integer irrep ID of the "SO3" group (atoms) to its symbol,
  e.g.

- [`symm_so3_irrep_symb2id`](https://akihav-utu.github.io/RPySCF/reference/symm_so3_irrep_symb2id.md):

  Converts an irrep symbol of the "SO3" group (atoms), such as "d-2" or
  "p+0", to its...

- [`symm_sort_coords`](https://akihav-utu.github.io/RPySCF/reference/symm_sort_coords.md):

  Returns the coordinate matrix with its rows sorted by x, then y, then
  z, using the...

- [`symm_std_symb`](https://akihav-utu.github.io/RPySCF/reference/symm_std_symb.md):

  std_symb('d2h') returns D2h; std_symb('D2H') returns D2h.

- [`symm_symm_adapted_basis`](https://akihav-utu.github.io/RPySCF/reference/symm_symm_adapted_basis.md):

  Builds the symmetry-adapted basis (symmetry orbitals as linear
  combinations of AOs) of...

- [`symm_symm_identical_atoms`](https://akihav-utu.github.io/RPySCF/reference/symm_symm_identical_atoms.md):

  Symmetry identical atoms.

- [`symm_symm_ops`](https://akihav-utu.github.io/RPySCF/reference/symm_symm_ops.md):

  Returns the symmetry operations of D2h in the standard orientation as
  a named list (E,...

- [`symm_symmetrize_matrix`](https://akihav-utu.github.io/RPySCF/reference/symm_symmetrize_matrix.md):

  Transforms a matrix in the AO basis to the symmetry-adapted basis,
  block by block.

- [`symm_symmetrize_multidim`](https://akihav-utu.github.io/RPySCF/reference/symm_symmetrize_multidim.md):

  Symmetrize orbitals with respect to multidimensional irreps.

- [`symm_symmetrize_orb`](https://akihav-utu.github.io/RPySCF/reference/symm_symmetrize_orb.md):

  Symmetrize the given orbitals.

- [`symm_symmetrize_space`](https://akihav-utu.github.io/RPySCF/reference/symm_symmetrize_space.md):

  Symmetrize the given orbital space.

- [`symm_tot_parity_odd`](https://akihav-utu.github.io/RPySCF/reference/symm_tot_parity_odd.md):

  Tells whether the real spherical harmonic with angular momentum l and
  component m...

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("symm.Dmatrix")`: `Dmatrix`, `addons`, `basis`, `cg`,
`geom`, `param`, `sph`.

## Constants

Module-level constants, read as `pyscf_import("symm")$NAME`:
`MULTI_IRREPS`, `OPERATOR_TABLE`, `TOLERANCE`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
