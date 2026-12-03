# Parse ECP text which is in NWChem format (`pyscf.gto.parse_ecp`)

Parse ECP text which is in NWChem format. Return an internal basis
format which can be assigned to attribute `Mole$ecp` Empty lines, or the
lines started with \#, or the lines of "BASIS SET" and "END" will be
ignored are ignored. R interface to the Python object
`pyscf.gto.parse_ecp`.

## Usage

``` r
gto_parse_ecp(string, symb = NULL)
```

## Arguments

- string:

  Character. ECP text in NWChem format (lines `symbol nelec n`,
  `symbol ul`, `symbol S`, ... followed by lines of r-power, exponent
  and coefficient); lines starting with `END` or `ECP` and text after
  `#` are ignored. The result is the ECP in PySCF format,
  `list(number of core electrons, channels)`, usable in the `ecp`
  argument of
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- symb:

  Character. Element symbol whose ECP block is taken from a text that
  contains several elements; an error is raised if it is not found.
  `NULL` parses the whole text as one ECP. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.parse_ecp` (copyright the PySCF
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

Docstring of `pyscf.gto.parse_ecp` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Parse ECP text which is in NWChem format. Return an internal
    basis format which can be assigned to attribute Mole$ecp
    Empty lines, or the lines started with #, or the lines of "BASIS SET" and
    "END" will be ignored are ignored.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$parse_ecp` for direct access to the
Python object.
