# Convert Mole\$basis to the argument bas for libcint integrals (`pyscf.gto.make_bas_env`)

Convert `Mole$basis` to the argument `bas` for `libcint` integrals R
interface to the Python object `pyscf.gto.make_bas_env`.

## Usage

``` r
gto_make_bas_env(basis_add, atom_id = 0L, ptr = 0L)
```

## Arguments

- basis_add:

  Basis of one element in PySCF internal format: a list of shells, each
  `list(l, c(exponent, coefficients...), ...)` (e.g.
  `` mol$`_basis`$H `` or the result of
  [`gto_load`](https://akihav-utu.github.io/RPySCF/reference/gto_load.md)).
  The result is `list(bas, env)`: one 8-integer `_bas` row per shell
  (atom, l, number of primitives, number of contractions, kappa,
  exponent pointer, coefficient pointer, 0) and the exponents and
  normalized coefficients. \[Reconstructed based on pyscf source code,
  tested to work.\]

- atom_id:

  Integer. 0-based index of the atom the shells belong to (first column
  of the returned `_bas` rows). \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `0L`.

- ptr:

  Integer. 0-based position in the full `_env` vector where the first
  exponent will be stored; the exponent and coefficient pointers of the
  `_bas` rows are offset by it. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `0L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.make_bas_env` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `atom_id`, `ptr` are sent as Python `int`. R matrices
are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.make_bas_env` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Convert Mole$basis to the argument bas for libcint integrals

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$make_bas_env` for direct access to
the Python object.
