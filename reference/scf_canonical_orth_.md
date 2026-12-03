# Löwdin's canonical orthogonalization (`pyscf.scf.canonical_orth_`)

Löwdin's canonical orthogonalization R interface to the Python object
`pyscf.scf.canonical_orth_`.

## Usage

``` r
scf_canonical_orth_(S, thr = 1e-07)
```

## Arguments

- S:

  Overlap matrix of the basis functions (numeric symmetric matrix, e.g.
  `mol$intor("int1e_ovlp")` or `mf$get_ovlp()`). It is first scaled to
  unit diagonal; the returned matrix X (one row per basis function, one
  column per retained eigenvector) satisfies t(X) S X = identity.
  \[Reconstructed based on pyscf source code, tested to work.\]

- thr:

  Eigenvalue threshold: eigenvectors of the overlap matrix scaled to
  unit diagonal with eigenvalues below `thr` are discarded, which
  removes (near) linear dependencies; the result has one column per
  eigenvalue `>= thr`. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `1e-07`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.canonical_orth_` (copyright the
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

Docstring of `pyscf.scf.canonical_orth_` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Löwdin's canonical orthogonalization

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$canonical_orth_` for direct access
to the Python object.
