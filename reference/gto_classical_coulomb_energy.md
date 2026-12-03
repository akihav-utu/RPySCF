# Compute nuclear repulsion energy (AU) or static Coulomb energy (`pyscf.gto.classical_coulomb_energy`)

Compute nuclear repulsion energy (AU) or static Coulomb energy R
interface to the Python object `pyscf.gto.classical_coulomb_energy`. The
same Python object is also available as `energy_nuc` (R:
`gto_energy_nuc`).

## Usage

``` r
gto_classical_coulomb_energy(mol, charges = NULL, coords = NULL)

gto_energy_nuc(mol, charges = NULL, coords = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- charges:

  Numeric vector of point charges, one per atom (or per row of
  `coords`). `NULL` uses `mol$atom_charges()` (nuclear charges, reduced
  by ECP core electrons). The result is the sum over pairs of q_i q_j /
  r_ij in Hartree (0 for a molecule with a single atom). \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- coords:

  Numeric matrix of positions in Bohr, one row (x, y, z) per charge.
  `NULL` uses the atom coordinates `mol$atom_coords()`. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

float

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.classical_coulomb_energy`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.classical_coulomb_energy` (PySCF 2.15.0), with
the Python names and calls in it written in R.


    Compute nuclear repulsion energy (AU) or static Coulomb energy

    Returns
        float

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$classical_coulomb_energy` for
direct access to the Python object.
