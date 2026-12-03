# Performs a Cholesky factorization of A with full pivoting (`pyscf.scf.pivoted_cholesky`)

Performs a Cholesky factorization of A with full pivoting. A can be a
(singular) positive semidefinite matrix. R interface to the Python
object `pyscf.scf.pivoted_cholesky`.

## Usage

``` r
scf_pivoted_cholesky(A, tol = -1, lower = FALSE)
```

## Arguments

- A:

  the matrix to be factorized

- tol:

  the stopping tolerance (see LAPACK documentation for dpstrf). PySCF
  default: `-1.0`.

- lower:

  return lower triangular matrix L if true. return upper triangular
  matrix U if false. PySCF default: `FALSE`.

## Value

the factor L or U, the pivot vector (starting with 0), the rank

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.pivoted_cholesky` (copyright the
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

Docstring of `pyscf.scf.pivoted_cholesky` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Performs a Cholesky factorization of A with full pivoting.
    A can be a (singular) positive semidefinite matrix.

    t(P) * A * P = L * t(L)   if   lower is TRUE
    t(P) * A * P = t(U) * U   if   lower if FALSE

    Use regular Cholesky factorization for positive definite matrices instead.

    Args:
        A : the matrix to be factorized
        tol : the stopping tolerance (see LAPACK documentation for dpstrf)
        lower : return lower triangular matrix L if true
                return upper triangular matrix U if false

    Returns:
        the factor L or U, the pivot vector (starting with 0), the rank

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$pivoted_cholesky` for direct access
to the Python object.
