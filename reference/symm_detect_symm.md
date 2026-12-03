# Detect the point group symmetry for given molecule (`pyscf.symm.detect_symm`)

Detect the point group symmetry for given molecule. R interface to the
Python object `pyscf.symm.detect_symm`.

## Usage

``` r
symm_detect_symm(atoms, basis = NULL, verbose = 2L)
```

## Arguments

- atoms:

  List of atoms in PySCF internal format, one `list(symbol, c(x, y, z))`
  per atom (e.g. `` mol$`_atom` ``, Bohr). The result is
  `list(group name, charge center, axes)`, the axes as a 3 x 3 matrix
  with one row each for the new x, y and z axis. \[Reconstructed based
  on pyscf source code, tested to work.\]

- basis:

  Named list mapping element symbols or atom labels to basis sets (e.g.
  `` mol$`_basis` ``). Atoms with different labels (such as `"H"` and
  `"H1"`) count as equivalent only when they have the same basis;
  without `basis` differently labelled atoms are not equivalent.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- verbose:

  Integer print level of the PySCF logger (0 = quiet, ..., 9 = most
  output); at 5 (debug) or higher the geometry tolerance, principal
  moments and highest rotation axis are printed. The result does not
  depend on it. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `2L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.detect_symm` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `verbose` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.symm.detect_symm` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Detect the point group symmetry for given molecule.

    Return group name, charge center, and nex_axis (three rows for x,y,z)

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$detect_symm` for direct access to the Python
object.
