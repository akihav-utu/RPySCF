# Returns the Abelian subgroup that PySCF uses for a point group (D2h or one of its... (`pyscf.symm.get_subgroup`)

Returns the Abelian subgroup that PySCF uses for a point group (D2h or
one of its subgroups; `"SO3"`, `"Dooh"` and `"Coov"` are kept), together
with the axes adapted to it. The result is a list of the subgroup symbol
and the 3 x 3 axes matrix (rows may be reordered). \[Reconstructed based
on pyscf source code, tested to work.\] R interface to the Python object
`pyscf.symm.get_subgroup`. The same Python object is also available as
`subgroup` (R: `symm_subgroup`).

## Usage

``` r
symm_get_subgroup(gpname, axes)

symm_subgroup(gpname, axes)
```

## Arguments

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- axes:

  Numeric 3 x 3 matrix whose rows are the x, y and z axes of the
  molecular frame (as returned by
  [`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md));
  returned unchanged or with reordered rows. \[Reconstructed based on
  pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.get_subgroup`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$get_subgroup` for direct access to the Python
object.
