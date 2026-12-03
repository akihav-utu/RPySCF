# Find ECP names for a given list of atoms from BSE database (`pyscf.gto.bse_predefined_ecp`)

Find ECP names for a given list of atoms from BSE database R interface
to the Python object `pyscf.gto.bse_predefined_ecp`.

## Usage

``` r
gto_bse_predefined_ecp(basis_name, elements)
```

## Arguments

- basis_name:

  Character. Name of a basis set from the Basis Set Exchange (BSE) that
  defines ECPs for some elements, e.g. `"def2-svp"`. Anything other than
  a string gives `list(NULL, NULL)`. \[Reconstructed based on pyscf
  source code, tested to work.\]

- elements:

  Element symbols or nuclear charges (one value or a vector), e.g.
  `c("I", "H")`. \[Reconstructed based on pyscf source code, tested to
  work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.bse_predefined_ecp` (copyright the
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

Docstring of `pyscf.gto.bse_predefined_ecp` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Find ECP names for a given list of atoms from BSE database

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$bse_predefined_ecp` for direct
access to the Python object.
