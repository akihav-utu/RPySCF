# Finds which rows of axes are closest to the z, x and y axes of the reference frame ref... (`pyscf.symm.closest_axes`)

Finds which rows of `axes` are closest to the z, x and y axes of the
reference frame `ref` (z is chosen first, then x, then y). Returns three
0-based row indices (x_id, y_id, z_id). \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.symm.closest_axes`.

## Usage

``` r
symm_closest_axes(axes, ref)
```

## Arguments

- axes:

  Numeric 3 x 3 matrix whose rows are the axes to be matched to `ref`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ref:

  Numeric 3 x 3 matrix whose rows are the reference x, y and z axes.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.closest_axes`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$closest_axes` for direct access to the Python
object.
