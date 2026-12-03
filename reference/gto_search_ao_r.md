# Index of a spinor AO from atom, l, j, m and shell (`pyscf.gto.search_ao_r`)

Placeholder for searching the index of a relativistic (spinor) AO; in
PySCF 2.15.0 it is not implemented and always raises an error
(`RuntimeError: TODO`). \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object
`pyscf.gto.search_ao_r`.

## Usage

``` r
gto_search_ao_r(mol, atm_id, l, j, m, atmshell)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atm_id:

  Integer. Atom index (0-based). Not used: the function is not
  implemented in PySCF 2.15.0. \[Reconstructed based on pyscf source
  code, tested to work.\]

- l:

  Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).
  \[Reconstructed based on pyscf source code, tested to work.\]

- j:

  Total angular momentum quantum number j of the spinor. Not used: the
  function is not implemented in PySCF 2.15.0. \[Reconstructed based on
  pyscf source code, tested to work.\]

- m:

  Magnetic quantum number of the spinor. Not used: the function is not
  implemented in PySCF 2.15.0. \[Reconstructed based on pyscf source
  code, tested to work.\]

- atmshell:

  Integer. Principal quantum number of the shell (as in
  `mol$search_ao_nr()`). Not used: the function is not implemented in
  PySCF 2.15.0. \[Taken from pyscf help prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gto.search_ao_r`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `atm_id`, `l`, `atmshell` are sent as Python `int`. R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$search_ao_r` for direct access to
the Python object.
