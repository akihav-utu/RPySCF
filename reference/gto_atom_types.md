# symmetry inequivalent atoms (`pyscf.gto.atom_types`)

symmetry inequivalent atoms R interface to the Python object
`pyscf.gto.atom_types`.

## Usage

``` r
gto_atom_types(atoms, basis = NULL, magmom = NULL)
```

## Arguments

- atoms:

  List of atoms in PySCF internal format, one `list(symbol, c(x, y, z))`
  per atom, e.g. `` mol$`_atom` ``. The atoms are grouped by their
  symbol or label; the result is a named list of 0-based atom indices
  per group (labels such as `"H1"` form their own group unless `basis`
  merges them). \[Reconstructed based on pyscf source code, tested to
  work.\]

- basis:

  Named list mapping element symbols or atom labels to basis sets (e.g.
  `` mol$`_basis` `` or `list(H = "sto-3g", H1 = "sto-3g")`). If given,
  a labelled atom such as `"H1"` is put in the group of its element when
  both have the same basis, and stays in its own group when the basis
  differs; unlabelled atoms are grouped by element symbol.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- magmom:

  Numeric vector with one value per atom, each -1, 0 or 1 (spin
  direction of the atom). A group whose atoms have different values is
  split into subgroups named with the suffix `"_d"` (-1), `"_o"` (0) or
  `"_u"` (1); a group with a single value keeps its name. Other values
  give an error. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.atom_types` (copyright the PySCF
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

Docstring of `pyscf.gto.atom_types` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    symmetry inequivalent atoms

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$atom_types` for direct access to
the Python object.
