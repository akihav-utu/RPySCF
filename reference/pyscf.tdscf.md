# The PySCF module tdscf: Time-dependent SCF (TDHF and TDDFT)

The Python module `pyscf.tdscf` itself is loaded with
`pyscf_import("tdscf")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.tdscf` has an R wrapper named
`tdscf_<Python name>` (14 for PySCF 2.15.0), each with its own help
page, listed below. The wrappers pass only the arguments you supply,
send whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`tdscf_KohnShamDFT`](https://akihav-utu.github.io/RPySCF/reference/tdscf_KohnShamDFT.md),
[`tdscf_RPA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_RPA.md)
and
[`tdscf_TDA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDA.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`tdscf_KohnShamDFT`](https://akihav-utu.github.io/RPySCF/reference/tdscf_KohnShamDFT.md):

  Kohn-Sham DFT mixin class.

- [`tdscf_RPA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_RPA.md):

  Random-phase approximation (same as TDDFT or TDHF).

- [`tdscf_TDA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDA.md):

  Tamm-Dancoff approximation.

- [`tdscf_TDDFT`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDDFT.md),
  [`tdscf_TD`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDDFT.md):

  Time-dependent DFT or Hartree-Fock (linear response).

- [`tdscf_TDGHF`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDGHF.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tdscf_TDGKS`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDGKS.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tdscf_TDHF`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDHF.md):

  Time-dependent Hartree-Fock.

- [`tdscf_TDRHF`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDRHF.md):

  Time-dependent Hartree-Fock.

- [`tdscf_TDRKS`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDRKS.md):

  Time-dependent Hartree-Fock.

- [`tdscf_TDUHF`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDUHF.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`tdscf_TDUKS`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDUKS.md):

  For most methods, there are three stream functions to pipe computing
  stream:

## Functions

- [`tdscf_dRPA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_dRPA.md):

  Direct random-phase approximation (dRPA, Casida equation).

- [`tdscf_dTDA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_dTDA.md):

  Direct Tamm-Dancoff approximation (dTDA).

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("tdscf.dhf")`: `dhf`, `dks`, `ghf`, `gks`, `rhf`,
`rks`, `uhf`, `uks`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
