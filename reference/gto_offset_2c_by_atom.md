# 2-component AO offset for each atom (`pyscf.gto.offset_2c_by_atom`)

2-component AO offset for each atom. Return a list, each item of the
list gives (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id) R
interface to the Python object `pyscf.gto.offset_2c_by_atom`.

## Usage

``` r
gto_offset_2c_by_atom(mol)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.offset_2c_by_atom` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.offset_2c_by_atom` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    2-component AO offset for each atom.  Return a list, each item
    of the list gives (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$offset_2c_by_atom` for direct
access to the Python object.
