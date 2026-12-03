# Convert a Z-matrix to Cartesian coordinates (`pyscf.gto.from_zmatrix`)

Converts a Z-matrix string to Cartesian coordinates: returns a list with
one `list(symbol, c(x, y, z))` per atom. Each line (lines separated by
newlines or `;`) has an atom symbol followed by up to three pairs of
(1-based reference atom, value): distance, angle (degrees) and dihedral
angle (degrees). The first atom is put at the origin, the second on the
x axis and the third in the xz plane; coordinates are in the units of
the distances.
[`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md) also
accepts a Z-matrix directly as `atom`. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.gto.from_zmatrix`. The same Python object is also available as
`zmat`, `zmat2cart` (R: `gto_zmat`, `gto_zmat2cart`).

## Usage

``` r
gto_from_zmatrix(atomstr)

gto_zmat(atomstr)

gto_zmat2cart(atomstr)
```

## Arguments

- atomstr:

  Character. A Z-matrix, one atom per line (or separated by `;`):
  symbol, then (atom, distance), (atom, angle) and (atom, dihedral) with
  1-based atom numbers; angles in degrees. \[Reconstructed based on
  pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.from_zmatrix` (copyright the PySCF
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

Docstring of `pyscf.gto.from_zmatrix` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    > a <- "H
    + H 1 2.67247631453057
    + H 1 4.22555607338457 2 50.7684795164077
    + H 1 2.90305235726773 2 79.3904651036893 3 6.20854462618583"
    > for (x in gto_zmat2cart(a)) {
    +   print(x)
    + }
    ['H', array([ 0.,  0.,  0.])]
    ['H', array([ 2.67247631,  0.        ,  0.        ])]
    ['H', array([ 2.67247631,  0.        ,  3.27310166])]
    ['H', array([ 0.53449526,  0.30859098,  2.83668811])]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$from_zmatrix` for direct access to
the Python object.
