# The PySCF module grad: Analytical nuclear gradients

The Python module `pyscf.grad` itself is loaded with
`pyscf_import("grad")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.grad` has an R wrapper named
`grad_<Python name>` (10 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`grad_DHF`](https://akihav-utu.github.io/RPySCF/reference/grad_DHF.md),
[`grad_GHF`](https://akihav-utu.github.io/RPySCF/reference/grad_GHF.md)
and
[`grad_GKS`](https://akihav-utu.github.io/RPySCF/reference/grad_GKS.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`grad_DHF`](https://akihav-utu.github.io/RPySCF/reference/grad_DHF.md):

  Unrestricted Dirac-Hartree-Fock gradients.

- [`grad_GHF`](https://akihav-utu.github.io/RPySCF/reference/grad_GHF.md):

  Non-relativistic generalized Hartree-Fock gradients.

- [`grad_GKS`](https://akihav-utu.github.io/RPySCF/reference/grad_GKS.md):

  Non-relativistic generalized Kohn-Sham gradients.

- [`grad_RHF`](https://akihav-utu.github.io/RPySCF/reference/grad_RHF.md):

  Non-relativistic restricted Hartree-Fock gradients.

- [`grad_RKS`](https://akihav-utu.github.io/RPySCF/reference/grad_RKS.md):

  Non-relativistic restricted Hartree-Fock gradients.

- [`grad_ROHF`](https://akihav-utu.github.io/RPySCF/reference/grad_ROHF.md):

  Non-relativistic restricted open-shell Hartree-Fock gradients.

- [`grad_ROKS`](https://akihav-utu.github.io/RPySCF/reference/grad_ROKS.md):

  Non-relativistic ROHF gradients.

- [`grad_UHF`](https://akihav-utu.github.io/RPySCF/reference/grad_UHF.md):

  Non-relativistic unrestricted Hartree-Fock gradients.

- [`grad_UKS`](https://akihav-utu.github.io/RPySCF/reference/grad_UKS.md):

  Non-relativistic unrestricted Hartree-Fock gradients.

## Functions

- [`grad_grad_nuc`](https://akihav-utu.github.io/RPySCF/reference/grad_grad_nuc.md):

  Derivatives of nuclear repulsion energy wrt nuclear coordinates.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("grad.casci")`: `casci`, `casscf`, `ccsd`, `cisd`,
`dhf`, `dispersion`, `gcp`, `ghf`, `gks`, `kscasci`, `lagrange`, `mp2`,
`rhf`, `rks`, `rohf`, `roks`, `sacasscf`, `tdrhf`, `tdrks`, `tduhf`,
`tduks`, `ucasci`, `uccsd`, `ucisd`, `uhf`, `uks`, `ukscasci`, `ump2`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
