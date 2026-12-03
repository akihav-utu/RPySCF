# The PySCF module df: Density fitting

The Python module `pyscf.df` itself is loaded with `pyscf_import("df")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.df` has an R wrapper named
`df_<Python name>` (11 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`df_DF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md),
[`df_DF4C`](https://akihav-utu.github.io/RPySCF/reference/df_DF4C.md)
and
[`df_load`](https://akihav-utu.github.io/RPySCF/reference/df_load.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`df_DF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md),
  [`df_GDF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md):

  Object to hold 3-index tensor.

- [`df_DF4C`](https://akihav-utu.github.io/RPySCF/reference/df_DF4C.md),
  [`df_GDF4C`](https://akihav-utu.github.io/RPySCF/reference/df_DF4C.md):

  Relativistic 4-component.

- [`df_load`](https://akihav-utu.github.io/RPySCF/reference/df_load.md):

  load 3c2e integrals from hdf5 file.

## Functions

- [`df_aug_etb`](https://akihav-utu.github.io/RPySCF/reference/df_aug_etb.md):

  To generate the even-tempered auxiliary Gaussian basis.

- [`df_autoabs`](https://akihav-utu.github.io/RPySCF/reference/df_autoabs.md):

  Create a Coulomb fitting basis set for the given orbital basis set.

- [`df_autoaux`](https://akihav-utu.github.io/RPySCF/reference/df_autoaux.md):

  Create an auxiliary basis set for the given orbital basis set using
  the Auto-Aux algorithm.

- [`df_density_fit`](https://akihav-utu.github.io/RPySCF/reference/df_density_fit.md):

  Given SCF/MCSCF or post-HF object, use density fitting technique to
  approximate the 2e...

- [`df_make_auxbasis`](https://akihav-utu.github.io/RPySCF/reference/df_make_auxbasis.md):

  Depending on the orbital basis, generating even-tempered Gaussians or
  the optimized...

- [`df_make_auxmol`](https://akihav-utu.github.io/RPySCF/reference/df_make_auxmol.md):

  Generate a fake Mole object which uses the density fitting auxbasis as
  the basis sets.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("df.addons")`: `addons`, `df`, `df_jk`, `incore`,
`outcore`, `r_incore`.

## Constants

Module-level constants, read as `pyscf_import("df")$NAME`:
`DEFAULT_AUXBASIS`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
