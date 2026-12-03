# Symmetry identical atoms (`pyscf.symm.symm_identical_atoms`)

Symmetry identical atoms R interface to the Python object
`pyscf.symm.symm_identical_atoms`.

## Usage

``` r
symm_symm_identical_atoms(gpname, atoms)
```

## Arguments

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- atoms:

  Atoms in PySCF's internal format, as in `` mol$`_atom` ``: a list of
  `list(symbol, c(x, y, z))`, in the symmetry frame. \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.symm_identical_atoms` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.symm.symm_identical_atoms` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Symmetry identical atoms

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$symm_identical_atoms` for direct access to the
Python object.
