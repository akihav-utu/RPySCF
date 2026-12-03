# Given SCF/MCSCF or post-HF object, use density fitting technique to approximate the 2e... (`pyscf.dft.density_fit`)

Given SCF/MCSCF or post-HF object, use density fitting technique to
approximate the 2e integrals. R interface to the Python object
`pyscf.dft.density_fit`.

## Usage

``` r
dft_density_fit(obj, ...)
```

## Arguments

- obj:

  Object with a `density_fit` method: an SCF object (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)),
  an MCSCF object or a post-HF object (e.g. from
  [`mp_MP2`](https://akihav-utu.github.io/RPySCF/reference/mp_MP2.md)).
  The function returns `obj$density_fit(...)`, a density-fitted version
  of it; further arguments (e.g. `auxbasis`) are passed on through
  `...`. \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.density_fit` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.density_fit` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Given SCF/MCSCF or post-HF object, use density fitting technique to
    approximate the 2e integrals.

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers; `pyscf_import("dft")$density_fit`
for direct access to the Python object.
