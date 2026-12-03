# NWChem (`pyscf.dft.nwchem_prune`)

NWChem R interface to the Python object `pyscf.dft.nwchem_prune`.

## Usage

``` r
dft_nwchem_prune(nuc, rads, n_ang, radii = NULL)
```

## Arguments

- nuc:

  int. Nuclear charge.

- rads:

  1D array. Grid coordinates on radical axis.

- n_ang:

  int. Max number of grids over angular part.

- radii:

  1D array. radii (in Bohr) for atoms in periodic table. PySCF default:
  `array([3.77945036, 0.66140414, 2.64561657, 2.74010288, 1....`.

## Value

A list has the same length as rads. The list element is the number of
grids over angular part for each radial grid.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.nwchem_prune` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `nuc`, `n_ang` are sent as Python `int`. R matrices
are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.nwchem_prune` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    NWChem

    Args:
        nuc : int
            Nuclear charge.

        rads : 1D array
            Grid coordinates on radical axis.

        n_ang : int
            Max number of grids over angular part.

    Kwargs:
        radii : 1D array
            radii (in Bohr) for atoms in periodic table

    Returns:
        A list has the same length as rads. The list element is the number of
        grids over angular part for each radial grid.

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers;
`pyscf_import("dft")$nwchem_prune` for direct access to the Python
object.
