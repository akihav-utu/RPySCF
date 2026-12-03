# Uncontract internal format \_basis (`pyscf.gto.uncontracted_basis`)

Uncontract internal format \_basis R interface to the Python object
`pyscf.gto.uncontracted_basis`. The same Python object is also available
as `uncontract` (R: `gto_uncontract`).

## Usage

``` r
gto_uncontracted_basis(basis_)

gto_uncontract(basis_)
```

## Arguments

- basis\_:

  A basis set in PySCF's internal format (a list of shells), e.g.
  `` mol$`_basis`[["He"]] `` or from
  [`gto_load`](https://akihav-utu.github.io/RPySCF/reference/gto_load.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.uncontracted_basis` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.uncontracted_basis` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Uncontract internal format _basis

    Examples:

    > gto_uncontract(gto_load("sto3g", "He"))
    [[0, [6.36242139, 1]], [0, [1.158923, 1]], [0, [0.31364979, 1]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$uncontracted_basis` for direct
access to the Python object.
