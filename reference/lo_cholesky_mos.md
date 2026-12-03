# Calculates localized orbitals through a pivoted Cholesky factorization of the density... (`pyscf.lo.cholesky_mos`)

Calculates localized orbitals through a pivoted Cholesky factorization
of the density matrix. R interface to the Python object
`pyscf.lo.cholesky_mos`.

## Usage

``` r
lo_cholesky_mos(mo_coeff)
```

## Arguments

- mo_coeff:

  block of MO coefficients to be localized

## Value

the localized MOs

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.cholesky_mos` (copyright the PySCF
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

Docstring of `pyscf.lo.cholesky_mos` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Calculates localized orbitals through a pivoted Cholesky factorization
    of the density matrix.

    Args:
        mo_coeff: block of MO coefficients to be localized

    Returns:
        the localized MOs

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$cholesky_mos`
for direct access to the Python object.
