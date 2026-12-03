# The PySCF module mcpdft: Multiconfiguration pair-density functional theory (MC-PDFT)

The Python module `pyscf.mcpdft` itself is loaded with
`pyscf_import("mcpdft")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.mcpdft` has an R wrapper named
`mcpdft_<Python name>` (7 for PySCF 2.15.0), each with its own help
page, listed below. The wrappers pass only the arguments you supply,
send whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`mcpdft_MultiStateMCPDFTSolver`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_MultiStateMCPDFTSolver.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`mcpdft_MultiStateMCPDFTSolver`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_MultiStateMCPDFTSolver.md):

  Empty marker (tag) class with no attributes or methods.

## Functions

- [`mcpdft_CASCIPDFT`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_CASCIPDFT.md),
  [`mcpdft_CASCI`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_CASCIPDFT.md):

  Creates a multiconfiguration pair-density functional theory (MC-PDFT)
  object based on...

- [`mcpdft_CASSCFPDFT`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_CASSCFPDFT.md),
  [`mcpdft_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_CASSCFPDFT.md):

  Creates a multiconfiguration pair-density functional theory (MC-PDFT)
  object based on...

- [`mcpdft_get_mcpdft_child_class`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_get_mcpdft_child_class.md):

  Converts an existing CASCI/CASSCF object into an MC-PDFT object.

- [`mcpdft_hyb`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_hyb.md):

  Convenience function to write "hybrid" xc functional in terms of only
  one parameter.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("mcpdft.chkfile")`: `chkfile`, `mcpdft`, `otfnal`,
`otpd`, `pdft_eff`, `pdft_feff`, `pdft_veff`, `tfnal_derivs`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
