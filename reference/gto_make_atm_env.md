# Convert the internal format Mole\$\`\_atom\` to the format required by libcint integrals (`pyscf.gto.make_atm_env`)

Convert the internal format `` Mole$`_atom` `` to the format required by
`libcint` integrals R interface to the Python object
`pyscf.gto.make_atm_env`.

## Usage

``` r
gto_make_atm_env(atom, ptr = 0L, nuclear_model = 1L, nucprop = NULL)
```

## Arguments

- atom:

  One atom in PySCF internal format, `list(symbol, c(x, y, z))` with
  coordinates in Bohr (an element of `` mol$`_atom` ``). The result is
  `list(atm, env)`: the 6 integers of the atom's `_atm` row (charge,
  coordinate pointer, nuclear model, zeta pointer, ...) and
  `c(x, y, z, zeta)`. \[Reconstructed based on pyscf source code, tested
  to work.\]

- ptr:

  Integer. 0-based position in the full `_env` vector where this atom's
  coordinates will be stored; it becomes the coordinate pointer of the
  `_atm` row, and `ptr + 3` the zeta pointer. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `0L`.

- nuclear_model:

  Nuclear charge model: `1` (point nucleus, zeta = 0), `2` (Gaussian
  nucleus with the zeta of
  [`gto_dyall_nuc_mod`](https://akihav-utu.github.io/RPySCF/reference/gto_dyall_nuc_mod.md)),
  or an R function `function(nuc_charge, nucprop)` returning zeta (the
  model is then set to 2). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `1L`.

- nucprop:

  Named list of nuclear properties passed to the zeta function of the
  Gaussian model, e.g. `list(mass = 2.014)` (the mass in amu changes the
  zeta of
  [`gto_dyall_nuc_mod`](https://akihav-utu.github.io/RPySCF/reference/gto_dyall_nuc_mod.md));
  not used for a point nucleus. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default:
  [`list()`](https://rdrr.io/r/base/list.html).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.make_atm_env` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `ptr`, `nuclear_model` are sent as Python `int`. R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.make_atm_env` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Convert the internal format Mole$`_atom` to the format required
    by libcint integrals

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$make_atm_env` for direct access to
the Python object.
