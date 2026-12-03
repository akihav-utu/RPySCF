# int_0^inf x^n exp(-alpha x^2) dx (`pyscf.gto.gaussian_int`)

int_0^inf x^n exp(-alpha x^2) dx R interface to the Python object
`pyscf.gto.gaussian_int`.

## Usage

``` r
gto_gaussian_int(n, alpha)
```

## Arguments

- n:

  Power n of x in the integrand x^n exp(-alpha x^2). \[Taken from pyscf
  help prose\]

- alpha:

  Positive number. Gaussian exponent alpha. \[Taken from pyscf help
  prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.gaussian_int` (copyright the PySCF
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

Docstring of `pyscf.gto.gaussian_int` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    int_0^inf x^n exp(-alpha x^2) dx

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$gaussian_int` for direct access to
the Python object.
