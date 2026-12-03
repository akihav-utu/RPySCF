# Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the normalized vector... (`pyscf.symm.householder`)

Returns the 3 x 3 Householder reflection matrix I - 2 v v' for the
normalized vector v, i.e. the mirror operation for the plane
perpendicular to `vec`. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object
`pyscf.symm.householder`.

## Usage

``` r
symm_householder(vec)
```

## Arguments

- vec:

  Numeric vector of length 3, the normal of the mirror plane; it is
  normalized internally. \[Reconstructed based on pyscf source code,
  tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.householder`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$householder` for direct access to the Python
object.
