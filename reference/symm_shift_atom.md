# Moves atoms to a new frame (`pyscf.symm.shift_atom`)

Moves atoms to a new frame: subtracts `orig` from each atomic position
and projects the result on the rows of `axis`. Returns the atoms as a
list of (symbol, coordinates) pairs in the same length unit as the
input. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.shift_atom`.

## Usage

``` r
symm_shift_atom(atoms, orig, axis)
```

## Arguments

- atoms:

  Atoms as a list of (symbol, coordinates) pairs, e.g.
  `` mol$`_atom` ``. \[Reconstructed based on pyscf source code, tested
  to work.\]

- orig:

  Numeric vector of length 3. New origin, subtracted from every atomic
  position (same length unit as `atoms`). \[Reconstructed based on pyscf
  source code, tested to work.\]

- axis:

  Numeric 3 x 3 matrix whose rows are the new x, y and z axes; the
  shifted positions are projected on these rows. \[Reconstructed based
  on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.shift_atom`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$shift_atom` for direct access to the Python
object.
