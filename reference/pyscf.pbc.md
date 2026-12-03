# The PySCF module pbc: Periodic boundary conditions (top level only)

The Python module `pyscf.pbc` itself is loaded with
`pyscf_import("pbc")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.pbc` has an R wrapper named
`pbc_<Python name>` (1 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of returned PySCF objects are called with
`$`; their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Functions

- [`pbc_M`](https://akihav-utu.github.io/RPySCF/reference/pbc_M.md):

  This is a shortcut to build up Cell object.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("pbc.ao2mo")`: `ao2mo`, `cc`, `ci`, `df`, `dft`,
`gto`, `lib`, `mp`, `scf`, `symm`, `tdscf`, `tools`, `x2c`.

## Constants

Module-level constants, read as `pyscf_import("pbc")$NAME`: `DEBUG`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
