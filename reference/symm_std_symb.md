# std_symb('d2h') returns D2h; std_symb('D2H') returns D2h (`pyscf.symm.std_symb`)

std_symb('d2h') returns D2h; std_symb('D2H') returns D2h R interface to
the Python object `pyscf.symm.std_symb`.

## Usage

``` r
symm_std_symb(gpname)
```

## Arguments

- gpname:

  Character. Point group symbol in any letter case, e.g. `"d2h"`;
  returned as `"D2h"`. \[Taken from pyscf help prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.std_symb` (copyright the PySCF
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

Docstring of `pyscf.symm.std_symb` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    std_symb('d2h') returns D2h; std_symb('D2H') returns D2h

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers; `pyscf_import("symm")$std_symb`
for direct access to the Python object.
