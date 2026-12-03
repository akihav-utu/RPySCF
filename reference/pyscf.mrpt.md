# The PySCF module mrpt: Multireference perturbation theory (NEVPT2)

The Python module `pyscf.mrpt` itself is loaded with
`pyscf_import("mrpt")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.mrpt` has an R wrapper named
`mrpt_<Python name>` (3 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`mrpt_NEVPT`](https://akihav-utu.github.io/RPySCF/reference/mrpt_NEVPT.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`mrpt_NEVPT`](https://akihav-utu.github.io/RPySCF/reference/mrpt_NEVPT.md):

  Strongly contracted NEVPT2.

## Functions

- [`mrpt_sc_nevpt`](https://akihav-utu.github.io/RPySCF/reference/mrpt_sc_nevpt.md),
  [`mrpt_NEVPT2`](https://akihav-utu.github.io/RPySCF/reference/mrpt_sc_nevpt.md):

  Deprecated.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("mrpt.caspt2")`: `caspt2`, `dfnevpt2`, `nevpt2`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
