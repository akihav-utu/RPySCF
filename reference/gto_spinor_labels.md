# Labels of spinor GTO functions (`pyscf.gto.spinor_labels`)

Labels of spinor GTO functions R interface to the Python object
`pyscf.gto.spinor_labels`.

## Usage

``` r
gto_spinor_labels(mol, fmt = TRUE, base = 0L)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- fmt:

  `TRUE`: character vector of formatted labels such as
  `"0 H 1s1/2,-1/2"`; a character string: a `sprintf`-style format
  applied to the four fields of each label (atom index, atom symbol,
  shell such as `"2p3/2"`, and m_j such as `"-3/2"`), e.g.
  `"%d %s %s %s"`; `FALSE`: a list with these four fields for each
  spinor. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `TRUE`.

- base:

  Integer added to the 0-based atom index in each label: `0L` gives
  0-based atom numbers (as elsewhere in PySCF and RPySCF), `1L` gives
  1-based numbers. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `0L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.spinor_labels` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `base` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.spinor_labels` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Labels of spinor GTO functions

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$spinor_labels` for direct access to
the Python object.
