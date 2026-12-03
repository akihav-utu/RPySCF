# A list of mass for all atoms in the molecule (`pyscf.gto.atom_mass_list`)

A list of mass for all atoms in the molecule R interface to the Python
object `pyscf.gto.atom_mass_list`.

## Usage

``` r
gto_atom_mass_list(mol, isotope_avg = FALSE, mass_table = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- isotope_avg:

  boolean. Whether to use the isotope average mass as the atomic mass.
  PySCF default: `FALSE`.

- mass_table:

  Numeric vector of atomic masses (amu) indexed by nuclear charge: the
  value at R position Z + 1 (0-based PySCF index Z) is used for an atom
  with charge Z. It replaces the table of main-isotope (or, with
  `isotope_avg = TRUE`, isotope-averaged) masses; masses given in
  `mol$nucprop` still take precedence. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.atom_mass_list` (copyright the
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

Docstring of `pyscf.gto.atom_mass_list` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    A list of mass for all atoms in the molecule

    Kwargs:
        isotope_avg : boolean
            Whether to use the isotope average mass as the atomic mass

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$atom_mass_list` for direct access
to the Python object.
