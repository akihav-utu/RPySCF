# A helper function to extract exponents and contraction coefficients of the most... (`pyscf.gto.extract_pgto_params`)

A helper function to extract exponents and contraction coefficients of
the most diffuse or compact primitive GTOs for each shell. These
exponents and coefficients are typically used in estimating rcut and
Ecut for PBC methods. R interface to the Python object
`pyscf.gto.extract_pgto_params`.

## Usage

``` r
gto_extract_pgto_params(mol, op = "diffuse")
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- op:

  Character, `"diffuse"` or `"compact"`. For each shell, the exponent
  and coefficient of the primitive GTO that extends furthest in space
  (`"diffuse"`, used to estimate real-space cutoffs) or that needs the
  highest plane-wave energy cutoff (`"compact"`) is returned. Only the
  first 7 characters are compared (so `"diffused"` is accepted); other
  values give an error. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `"diffuse"`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.extract_pgto_params` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.extract_pgto_params` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    A helper function to extract exponents and contraction coefficients of
    the most diffuse or compact primitive GTOs for each shell. These exponents
    and coefficients are typically used in estimating rcut and Ecut for PBC
    methods.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$extract_pgto_params` for direct
access to the Python object.
