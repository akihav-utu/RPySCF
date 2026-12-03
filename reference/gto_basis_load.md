# Convert the basis of the given symbol to internal format (`pyscf.gto.basis.load`)

Convert the basis of the given symbol to internal format R interface to
the Python object `pyscf.gto.basis.load`.

## Usage

``` r
gto_basis_load(filename_or_basisname, symb, optimize = FALSE)
```

## Arguments

- filename_or_basisname:

  str. Case insensitive basis set name. Special characters will be
  removed. or a string of "path/to/file" which stores the basis
  functions

- symb:

  str. Atomic symbol, Special characters will be removed.

- optimize:

  Logical. Applies to basis sets read from a file or from basis text
  (NWChem or CP2K format). If `TRUE`, shells of the same angular
  momentum that are written as separate (segmented) contractions are
  merged into one generally contracted shell over their common primitive
  exponents; if `FALSE` each contraction stays a separate shell
  (primitives with zero coefficient are dropped). The basis functions
  are the same. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.basis.load` (copyright the PySCF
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

Docstring of `pyscf.gto.basis.load` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Convert the basis of the given symbol to internal format

    Args:
        filename_or_basisname : str
            Case insensitive basis set name. Special characters will be removed.
            or a string of "path/to/file" which stores the basis functions
        symb : str
            Atomic symbol, Special characters will be removed.

    Examples:
        Load STO 3G basis of carbon to oxygen atom

    > mol <- gto_Mole()
    > mol$basis <- list(O = gto_basis_load("sto-3g", "C"))

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `pyscf_import("gto.basis")$load` for
direct access to the Python object.

## Examples

``` r
str(gto_basis_load("sto-3g", "O"))
#> List of 3
#>  $ :List of 4
#>   ..$ : int 0
#>   ..$ : num [1:2] 130.709 0.154
#>   ..$ : num [1:2] 23.809 0.535
#>   ..$ : num [1:2] 6.444 0.445
#>  $ :List of 4
#>   ..$ : int 0
#>   ..$ : num [1:2] 5.03 -0.1
#>   ..$ : num [1:2] 1.17 0.4
#>   ..$ : num [1:2] 0.38 0.7
#>  $ :List of 4
#>   ..$ : int 1
#>   ..$ : num [1:2] 5.033 0.156
#>   ..$ : num [1:2] 1.17 0.608
#>   ..$ : num [1:2] 0.38 0.392
```
