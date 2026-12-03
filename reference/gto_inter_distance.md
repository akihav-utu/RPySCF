# Inter-particle distance array (`pyscf.gto.inter_distance`)

Inter-particle distance array R interface to the Python object
`pyscf.gto.inter_distance`.

## Usage

``` r
gto_inter_distance(mol, coords = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- coords:

  Numeric matrix of Cartesian coordinates, one row (x, y, z) per point.
  `NULL` uses the atom coordinates of `mol` in Bohr
  (`mol$atom_coords()`). The distances are in the unit of the
  coordinates. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.inter_distance` (copyright the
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

Docstring of `pyscf.gto.inter_distance` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Inter-particle distance array

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$inter_distance` for direct access
to the Python object.

## Examples

``` r
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
gto_inter_distance(mol)  # bohr
#>          [,1]     [,2]
#> [1,] 0.000000 1.398397
#> [2,] 1.398397 0.000000
```
