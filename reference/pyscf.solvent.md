# The PySCF module solvent: Implicit solvent models

The Python module `pyscf.solvent` itself is loaded with
`pyscf_import("solvent")`; any of its attributes is then reached with
`$` and its Python name.

## Details

Every public function and class of `pyscf.solvent` has an R wrapper
named `solvent_<Python name>` (7 for PySCF 2.15.0), each with its own
help page, listed below. The wrappers pass only the arguments you
supply, send whole numbers as Python `int` where PySCF expects one, and
send R matrices as C-contiguous NumPy arrays. Python aliases of one
object share a help page. Methods of the returned objects are called
with `$`; they are listed on the help pages of
[`solvent_PCM`](https://akihav-utu.github.io/RPySCF/reference/solvent_PCM.md)
and
[`solvent_SMD`](https://akihav-utu.github.io/RPySCF/reference/solvent_SMD.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`solvent_PCM`](https://akihav-utu.github.io/RPySCF/reference/solvent_PCM.md):

  Initialize PCM model.

- [`solvent_SMD`](https://akihav-utu.github.io/RPySCF/reference/solvent_SMD.md):

  Initialize SMD model.

## Functions

- [`solvent_ddCOSMO`](https://akihav-utu.github.io/RPySCF/reference/solvent_ddCOSMO.md),
  [`solvent_DDCOSMO`](https://akihav-utu.github.io/RPySCF/reference/solvent_ddCOSMO.md):

  Initialize ddCOSMO model.

- [`solvent_ddPCM`](https://akihav-utu.github.io/RPySCF/reference/solvent_ddPCM.md),
  [`solvent_DDPCM`](https://akihav-utu.github.io/RPySCF/reference/solvent_ddPCM.md):

  Initialize ddPCM model.

- [`solvent_PE`](https://akihav-utu.github.io/RPySCF/reference/solvent_PE.md):

  Initialize polarizable embedding model.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("solvent.ddcosmo")`: `ddcosmo`, `ddpcm`, `pcm`,
`pol_embed`, `smd`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
