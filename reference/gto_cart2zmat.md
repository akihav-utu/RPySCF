# Convert Cartesian coordinates to a Z-matrix (`pyscf.gto.cart2zmat`)

Converts Cartesian coordinates to a Z-matrix: `coord` is a matrix with
one row (x, y, z) per atom, and the result is a single string with one
line per atom and no atom symbols. The first line is `1`; the next lines
give, with 1-based atom numbers, the reference atom and distance, then
the reference atom and angle (degrees), then the reference atom and
dihedral angle (degrees). Distances are in the units of `coord`. Prefix
each line with an atom symbol to get a Z-matrix that
[`gto_from_zmatrix`](https://akihav-utu.github.io/RPySCF/reference/gto_from_zmatrix.md)
or the `atom` argument of
[`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)
accepts. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.gto.cart2zmat`.

## Usage

``` r
gto_cart2zmat(coord)
```

## Arguments

- coord:

  Numeric matrix of Cartesian coordinates, one row (x, y, z) per atom.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.cart2zmat` (copyright the PySCF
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

Docstring of `pyscf.gto.cart2zmat` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    > c <- rbind(c(0.0, 1.889726124565, 0.0), c(0.0, 0.0, -1.889726124565),
    +     c(1.889726124565, -1.889726124565, 0.0), c(1.889726124565, 0.0, 1.133835674739))
    > print(gto_cart2zmat(c))
    1
    1 2.67247631453057
    1 4.22555607338457 2 50.7684795164077
    1 2.90305235726773 2 79.3904651036893 3 6.20854462618583

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$cart2zmat` for direct access to the
Python object.
