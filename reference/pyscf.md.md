# The PySCF module md: Molecular dynamics

The Python module `pyscf.md` itself is loaded with `pyscf_import("md")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.md` has an R wrapper named
`md_<Python name>` (2 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`md_NVE`](https://akihav-utu.github.io/RPySCF/reference/md_NVE.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`md_NVE`](https://akihav-utu.github.io/RPySCF/reference/md_NVE.md):

  Velocity Verlet algorithm.

## Functions

- [`md_set_seed`](https://akihav-utu.github.io/RPySCF/reference/md_set_seed.md):

  Sets the seed for the random number generator used by the md module.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("md.distributions")`: `distributions`, `integrators`.

## Constants

Module-level constants, read as `pyscf_import("md")$NAME`: `SEED`,
`rng`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
