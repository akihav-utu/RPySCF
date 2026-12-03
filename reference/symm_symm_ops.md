# Returns the symmetry operations of D2h in the standard orientation as a named list (E,... (`pyscf.symm.symm_ops`)

Returns the symmetry operations of D2h in the standard orientation as a
named list (`E`, `C2z`, `C2x`, `C2y`, `i`, `sz`, `sx`, `sy`); the
entries are 3 x 3 matrices, except `i`, which is the number -1. The list
is the same for every `gpname`; a non-NULL `axes` raises an error.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.symm_ops`.

## Usage

``` r
symm_symm_ops(gpname, axes = NULL)
```

## Arguments

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- axes:

  Must be NULL (standard orientation); any other value raises an error.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.symm_ops`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers; `pyscf_import("symm")$symm_ops`
for direct access to the Python object.
