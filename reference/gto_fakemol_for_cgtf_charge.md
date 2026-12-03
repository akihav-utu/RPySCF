# Constructs a "fake" Mole object that has \*\*a Gaussian charge distribution\*\* at the... (`pyscf.gto.fakemol_for_cgtf_charge`)

Constructs a "fake" Mole object that has \*\*a Gaussian charge
distribution\*\* at the specified coordinate (coord). The charge can be
given as a linear combination of Gaussians with exponents (expnt) and
contraction coefficients (contr_coeff). Note, every Gaussian within the
cgtf is normalized to 1: \int N \exp(-\mathrm{expnt}\\ r^2)\\ d^3r = 1 R
interface to the Python object `pyscf.gto.fakemol_for_cgtf_charge`.

## Usage

``` r
gto_fakemol_for_cgtf_charge(coord, expnt = 1e+16, contr_coeff = 1L)
```

## Arguments

- coord:

  Numeric matrix with exactly one row (x, y, z): position of the
  Gaussian charge distribution, in Bohr. A plain vector is not accepted.
  \[Taken from pyscf help prose\]

- expnt:

  float or ndarray. If an array is provided, it specifies exponents for
  multiple Gaussians. PySCF default: `1e+16`.

- contr_coeff:

  float or ndarray. The contraction coefficients. PySCF default: `1L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.fakemol_for_cgtf_charge`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `contr_coeff` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.fakemol_for_cgtf_charge` (PySCF 2.15.0), with
the Python names and calls in it written in R.


    Constructs a "fake" Mole object that has **a Gaussian charge distribution**
    at the specified coordinate (coord). The charge can be given as a linear
    combination of Gaussians with exponents (expnt) and contraction coefficients
    (contr_coeff). Note, every Gaussian within the cgtf is normalized to 1:
        \int N \exp(-\mathrm{expnt}\, r^2)\, d^3r = 1

    Args:
        coords : ndarray (3,)
            Cartesian coordinates of the charges.
        expnt : float or ndarray
            If an array is provided, it specifies exponents for multiple
            Gaussians
        contr_coeff : float or ndarray
            The contraction coefficients

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$fakemol_for_cgtf_charge` for direct
access to the Python object.
