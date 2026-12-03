# The PySCF module mp: Moller-Plesset perturbation theory

The Python module `pyscf.mp` itself is loaded with `pyscf_import("mp")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.mp` has an R wrapper named
`mp_<Python name>` (5 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`mp_GMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_GMP2.md),
[`mp_MP2`](https://akihav-utu.github.io/RPySCF/reference/mp_MP2.md) and
[`mp_RMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_RMP2.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`mp_GMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_GMP2.md):

  Generalized (spin-orbital) MP2.

- [`mp_MP2`](https://akihav-utu.github.io/RPySCF/reference/mp_MP2.md):

  Second-order Moller-Plesset perturbation theory (MP2).

- [`mp_RMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_RMP2.md):

  Restricted MP2.

- [`mp_ROMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_ROMP2.md):

  density-fitted ROMP2 with semi-canonicalized ROHF orbitals.

- [`mp_UMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_UMP2.md):

  Unrestricted MP2.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("mp.cabs")`: `cabs`, `dfgmp2`, `dfmp2`, `dfromp2`,
`dfump2`, `gmp2`, `mp2`, `romp2`, `ump2`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
