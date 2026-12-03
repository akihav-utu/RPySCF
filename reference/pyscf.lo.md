# The PySCF module lo: Orbital localization and local orbitals

The Python module `pyscf.lo` itself is loaded with `pyscf_import("lo")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.lo` has an R wrapper named
`lo_<Python name>` (15 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`lo_Boys`](https://akihav-utu.github.io/RPySCF/reference/lo_Boys.md),
[`lo_EdmistonRuedenberg`](https://akihav-utu.github.io/RPySCF/reference/lo_EdmistonRuedenberg.md)
and
[`lo_PipekMezey`](https://akihav-utu.github.io/RPySCF/reference/lo_PipekMezey.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`lo_Boys`](https://akihav-utu.github.io/RPySCF/reference/lo_Boys.md),
  [`lo_BF`](https://akihav-utu.github.io/RPySCF/reference/lo_Boys.md):

  Base class oflocalization optimizer that maximizes the orbital dipole.

- [`lo_EdmistonRuedenberg`](https://akihav-utu.github.io/RPySCF/reference/lo_EdmistonRuedenberg.md),
  [`lo_ER`](https://akihav-utu.github.io/RPySCF/reference/lo_EdmistonRuedenberg.md):

  For most methods, there are three stream functions to pipe computing
  stream:

- [`lo_PipekMezey`](https://akihav-utu.github.io/RPySCF/reference/lo_PipekMezey.md),
  [`lo_PM`](https://akihav-utu.github.io/RPySCF/reference/lo_PipekMezey.md):

  The Pipek-Mezey localization optimizer that maximizes the orbital
  population using...

- [`lo_PipekMezeyComplex`](https://akihav-utu.github.io/RPySCF/reference/lo_PipekMezeyComplex.md),
  [`lo_PMComplex`](https://akihav-utu.github.io/RPySCF/reference/lo_PipekMezeyComplex.md):

  The Pipek-Mezey localization optimizer that maximizes the orbital
  population using...

## Functions

- [`lo_cholesky_mos`](https://akihav-utu.github.io/RPySCF/reference/lo_cholesky_mos.md):

  Calculates localized orbitals through a pivoted Cholesky factorization
  of the density...

- [`lo_lowdin`](https://akihav-utu.github.io/RPySCF/reference/lo_lowdin.md):

  new basis is \|mu\> c^{lowdin}\_{mu i}.

- [`lo_orth_ao`](https://akihav-utu.github.io/RPySCF/reference/lo_orth_ao.md):

  Orthogonalize AOs.

- [`lo_schmidt`](https://akihav-utu.github.io/RPySCF/reference/lo_schmidt.md):

  Gram-Schmidt orthogonalization from an overlap matrix.

- [`lo_set_atom_conf`](https://akihav-utu.github.io/RPySCF/reference/lo_set_atom_conf.md):

  Change the default atomic core and valence configuration to the one
  given by "description".

- [`lo_vec_lowdin`](https://akihav-utu.github.io/RPySCF/reference/lo_vec_lowdin.md):

  lowdin orth for the metric t(c)\*s\*c and get x, then c\*x.

- [`lo_vec_schmidt`](https://akihav-utu.github.io/RPySCF/reference/lo_vec_schmidt.md):

  schmidt orth for the metric t(c)\*s\*c and get x, then c\*x.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("lo.boys")`: `boys`, `cholesky`, `edmiston`, `iao`,
`ibo`, `nao`, `orth`, `pipek`, `stability`, `vvo`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
