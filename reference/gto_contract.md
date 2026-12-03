# Segmented contracted basis -\> general contracted basis (`pyscf.gto.contract`)

Segmented contracted basis -\> general contracted basis. R interface to
the Python object `pyscf.gto.contract`. The same Python object is also
available as `contracted_basis` (R: `gto_contracted_basis`).

## Usage

``` r
gto_contract(basis)

gto_contracted_basis(basis)
```

## Arguments

- basis:

  A basis set in PySCF's internal format (a list of shells, each
  `list(l, c(exponent, coefficients...), ...)` with integer `l`, e.g.
  `0L`), e.g. from
  [`gto_load`](https://akihav-utu.github.io/RPySCF/reference/gto_load.md)
  or
  [`gto_uncontract`](https://akihav-utu.github.io/RPySCF/reference/gto_uncontracted_basis.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.contract` (copyright the PySCF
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

Docstring of `pyscf.gto.contract` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Segmented contracted basis -> general contracted basis.

    Combine multiple basis segments to one segment for each angular moment
    section.

    Examples:

    > gto_contract(gto_uncontract(gto_load("sto3g", "He")))
    [[0, [6.36242139, 1.0, 0.0, 0.0], [1.158923, 0.0, 1.0, 0.0], [0.31364979, 0.0, 0.0, 1.0]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$contract` for direct access to the
Python object.
