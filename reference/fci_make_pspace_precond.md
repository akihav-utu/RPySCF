# Returns a preconditioner function f(r, e, x0) for the Davidson solver of FCI that uses... (`pyscf.fci.make_pspace_precond`)

Returns a preconditioner function `f(r, e, x0)` for the Davidson solver
of FCI that uses an Olsen-type correction: it returns
`(r - e1 * x0) / (hdiag - (e - level_shift))`, where `e1` is the ratio
of `x0 . M^-1 r` to `x0 . M^-1 x0`, and `M^-1` applies the inverse of
`H0 - (e - level_shift)` exactly within the P-space of selected
determinants (from its eigenvalues and eigenvectors) and the inverse
diagonal elsewhere. Inverse-diagonal values larger than 1e8 in magnitude
are set to 1e8. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object
`pyscf.fci.make_pspace_precond`.

## Usage

``` r
fci_make_pspace_precond(hdiag, pspaceig, pspaceci, addr, level_shift = 0L)
```

## Arguments

- hdiag:

  Numeric vector. Diagonal of the FCI Hamiltonian over all determinants
  (as from the solver method `$make_hdiag()`). \[Reconstructed based on
  pyscf source code, tested to work.\]

- pspaceig:

  Numeric vector. Eigenvalues of the P-space Hamiltonian (the matrix
  returned by the solver method `$pspace()`). \[Reconstructed based on
  pyscf source code, tested to work.\]

- pspaceci:

  Matrix. Eigenvectors (columns) of the P-space Hamiltonian, in the
  order of `pspaceig`. \[Reconstructed based on pyscf source code,
  tested to work.\]

- addr:

  Integer vector. 0-based addresses of the P-space determinants in the
  FCI vector, as returned by `$pspace()`. \[Reconstructed based on pyscf
  source code, tested to work.\]

- level_shift:

  Numeric (Hartree). Shift subtracted from the current eigenvalue
  estimate `e`: the preconditioner uses `H0 - (e - level_shift)` in the
  P-space and `hdiag - (e - level_shift)` elsewhere. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `0L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.fci.make_pspace_precond`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `level_shift` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers;
`pyscf_import("fci")$make_pspace_precond` for direct access to the
Python object.
