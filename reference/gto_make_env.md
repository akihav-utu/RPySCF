# Generate the input arguments for libcint library based on internal format Mole\$\`\_atom\`... (`pyscf.gto.make_env`)

Generate the input arguments for `libcint` library based on internal
format `` Mole$`_atom` `` and `` Mole$`_basis` `` R interface to the
Python object `pyscf.gto.make_env`.

## Usage

``` r
gto_make_env(atoms, basis, pre_env = NULL, nucmod = NULL, nucprop = NULL)
```

## Arguments

- atoms:

  List of atoms in PySCF internal format, one `list(symbol, c(x, y, z))`
  per atom with coordinates in Bohr (e.g. `` mol$`_atom` ``). The result
  is `list(atm, bas, env)`, the libcint arrays `_atm`, `_bas`, `_env`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- basis:

  Named list mapping element symbols (or atom labels) to basis sets in
  PySCF internal format (e.g. `` mol$`_basis` ``); one `_bas` row per
  shell of each atom. Atoms without an entry get no shells (a warning is
  printed). \[Reconstructed based on pyscf source code, tested to
  work.\]

- pre_env:

  Numeric vector placed at the start of `env` (e.g. the 20 reserved
  slots, `` mol$`_env`[1:20] ``); all pointers in `atm` and `bas` are
  0-based positions offset by its length. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default:
  [`list()`](https://rdrr.io/r/base/list.html).

- nucmod:

  Nuclear charge model: `NULL` or `0L` (point nuclei), `1L` or a string
  starting with `"G"` (Gaussian nuclei for all atoms), or a named list
  mapping element symbols to such values (other atoms keep point
  nuclei). Use integers: a non-integer number gives an error.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: [`list()`](https://rdrr.io/r/base/list.html).

- nucprop:

  Named list mapping element symbols (or atom labels) to lists of
  nuclear properties, e.g. `list(H = list(mass = 2.014))`; used for the
  Gaussian nuclear model (the mass changes zeta). \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default:
  [`list()`](https://rdrr.io/r/base/list.html).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.make_env` (copyright the PySCF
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

Docstring of `pyscf.gto.make_env` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Generate the input arguments for libcint library based on internal
    format Mole$`_atom` and Mole$`_basis`

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$make_env` for direct access to the
Python object.
