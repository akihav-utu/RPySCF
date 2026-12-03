# Mura-Knowles \[JCP 104, 9848 (1996); DOI:10.1063/1.471749\] log3 quadrature radial grids (`pyscf.dft.mura_knowles`)

Mura-Knowles \[JCP 104, 9848 (1996); DOI:10.1063/1.471749\] log3
quadrature radial grids R interface to the Python object
`pyscf.dft.mura_knowles`.

## Usage

``` r
dft_mura_knowles(n, charge = NULL, ...)
```

## Arguments

- n:

  Integer. Number of radial grid points. \[Reconstructed based on pyscf
  source code, tested to work.\]

- charge:

  Nuclear charge of the atom. For Li, Be, Na, Mg, K and Ca (charges 3,
  4, 11, 12, 19, 20) the radial scale factor is 7 instead of 5.2, which
  gives a more extended grid; any other value (or `NULL`) uses 5.2.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.mura_knowles` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `n`, `charge` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.mura_knowles` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Mura-Knowles [JCP 104, 9848 (1996); DOI:10.1063/1.471749] log3 quadrature radial grids

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers;
`pyscf_import("dft")$mura_knowles` for direct access to the Python
object.
