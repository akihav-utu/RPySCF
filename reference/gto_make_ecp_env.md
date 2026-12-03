# Generate the input arguments \_ecpbas for ECP integrals (`pyscf.gto.make_ecp_env`)

Generate the input arguments \_ecpbas for ECP integrals R interface to
the Python object `pyscf.gto.make_ecp_env`.

## Usage

``` r
gto_make_ecp_env(mol, atm_, ecp, pre_env = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atm\_:

  Integer matrix `_atm` of the molecule (`` mol$`_atm` ``). A modified
  copy is returned in which each atom with an ECP has its charge reduced
  by the ECP core electrons and its nuclear model set to 4 (ECP). The
  result is `list(atm, ecpbas, env)`. \[Reconstructed based on pyscf
  source code, tested to work.\]

- ecp:

  ECPs in PySCF internal format: a named list per element symbol (or
  atom label) of `list(number of core electrons, channels)`, as in
  `` mol$`_ecp` `` or from
  [`gto_format_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_format_ecp.md).
  Atoms of `mol` without an entry are unchanged; an empty list gives an
  empty `ecpbas` and returns `pre_env` unchanged. \[Reconstructed based
  on pyscf source code, tested to work.\]

- pre_env:

  Numeric vector of existing `_env` data (e.g. `` mol$`_env` ``; length
  \> 1). The ECP exponents and coefficients are appended to it, and the
  pointers in the returned `ecpbas` are 0-based positions after it.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: [`list()`](https://rdrr.io/r/base/list.html).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.make_ecp_env` (copyright the PySCF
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

Docstring of `pyscf.gto.make_ecp_env` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Generate the input arguments _ecpbas for ECP integrals

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$make_ecp_env` for direct access to
the Python object.
