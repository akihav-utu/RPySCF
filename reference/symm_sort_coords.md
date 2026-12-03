# Returns the coordinate matrix with its rows sorted by x, then y, then z, using the... (`pyscf.symm.sort_coords`)

Returns the coordinate matrix with its rows sorted by x, then y, then z,
using the ordering of
[`symm_argsort_coords`](https://akihav-utu.github.io/RPySCF/reference/symm_argsort_coords.md)
with tolerance `tol`. \[Reconstructed based on pyscf source code, tested
to work.\] R interface to the Python object `pyscf.symm.sort_coords`.

## Usage

``` r
symm_sort_coords(coords, decimals = NULL, tol = 0.05)
```

## Arguments

- coords:

  Numeric matrix of coordinates, one row (x, y, z) per point (atom).
  \[Reconstructed based on pyscf source code, tested to work.\]

- decimals:

  Accepted but not used in PySCF 2.15.0: the sorting always uses `tol`.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- tol:

  PySCF default: `0.05`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.sort_coords`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$sort_coords` for direct access to the Python
object.
