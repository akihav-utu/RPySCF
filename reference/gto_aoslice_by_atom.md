# AO offsets for each atom (`pyscf.gto.aoslice_by_atom`)

AO offsets for each atom. Return a list, each item of the list gives
(start-shell-id, stop-shell-id, start-AO-id, stop-AO-id) R interface to
the Python object `pyscf.gto.aoslice_by_atom`. The same Python object is
also available as `offset_nr_by_atom` (R: `gto_offset_nr_by_atom`).

## Usage

``` r
gto_aoslice_by_atom(mol, ao_loc = NULL)

gto_offset_nr_by_atom(mol, ao_loc = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ao_loc:

  Integer array of AO offsets of the shells (length `mol$nbas + 1`), as
  returned by
  [`gto_ao_loc_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_loc_nr.md);
  e.g. Cartesian offsets give the AO ranges in the Cartesian basis. A
  numeric vector (e.g. `as.vector(gto_ao_loc_nr(mol))`) is sent to
  Python as an integer array. `NULL` uses the offsets of `mol`
  (spherical or Cartesian as `mol$cart`). \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.aoslice_by_atom` (copyright the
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

Docstring of `pyscf.gto.aoslice_by_atom` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    AO offsets for each atom.  Return a list, each item of the list gives
    (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$aoslice_by_atom` for direct access
to the Python object.
