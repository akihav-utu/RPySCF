# Moment of inertia tensor (`pyscf.gto.inertia_moment`)

Computes the 3 x 3 moment of inertia tensor of the molecule with respect
to its center of mass. With the default masses (atomic mass units) and
coordinates (Bohr), the result is in amu Bohr^2. \[Reconstructed based
on pyscf source code, tested to work.\] R interface to the Python object
`pyscf.gto.inertia_moment`.

## Usage

``` r
gto_inertia_moment(mol, mass = NULL, coords = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mass:

  Atomic masses, one per atom, as a one-dimensional array, e.g.
  `array(c(16, 2, 2))` (a plain numeric vector is passed to Python as a
  list and gives an error); if NULL the masses from
  `mol$atom_mass_list()` (atomic mass units) are used. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- coords:

  Numeric matrix of atomic coordinates (one row per atom, x/y/z
  columns); if NULL, `mol$atom_coords()` (Bohr) is used. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gto.inertia_moment`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$inertia_moment` for direct access
to the Python object.
