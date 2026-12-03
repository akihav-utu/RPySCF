# For UHF, allowing the Sz value being changed during SCF iteration (`pyscf.scf.float_occ_`)

For UHF, allowing the Sz value being changed during SCF iteration.
Determine occupation of alpha and beta electrons based on energy
spectrum R interface to the Python object `pyscf.scf.float_occ_`. The
same Python object is also available as `dynamic_sz_`, `float_occ` (R:
`scf_dynamic_sz_`, `scf_float_occ`).

## Usage

``` r
scf_float_occ_(mf)

scf_dynamic_sz_(mf)

scf_float_occ(mf)
```

## Arguments

- mf:

  An unrestricted SCF object (e.g. from
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md));
  modified in place. \[Reconstructed based on pyscf source code, tested
  to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.float_occ_` (copyright the PySCF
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

Docstring of `pyscf.scf.float_occ_` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    For UHF, allowing the Sz value being changed during SCF iteration.
    Determine occupation of alpha and beta electrons based on energy spectrum

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$float_occ_` for direct access to
the Python object.
