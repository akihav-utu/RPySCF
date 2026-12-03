# The number of spinor associated with given angular momentum and kappa (`pyscf.gto.len_spinor`)

The number of spinor associated with given angular momentum and kappa.
If kappa is 0, return 4l+2 R interface to the Python object
`pyscf.gto.len_spinor`.

## Usage

``` r
gto_len_spinor(l, kappa)
```

## Arguments

- l:

  Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).
  \[Reconstructed based on pyscf source code, tested to work.\]

- kappa:

  Integer. Relativistic quantum number kappa of the spinor shell: 0 for
  both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2
  only, a positive value for j = l - 1/2 only. \[Reconstructed based on
  pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.len_spinor` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `l`, `kappa` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.len_spinor` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    The number of spinor associated with given angular momentum and kappa.  If kappa is 0,
    return 4l+2

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$len_spinor` for direct access to
the Python object.
