# rotate angle theta along vec new(x,y,z) = R \* old(x,y,z) (`pyscf.symm.rotation_mat`)

rotate angle theta along vec new(x,y,z) = R \* old(x,y,z) R interface to
the Python object `pyscf.symm.rotation_mat`.

## Usage

``` r
symm_rotation_mat(vec, theta)
```

## Arguments

- vec:

  Numeric vector of length 3, the rotation axis (normalized internally).
  \[Taken from pyscf help prose\]

- theta:

  Rotation angle in radians. \[Taken from pyscf help prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.rotation_mat` (copyright the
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

Docstring of `pyscf.symm.rotation_mat` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    rotate angle theta along vec
    new(x,y,z) = R * old(x,y,z)

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$rotation_mat` for direct access to the Python
object.
