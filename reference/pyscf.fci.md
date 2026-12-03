# The PySCF module fci: Full configuration interaction solvers

The Python module `pyscf.fci` itself is loaded with
`pyscf_import("fci")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.fci` has an R wrapper named
`fci_<Python name>` (11 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`fci_FCI`](https://akihav-utu.github.io/RPySCF/reference/fci_FCI.md),
[`fci_FCIvector`](https://akihav-utu.github.io/RPySCF/reference/fci_FCIvector.md)
and
[`fci_SCIvector`](https://akihav-utu.github.io/RPySCF/reference/fci_SCIvector.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`fci_FCI`](https://akihav-utu.github.io/RPySCF/reference/fci_FCI.md):

  FCI solver.

- [`fci_FCIvector`](https://akihav-utu.github.io/RPySCF/reference/fci_FCIvector.md):

  An 2D np array for FCI coefficients.

- [`fci_SCIvector`](https://akihav-utu.github.io/RPySCF/reference/fci_SCIvector.md):

  An 2D np array for selected CI coefficients.

- [`fci_SelectedCI`](https://akihav-utu.github.io/RPySCF/reference/fci_SelectedCI.md),
  [`fci_SCI`](https://akihav-utu.github.io/RPySCF/reference/fci_SelectedCI.md):

  Full CI solver.

## Functions

- [`fci_as_SCIvector`](https://akihav-utu.github.io/RPySCF/reference/fci_as_SCIvector.md):

  Attach the alpha and beta strings to selected CI coefficients.

- [`fci_make_diag_precond`](https://akihav-utu.github.io/RPySCF/reference/fci_make_diag_precond.md):

  Returns a diagonal preconditioner function for the Davidson solver of
  FCI.

- [`fci_make_pspace_precond`](https://akihav-utu.github.io/RPySCF/reference/fci_make_pspace_precond.md):

  Returns a preconditioner function f(r, e, x0) for the Davidson solver
  of FCI that uses...

- [`fci_reorder_rdm`](https://akihav-utu.github.io/RPySCF/reference/fci_reorder_rdm.md):

  Converts the 2-particle density matrix from the intermediate ordering
  of the FCI...

- [`fci_solver`](https://akihav-utu.github.io/RPySCF/reference/fci_solver.md):

  Returns an FCI solver object chosen by symmetry and spin.

- [`fci_spin_square`](https://akihav-utu.github.io/RPySCF/reference/fci_spin_square.md):

  General spin square operator.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("fci.addons")`: `addons`, `cistring`, `direct_nosym`,
`direct_spin0`, `direct_spin0_symm`, `direct_spin1`,
`direct_spin1_symm`, `direct_uhf`, `fci_dhf_slow`, `rdm`, `select_ci`,
`selected_ci`, `selected_ci_spin0`, `selected_ci_spin0_symm`,
`selected_ci_symm`, `spin_op`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
