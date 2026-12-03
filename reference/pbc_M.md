# This is a shortcut to build up Cell object (`pyscf.pbc.M`)

This is a shortcut to build up Cell object. R interface to the Python
object `pyscf.pbc.M`.

## Usage

``` r
pbc_M(...)
```

## Arguments

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.pbc.M` (copyright the PySCF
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

Docstring of `pyscf.pbc.M` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    This is a shortcut to build up Cell object.

    Examples:

    > library(RPySCF)
    > cell <- pbc_M(a = diag(3) * 4, atom = "He 1 1 1", basis = "6-31g")

## See also

[`pyscf.pbc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.pbc.md)
for an overview of all `pbc` wrappers; `pyscf_import("pbc")$M` for
direct access to the Python object.
