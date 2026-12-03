# Cartesian to spinor transformation matrix for kappa (`pyscf.gto.cart2spinor_kappa`)

Cartesian to spinor transformation matrix for kappa R interface to the
Python object `pyscf.gto.cart2spinor_kappa`. The same Python object is
also available as `cart2j_kappa` (R: `gto_cart2j_kappa`).

## Usage

``` r
gto_cart2spinor_kappa(kappa, l = NULL, normalized = NULL)

gto_cart2j_kappa(kappa, l = NULL, normalized = NULL)
```

## Arguments

- kappa:

  Integer. Relativistic quantum number kappa of the spinor shell: 0 for
  both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2
  only, a positive value for j = l - 1/2 only. \[Reconstructed based on
  pyscf source code, tested to work.\]

- l:

  Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- normalized:

  How the Cartesian GTOs are normalized. 'sp' means the s and p
  functions are normalized (this is the convention used by libcint
  library). PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.cart2spinor_kappa` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `kappa`, `l` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.cart2spinor_kappa` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Cartesian to spinor transformation matrix for kappa

    Kwargs:
        normalized :
            How the Cartesian GTOs are normalized.  'sp' means the s and p
            functions are normalized (this is the convention used by libcint
            library).

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$cart2spinor_kappa` for direct
access to the Python object.
