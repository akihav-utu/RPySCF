# Partial Cholesky orthogonalization for curing overcompleteness (`pyscf.scf.partial_cholesky_orth_`)

Partial Cholesky orthogonalization for curing overcompleteness. R
interface to the Python object `pyscf.scf.partial_cholesky_orth_`.

## Usage

``` r
scf_partial_cholesky_orth_(S, canthr = 1e-07, cholthr = 1e-09)
```

## Arguments

- S:

  Overlap matrix of the basis functions (numeric symmetric matrix, e.g.
  `mol$intor("int1e_ovlp")`). The basis functions selected by a pivoted
  Cholesky decomposition of the overlap scaled to unit diagonal are
  orthogonalized canonically; the rows of the result X for the dropped
  functions are zero, and t(X) S X = identity. \[Reconstructed based on
  pyscf source code, tested to work.\]

- canthr:

  Eigenvalue threshold of the canonical orthogonalization (as `thr` of
  [`scf_canonical_orth_`](https://akihav-utu.github.io/RPySCF/reference/scf_canonical_orth_.md))
  applied to the sub-basis selected by the pivoted Cholesky step.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `1e-07`.

- cholthr:

  Tolerance of the pivoted Cholesky decomposition of the overlap matrix
  scaled to unit diagonal: basis functions are selected until the
  largest remaining diagonal element falls below `cholthr`. A larger
  value drops more basis functions (their rows of the result are zero).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `1e-09`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.partial_cholesky_orth_` (copyright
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

Docstring of `pyscf.scf.partial_cholesky_orth_` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Partial Cholesky orthogonalization for curing overcompleteness.

    References:

    Susi Lehtola, Curing basis set overcompleteness with pivoted
    Cholesky decompositions, J. Chem. Phys. 151, 241102 (2019),
    doi:10.1063/1.5139948.

    Susi Lehtola, Accurate reproduction of strongly repulsive
    interatomic potentials, Phys. Rev. A 101, 032504 (2020),
    doi:10.1103/PhysRevA.101.032504.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$partial_cholesky_orth_` for direct
access to the Python object.
