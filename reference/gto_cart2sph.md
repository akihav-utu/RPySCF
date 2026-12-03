# Cartesian to real spherical transformation matrix (`pyscf.gto.cart2sph`)

Cartesian to real spherical transformation matrix R interface to the
Python object `pyscf.gto.cart2sph`.

## Usage

``` r
gto_cart2sph(l, c_tensor = NULL, normalized = NULL)
```

## Arguments

- l:

  Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).
  \[Reconstructed based on pyscf source code, tested to work.\]

- c_tensor:

  Numeric matrix with (l + 1)(l + 2)/2 columns, one per Cartesian
  component (in PySCF order, e.g. xx, xy, xz, yy, yz, zz for d). The
  result is `c_tensor %*% gto_cart2sph(l)`, i.e. the rows are
  transformed to the real spherical basis. `NULL` means the identity
  matrix (the plain transformation matrix). \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- normalized:

  How the Cartesian GTOs are normalized. 'sp' means the s and p
  functions are normalized (this is the convention used by libcint
  library). PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.cart2sph` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `l` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.cart2sph` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Cartesian to real spherical transformation matrix

    Kwargs:
        normalized :
            How the Cartesian GTOs are normalized.  'sp' means the s and p
            functions are normalized (this is the convention used by libcint
            library).

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$cart2sph` for direct access to the
Python object.
