# The PySCF module agf2: Auxiliary second-order Green's function perturbation theory (AGF2)

The Python module `pyscf.agf2` itself is loaded with
`pyscf_import("agf2")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.agf2` has an R wrapper named
`agf2_<Python name>` (6 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`agf2_AGF2`](https://akihav-utu.github.io/RPySCF/reference/agf2_AGF2.md),
[`agf2_AuxiliarySpace`](https://akihav-utu.github.io/RPySCF/reference/agf2_AuxiliarySpace.md)
and
[`agf2_GreensFunction`](https://akihav-utu.github.io/RPySCF/reference/agf2_GreensFunction.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`agf2_AGF2`](https://akihav-utu.github.io/RPySCF/reference/agf2_AGF2.md):

  Restricted AGF2 with canonical HF reference.

- [`agf2_AuxiliarySpace`](https://akihav-utu.github.io/RPySCF/reference/agf2_AuxiliarySpace.md):

  Simple container to hold the energies, couplings and chemical
  potential associated...

- [`agf2_GreensFunction`](https://akihav-utu.github.io/RPySCF/reference/agf2_GreensFunction.md):

  Defines a Green's function represented as a AuxiliarySpace object.

- [`agf2_RAGF2`](https://akihav-utu.github.io/RPySCF/reference/agf2_RAGF2.md):

  Restricted AGF2 with canonical HF reference.

- [`agf2_SelfEnergy`](https://akihav-utu.github.io/RPySCF/reference/agf2_SelfEnergy.md):

  Defines a self-energy represented as a AuxiliarySpace object.

- [`agf2_UAGF2`](https://akihav-utu.github.io/RPySCF/reference/agf2_UAGF2.md):

  Unrestricted AGF2 with canonical HF reference.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("agf2.aux")`: `aux`, `aux_space`, `chempot`,
`chkfile`, `dfragf2`, `dfuagf2`, `mpi_helper`, `ragf2`, `ragf2_slow`,
`uagf2`, `uagf2_slow`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
