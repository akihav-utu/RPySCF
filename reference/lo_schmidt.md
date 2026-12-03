# Gram-Schmidt orthogonalization from an overlap matrix (`pyscf.lo.schmidt`)

Gram-Schmidt orthogonalization from an overlap matrix: returns the upper
triangular matrix `c` (the conjugate transpose of the inverse of the
Cholesky factor of `s`) for which `t(Conj(c)) %*% s %*% c` is the
identity matrix. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.lo.schmidt`.

## Usage

``` r
lo_schmidt(s)
```

## Arguments

- s:

  Overlap matrix (symmetric or Hermitian, positive definite), e.g. the
  AO overlap matrix `mol$intor_symmetric("int1e_ovlp")`. \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.lo.schmidt`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$schmidt` for
direct access to the Python object.
