# A fast check to compare the geometry of two molecules using Casimir tensors (`pyscf.symm.is_identical_geometry`)

A fast check to compare the geometry of two molecules using Casimir
tensors R interface to the Python object
`pyscf.symm.is_identical_geometry`.

## Usage

``` r
symm_is_identical_geometry(coords1, coords2, weights)
```

## Arguments

- coords1:

  Numeric matrix of the first geometry, one row (x, y, z) per atom.
  \[Reconstructed based on pyscf source code, tested to work.\]

- coords2:

  Numeric matrix of the second geometry, same shape as `coords1`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- weights:

  Numeric 1-d array with one weight per atom, e.g. `mol$atom_charges()`
  (PySCF uses the nuclear charges), used in the Casimir tensors that are
  compared; wrap a plain R vector in
  [`as.array()`](https://rdrr.io/r/base/array.html). \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.is_identical_geometry` (copyright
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

Docstring of `pyscf.symm.is_identical_geometry` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    A fast check to compare the geometry of two molecules using Casimir tensors

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$is_identical_geometry` for direct access to the
Python object.
