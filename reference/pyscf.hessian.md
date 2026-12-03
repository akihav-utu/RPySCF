# The PySCF module hessian: Analytical nuclear Hessians

The Python module `pyscf.hessian` itself is loaded with
`pyscf_import("hessian")`; any of its attributes is then reached with
`$` and its Python name.

## Details

Every public function and class of `pyscf.hessian` has an R wrapper
named `hessian_<Python name>` (3 for PySCF 2.15.0), each with its own
help page, listed below. The wrappers pass only the arguments you
supply, send whole numbers as Python `int` where PySCF expects one, and
send R matrices as C-contiguous NumPy arrays. Python aliases of one
object share a help page. Methods of the returned objects are called
with `$`; they are listed on the help pages of
[`hessian_RHF`](https://akihav-utu.github.io/RPySCF/reference/hessian_RHF.md)
and
[`hessian_UHF`](https://akihav-utu.github.io/RPySCF/reference/hessian_UHF.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`hessian_RHF`](https://akihav-utu.github.io/RPySCF/reference/hessian_RHF.md):

  Non-relativistic restricted Hartree-Fock hessian.

- [`hessian_UHF`](https://akihav-utu.github.io/RPySCF/reference/hessian_UHF.md):

  Non-relativistic UHF hessian.

## Functions

- [`hessian_hess_nuc`](https://akihav-utu.github.io/RPySCF/reference/hessian_hess_nuc.md):

  Nuclear-repulsion contribution to the Hessian.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("hessian.dispersion")`: `dispersion`, `gcp`, `rhf`,
`rks`, `uhf`, `uks`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
