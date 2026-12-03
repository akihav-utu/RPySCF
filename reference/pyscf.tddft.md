# The PySCF module tddft: Time-dependent DFT and Hartree-Fock (excited states)

The Python module `pyscf.tddft` itself is loaded with
`pyscf_import("tddft")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.tddft` has an R wrapper named
`tddft_<Python name>` (14 for PySCF 2.15.0), each with its own help
page, listed below. The wrappers pass only the arguments you supply,
send whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`tddft_KohnShamDFT`](https://akihav-utu.github.io/RPySCF/reference/tddft_KohnShamDFT.md),
[`tddft_RPA`](https://akihav-utu.github.io/RPySCF/reference/tddft_RPA.md)
and
[`tddft_TDA`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDA.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`tddft_KohnShamDFT`](https://akihav-utu.github.io/RPySCF/reference/tddft_KohnShamDFT.md):

  Kohn-Sham DFT mixin class.

- [`tddft_RPA`](https://akihav-utu.github.io/RPySCF/reference/tddft_RPA.md):

  Random-phase approximation (same as TDDFT or TDHF).

- [`tddft_TDA`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDA.md):

  Tamm-Dancoff approximation.

- [`tddft_TDDFT`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDDFT.md),
  [`tddft_TD`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDDFT.md):

  Time-dependent DFT or Hartree-Fock (linear response).

- [`tddft_TDGHF`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDGHF.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tddft_TDGKS`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDGKS.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tddft_TDHF`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDHF.md):

  Time-dependent Hartree-Fock.

- [`tddft_TDRHF`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDRHF.md):

  Time-dependent Hartree-Fock.

- [`tddft_TDRKS`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDRKS.md):

  Time-dependent Hartree-Fock.

- [`tddft_TDUHF`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDUHF.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tddft_TDUKS`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDUKS.md):

  For most methods, there are three stream functions to pipe computing
  stream:

## Functions

- [`tddft_dRPA`](https://akihav-utu.github.io/RPySCF/reference/tddft_dRPA.md):

  Direct random-phase approximation (dRPA, Casida equation).

- [`tddft_dTDA`](https://akihav-utu.github.io/RPySCF/reference/tddft_dTDA.md):

  Direct Tamm-Dancoff approximation (dTDA).

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
