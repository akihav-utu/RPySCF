# Determines the Abelian subgroup of a point group that PySCF uses (as in... (`pyscf.symm.as_subgroup`)

Determines the Abelian subgroup of a point group that PySCF uses (as in
[`symm_get_subgroup`](https://akihav-utu.github.io/RPySCF/reference/symm_get_subgroup.md)),
or the requested `subgroup`, and the axes adapted to it. Returns a list
of the subgroup symbol and the (possibly rotated or reordered) 3 x 3
axes matrix. An error is raised if `subgroup` is not among the subgroups
that PySCF lists for that Abelian group (e.g. `"C3v"` for `"D6h"`).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.as_subgroup`.

## Usage

``` r
symm_as_subgroup(topgroup, axes, subgroup = NULL)
```

## Arguments

- topgroup:

  Character. Symbol of the full point group, e.g. `"D6h"` or `"Td"`, as
  found by
  [`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- axes:

  Numeric 3 x 3 matrix whose rows are the x, y and z axes of the
  molecular frame (as returned by
  [`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md)).
  \[Reconstructed based on pyscf source code, tested to work.\]

- subgroup:

  Character or NULL. Symbol of the wanted Abelian subgroup, e.g. `"C2v"`
  or `"Cs"`; if NULL (or not a string), the subgroup chosen by
  [`symm_get_subgroup`](https://akihav-utu.github.io/RPySCF/reference/symm_get_subgroup.md)
  is used. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.as_subgroup`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$as_subgroup` for direct access to the Python
object.
