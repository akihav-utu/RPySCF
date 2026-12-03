# Stratmann, Scuseria, Frisch (`pyscf.dft.stratmann`)

Stratmann, Scuseria, Frisch. CPL, 257, 213 (1996);
DOI:10.1016/0009-2614(96)00600-8 R interface to the Python object
`pyscf.dft.stratmann`.

## Usage

``` r
dft_stratmann(g)
```

## Arguments

- g:

  Numeric vector of the elliptical coordinate differences mu (between -1
  and 1) of the atomic partition; the function is applied to them.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.stratmann` (copyright the PySCF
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

Docstring of `pyscf.dft.stratmann` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Stratmann, Scuseria, Frisch. CPL, 257, 213 (1996); DOI:10.1016/0009-2614(96)00600-8

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers; `pyscf_import("dft")$stratmann`
for direct access to the Python object.
