# new basis is \|mu\> c^{lowdin}\_{mu i} (`pyscf.lo.lowdin`)

new basis is \|mu\> c^{lowdin}\_{mu i} R interface to the Python object
`pyscf.lo.lowdin`.

## Usage

``` r
lo_lowdin(s)
```

## Arguments

- s:

  Overlap matrix (symmetric, positive definite), e.g.
  `mol$intor("int1e_ovlp")`. The result is S^(-1/2). \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.lowdin` (copyright the PySCF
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

Docstring of `pyscf.lo.lowdin` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    new basis is |mu> c^{lowdin}_{mu i}

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$lowdin` for
direct access to the Python object.
