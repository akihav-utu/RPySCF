# The PySCF module gw: GW approximation

The Python module `pyscf.gw` itself is loaded with `pyscf_import("gw")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.gw` has an R wrapper named
`gw_<Python name>` (1 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`gw_GW`](https://akihav-utu.github.io/RPySCF/reference/gw_GW.md); their
arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`gw_GW`](https://akihav-utu.github.io/RPySCF/reference/gw_GW.md):

  GW approximation (frequency integration 'ac', 'cd' or 'exact').

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("gw.gw_ac")`: `gw_ac`, `gw_cd`, `gw_exact`, `ugw_ac`,
`utils`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
