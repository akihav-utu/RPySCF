# The PySCF module x2c: Exact two-component (X2C) relativistic methods

The Python module `pyscf.x2c` itself is loaded with
`pyscf_import("x2c")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.x2c` has an R wrapper named
`x2c_<Python name>` (4 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`x2c_RHF`](https://akihav-utu.github.io/RPySCF/reference/x2c_RHF.md),
[`x2c_RKS`](https://akihav-utu.github.io/RPySCF/reference/x2c_RKS.md)
and
[`x2c_UHF`](https://akihav-utu.github.io/RPySCF/reference/x2c_UHF.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`x2c_RHF`](https://akihav-utu.github.io/RPySCF/reference/x2c_RHF.md):

  The full X2C problem (scaler + soc terms) in j-adapted spinor basis.

- [`x2c_RKS`](https://akihav-utu.github.io/RPySCF/reference/x2c_RKS.md):

  Kramers-restricted X2C relativistic Kohn-Sham object.

- [`x2c_UHF`](https://akihav-utu.github.io/RPySCF/reference/x2c_UHF.md):

  The full X2C problem (scaler + soc terms) in j-adapted spinor basis.

- [`x2c_UKS`](https://akihav-utu.github.io/RPySCF/reference/x2c_UKS.md):

  Two-component X2C relativistic Kohn-Sham object.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("x2c.dft")`: `dft`, `x2c`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
