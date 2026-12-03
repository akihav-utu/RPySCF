# Rename axes, make it as close as possible to the ref axes (`pyscf.symm.alias_axes`)

Rename axes, make it as close as possible to the ref axes R interface to
the Python object `pyscf.symm.alias_axes`.

## Usage

``` r
symm_alias_axes(axes, ref)
```

## Arguments

- axes:

  3 x 3 numeric matrix; its rows are the x, y and z axes to rename.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ref:

  3 x 3 numeric matrix; reference axes (rows), e.g. `diag(3)`.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.alias_axes` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.symm.alias_axes` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Rename axes, make it as close as possible to the ref axes

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$alias_axes` for direct access to the Python
object.
