# Whether an atom symbol denotes a ghost atom (`pyscf.gto.is_ghost_atom`)

Tests whether an atom is a ghost atom: returns TRUE for an integer
charge of 0 (e.g. `0L`), for a symbol containing `"GHOST"` (in any
case), or for a symbol starting with upper-case `"X"` (except `"Xe"` and
`"XE"`), FALSE otherwise. A charge given as a double (e.g. `0`) gives an
error. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.gto.is_ghost_atom`.

## Usage

``` r
gto_is_ghost_atom(symb_or_chg)
```

## Arguments

- symb_or_chg:

  An element symbol (character, e.g. `"O"`, `"Ghost-O"` or `"X"`) or a
  nuclear charge given as an integer (e.g. `0L`; a double such as `0`
  gives an error). An integer charge of 0 counts as a ghost atom.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gto.is_ghost_atom`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$is_ghost_atom` for direct access to
the Python object.
