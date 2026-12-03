# Transforms a matrix in the AO basis to the symmetry-adapted basis, block by block (`pyscf.symm.symmetrize_matrix`)

Transforms a matrix in the AO basis to the symmetry-adapted basis, block
by block: for each coefficient matrix C in `so` it computes Conj(t(C))
%\*% mat %\*% C. Returns a list of matrices, one per irrep.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.symmetrize_matrix`.

## Usage

``` r
symm_symmetrize_matrix(mat, so)
```

## Arguments

- mat:

  Square matrix in the AO basis (e.g. a Fock or overlap matrix).
  \[Reconstructed based on pyscf source code, tested to work.\]

- so:

  List of symmetry-adapted coefficient matrices (AOs in rows, one matrix
  per irrep), e.g. the first element of the result of
  [`symm_symm_adapted_basis`](https://akihav-utu.github.io/RPySCF/reference/symm_symm_adapted_basis.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.symmetrize_matrix`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$symmetrize_matrix` for direct access to the Python
object.
