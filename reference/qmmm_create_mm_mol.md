# Create an MM object based on the given coordinates and charges of MM particles (`pyscf.qmmm.create_mm_mol`)

Create an MM object based on the given coordinates and charges of MM
particles. R interface to the Python object `pyscf.qmmm.create_mm_mol`.

## Usage

``` r
qmmm_create_mm_mol(
  atoms_or_coords,
  charges = NULL,
  radii = NULL,
  unit = "Angstrom"
)
```

## Arguments

- atoms_or_coords:

  array-like. Cartesian coordinates of MM atoms, in the form of a 2D
  array: \[(x1, y1, z1), (x2, y2, z2), ...\]

- charges:

  1D array. The charges of MM atoms. PySCF default: `NULL`.

- radii:

  1D array. The Gaussian charge distribution radii of MM atoms. PySCF
  default: `NULL`.

- unit:

  string. The unit of the input. Default is 'Angstrom'. PySCF default:
  `"Angstrom"`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.qmmm.create_mm_mol` (copyright the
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

Docstring of `pyscf.qmmm.create_mm_mol` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Create an MM object based on the given coordinates and charges of MM
    particles.

    Args:
        atoms_or_coords : array-like
            Cartesian coordinates of MM atoms, in the form of a 2D array:
            [(x1, y1, z1), (x2, y2, z2), ...]

    Kwargs:
        charges : 1D array
            The charges of MM atoms.
        radii : 1D array
            The Gaussian charge distribution radii of MM atoms.
        unit : string
            The unit of the input. Default is 'Angstrom'.

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers;
`pyscf_import("qmmm")$create_mm_mol` for direct access to the Python
object.
