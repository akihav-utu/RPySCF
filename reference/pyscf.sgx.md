# The PySCF module sgx: Seminumerical exchange (SGX)

The Python module `pyscf.sgx` itself is loaded with
`pyscf_import("sgx")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.sgx` has an R wrapper named
`sgx_<Python name>` (2 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`sgx_SGX`](https://akihav-utu.github.io/RPySCF/reference/sgx_SGX.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`sgx_SGX`](https://akihav-utu.github.io/RPySCF/reference/sgx_SGX.md):

  Object to perform seminumerical evaluation of J/K matrix.

## Functions

- [`sgx_sgx_fit`](https://akihav-utu.github.io/RPySCF/reference/sgx_sgx_fit.md):

  For the given SCF object, update the J, K matrix constructor with
  corresponding SGX or...

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("sgx.sgx")`: `sgx`, `sgx_jk`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
