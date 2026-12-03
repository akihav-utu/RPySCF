# Construct a fake Mole object representing charges located at the given coordinates (`pyscf.gto.fakemol_for_charges`)

Construct a fake Mole object representing charges located at the given
coordinates. R interface to the Python object
`pyscf.gto.fakemol_for_charges`.

## Usage

``` r
gto_fakemol_for_charges(coords, expnt = 1e+16)
```

## Arguments

- coords:

  ndarray (N, 3). Cartesian coordinates of the charges.

- expnt:

  float or ndarray. If a scalar is given, the same exponent is used for
  all charges. If an array is provided, it specifies exponents for each
  charge. PySCF default: `1e+16`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.fakemol_for_charges` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.fakemol_for_charges` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Construct a fake Mole object representing charges located at the given
    coordinates.

    Each charge is modeled as an s-type Gaussian with exponent (expnt) centered
    at the corresponding coordinate. The s-type Gaussian functions in the Mole
    object are normalized to 1:
        \int N \exp(-\mathrm{expnt}\, r^2)\, d^3r = 1

    Args:
        coords : ndarray (N, 3)
            Cartesian coordinates of the charges.
        expnt : float or ndarray
            If a scalar is given, the same exponent is used for all charges.
            If an array is provided, it specifies exponents for each charge.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$fakemol_for_charges` for direct
access to the Python object.
