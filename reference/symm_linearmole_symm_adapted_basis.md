# Builds symmetry-adapted linear combinations of the AOs of a linear molecule for the... (`pyscf.symm.linearmole_symm_adapted_basis`)

Builds symmetry-adapted linear combinations of the AOs of a linear
molecule for the groups `"Dooh"` or `"Coov"` (spherical GTOs only).
Returns a list of two elements: a list of coefficient matrices (AOs in
rows, one matrix per irrep) and the integer vector of the corresponding
irrep IDs. \[Reconstructed based on pyscf source code, tested to work.\]
R interface to the Python object
`pyscf.symm.linearmole_symm_adapted_basis`.

## Usage

``` r
symm_linearmole_symm_adapted_basis(mol, gpname, orig = 0L, coordinates = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- orig:

  Numeric vector of length 3 (or 0). Origin of the symmetry frame in
  Bohr, in the coordinate system of `mol`; it is subtracted from the
  atomic coordinates before they are rotated to the frame given by
  `coordinates`. For the linear groups the shifted coordinates are only
  used to pair the atoms related by the mirror plane perpendicular to
  the axis, which is done by sorting, so for an ordinary linear molecule
  the result is the same for any `orig`. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `0L`.

- coordinates:

  NULL or a numeric 3 x 3 matrix whose rows are the axes of the symmetry
  frame (the molecular axis is z), e.g. the axes from
  [`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md);
  NULL means the identity matrix. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.linearmole_symm_adapted_basis`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `orig` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$linearmole_symm_adapted_basis` for direct access
to the Python object.
