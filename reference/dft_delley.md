# B (`pyscf.dft.delley`)

B. Delley radial grids. Ref. JCP 104, 9848 (1996); DOI:10.1063/1.471749.
log2 algorithm R interface to the Python object `pyscf.dft.delley`.

## Usage

``` r
dft_delley(n, ...)
```

## Arguments

- n:

  Integer. Number of radial grid points; the points lie between 0 and
  the outermost radius of 12 Bohr, which is the last point.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.delley` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `n` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.delley` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    B. Delley radial grids. Ref. JCP 104, 9848 (1996); DOI:10.1063/1.471749. log2 algorithm

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers; `pyscf_import("dft")$delley` for
direct access to the Python object.
