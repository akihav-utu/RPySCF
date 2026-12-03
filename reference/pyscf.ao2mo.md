# The PySCF module ao2mo: Integral transformation from atomic to molecular orbitals

The Python module `pyscf.ao2mo` itself is loaded with
`pyscf_import("ao2mo")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.ao2mo` has an R wrapper named
`ao2mo_<Python name>` (7 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`ao2mo_load`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_load.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`ao2mo_load`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_load.md):

  load 2e integrals from hdf5 file.

## Functions

- [`ao2mo_full`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_full.md):

  MO integral transformation.

- [`ao2mo_general`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_general.md):

  Given four sets of orbitals corresponding to the four MO indices,
  transfer arbitrary...

- [`ao2mo_get_ao_eri`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_get_ao_eri.md):

  2-electron integrals in AO basis.

- [`ao2mo_kernel`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_kernel.md),
  [`ao2mo_get_mo_eri`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_kernel.md):

  Transfer arbitrary spherical AO integrals to MO integrals, for given
  orbitals or four...

- [`ao2mo_restore`](https://akihav-utu.github.io/RPySCF/reference/ao2mo_restore.md):

  Convert the 2e integrals (in Chemist's notation) between different
  level of...

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("ao2mo.addons")`: `addons`, `incore`, `nrr_outcore`,
`outcore`, `r_outcore`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
