# Returns a diagonal preconditioner function for the Davidson solver of FCI (`pyscf.fci.make_diag_precond`)

Returns a diagonal preconditioner function for the Davidson solver of
FCI: it divides a residual by `hdiag - (e - level_shift)`, where
denominator values smaller than 1e-8 in magnitude are replaced by 1e-8.
The P-space arguments are accepted for a common interface and are not
used. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.fci.make_diag_precond`.

## Usage

``` r
fci_make_diag_precond(hdiag, pspaceig, pspaceci, addr, level_shift = 0L)
```

## Arguments

- hdiag:

  Numeric vector. Diagonal of the FCI Hamiltonian over all determinants
  (as from the solver method `$make_hdiag()`). \[Reconstructed based on
  pyscf source code, tested to work.\]

- pspaceig:

  Not used by this function; accepted so that it has the same arguments
  as
  [`fci_make_pspace_precond`](https://akihav-utu.github.io/RPySCF/reference/fci_make_pspace_precond.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- pspaceci:

  Not used by this function; accepted so that it has the same arguments
  as
  [`fci_make_pspace_precond`](https://akihav-utu.github.io/RPySCF/reference/fci_make_pspace_precond.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- addr:

  Not used by this function; accepted so that it has the same arguments
  as
  [`fci_make_pspace_precond`](https://akihav-utu.github.io/RPySCF/reference/fci_make_pspace_precond.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- level_shift:

  Numeric (Hartree). Shift subtracted from the current eigenvalue
  estimate in the denominator `hdiag - (e - level_shift)`; it keeps the
  preconditioned vectors linearly independent when the Hamiltonian is
  nearly diagonal. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `0L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.fci.make_diag_precond`; the description and argument texts on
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
`pyscf_import("fci")$make_diag_precond` for direct access to the Python
object.
