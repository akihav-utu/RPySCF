# The PySCF module geomopt: Geometry optimization

The Python module `pyscf.geomopt` itself is loaded with
`pyscf_import("geomopt")`; any of its attributes is then reached with
`$` and its Python name.

## Details

Every public function and class of `pyscf.geomopt` has an R wrapper
named `geomopt_<Python name>` (2 for PySCF 2.15.0), each with its own
help page, listed below. The wrappers pass only the arguments you
supply, send whole numbers as Python `int` where PySCF expects one, and
send R matrices as C-contiguous NumPy arrays. Python aliases of one
object share a help page. Methods of returned PySCF objects are called
with `$`; their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Functions

- [`geomopt_as_pyscf_method`](https://akihav-utu.github.io/RPySCF/reference/geomopt_as_pyscf_method.md):

  Creat an wrapper for the given scan_function, to make it work as a
  pyscf gradients scanner.

- [`geomopt_optimize`](https://akihav-utu.github.io/RPySCF/reference/geomopt_optimize.md):

  Optimize the geometry with geomeTRIC (or PyBerny if geomeTRIC is
  missing).

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("geomopt.addons")`: `addons`, `berny_solver`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
