# Import a PySCF submodule

Imports any PySCF submodule, for those not exported as R objects (see
[pyscf_modules](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md)).

## Usage

``` r
pyscf_import(module, convert = TRUE, delay_load = FALSE)
```

## Arguments

- module:

  Name of the submodule, with or without the leading `"pyscf."`, e.g.
  `"dft"`, `"gto.basis"` or `"pyscf.scf.hf"`.

- convert:

  Logical; convert results to R objects automatically (see
  [`reticulate::import()`](https://rstudio.github.io/reticulate/reference/import.html)).

- delay_load:

  Logical; delay loading until the module is first used.

## Value

A Python module object.

## Examples

``` r
dft <- pyscf_import("dft")
hf <- pyscf_import("scf.hf")
```
