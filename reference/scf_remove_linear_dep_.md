# Remove linear dependencies of the basis in an SCF object (`pyscf.scf.remove_linear_dep_`)

Deprecated: makes an SCF object handle a (nearly) linearly dependent
basis, and returns the same object, modified in place. If the condition
number of the overlap matrix is below `1/lindep` (and
`force_pivoted_cholesky` is `FALSE`) nothing is changed. Otherwise the
generalized eigenvalue solver of the object is replaced: canonical
orthogonalization that drops overlap eigenvalues below `threshold`, or,
for a condition number beyond machine precision or with
`force_pivoted_cholesky = TRUE`, partial (pivoted) Cholesky
orthogonalization. PySCF now removes linear dependencies in the SCF
procedure by default (settings
`pyscf.scf.hf.remove_overlap_zero_eigenvalue` and
`pyscf.scf.hf.overlap_zero_eigenvalue_threshold`), and this function
issues a Python `DeprecationWarning`. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.scf.remove_linear_dep_`. The same Python object is also available
as `remove_linear_dep` (R: `scf_remove_linear_dep`).

## Usage

``` r
scf_remove_linear_dep_(
  mf,
  threshold = 1e-08,
  lindep = 1e-10,
  cholesky_threshold = 1e-10,
  force_pivoted_cholesky = FALSE
)

scf_remove_linear_dep(
  mf,
  threshold = 1e-08,
  lindep = 1e-10,
  cholesky_threshold = 1e-10,
  force_pivoted_cholesky = FALSE
)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and
  [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md)
  need a Hartree-Fock object (an error for a Kohn-Sham one; convert it
  with `mf$to_hf()`). \[Reconstructed based on pyscf source code, tested
  to work.\]

- threshold:

  float. The threshold under which the eigenvalues of the overlap matrix
  are discarded to avoid numerical instability. PySCF default: `1e-08`.

- lindep:

  float. The threshold that triggers the special treatment of the linear
  dependence issue. PySCF default: `1e-10`.

- cholesky_threshold:

  Tolerance of the pivoted Cholesky decomposition (as `cholthr` of
  [`scf_partial_cholesky_orth_`](https://akihav-utu.github.io/RPySCF/reference/scf_partial_cholesky_orth_.md))
  used when partial Cholesky orthogonalization is applied, i.e. when the
  condition number of the overlap matrix reaches the inverse machine
  epsilon (about 4.5e15) or `force_pivoted_cholesky` is `TRUE`. A larger
  value removes more basis functions (fewer molecular orbitals).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `1e-10`.

- force_pivoted_cholesky:

  Logical. If `TRUE`, partial Cholesky orthogonalization is installed in
  the SCF object regardless of the condition number of the overlap
  matrix. If `FALSE`, the object is changed only when the condition
  number exceeds `1/lindep` (then canonical orthogonalization is used,
  or partial Cholesky orthogonalization for condition numbers beyond the
  inverse machine epsilon). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.remove_linear_dep_` (copyright the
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

Docstring of `pyscf.scf.remove_linear_dep_` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Args:
        threshold : float
            The threshold under which the eigenvalues of the overlap matrix are
            discarded to avoid numerical instability.
        lindep : float
            The threshold that triggers the special treatment of the linear
            dependence issue.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$remove_linear_dep_` for direct
access to the Python object.
