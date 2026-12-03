# Returns the 0-based integer indices that sort the rows of a coordinate matrix, first... (`pyscf.symm.argsort_coords`)

Returns the 0-based integer indices that sort the rows of a coordinate
matrix, first by x, then by y, then by z. Before sorting, the
coordinates are put on a grid (spacing set by `tol` or `decimals`): they
are divided by the spacing, shifted by 0.5 and truncated toward zero, so
that nearly equal values compare as equal. Because of the truncation the
grid cell around 0 is twice as wide as the others. \[Reconstructed based
on pyscf source code, tested to work.\] R interface to the Python object
`pyscf.symm.argsort_coords`.

## Usage

``` r
symm_argsort_coords(coords, decimals = NULL, tol = 0.05)
```

## Arguments

- coords:

  Numeric matrix of coordinates, one row (x, y, z) per point (atom).
  \[Reconstructed based on pyscf source code, tested to work.\]

- decimals:

  Integer or NULL. Number of decimal places for the rounding grid (grid
  spacing 1/2^floor(3.3219281 \* decimals), about 10^-decimals); if
  NULL, the spacing is derived from `tol`. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- tol:

  PySCF default: `0.05`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.argsort_coords`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$argsort_coords` for direct access to the Python
object.
