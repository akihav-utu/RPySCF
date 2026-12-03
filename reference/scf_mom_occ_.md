# Use the initial maximum overlap method (IMOM) to determine orbital occupations (`pyscf.scf.mom_occ_`)

Use the initial maximum overlap method (IMOM) to determine orbital
occupations. R interface to the Python object `pyscf.scf.mom_occ_`. The
same Python object is also available as `mom_occ` (R: `scf_mom_occ`).

## Usage

``` r
scf_mom_occ_(mf, occorb, setocc)

scf_mom_occ(mf, occorb, setocc)
```

## Arguments

- mf:

  An unrestricted, restricted open-shell or general SCF object (e.g.
  from
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md));
  modified in place. \[Reconstructed based on pyscf source code, tested
  to work.\]

- occorb:

  Orbital coefficients of the reference (initial) orbitals: for UHF a
  list or array of the alpha and beta coefficient matrices, for ROHF one
  matrix. \[Reconstructed based on pyscf source code, tested to work.\]

- setocc:

  Occupation numbers of the reference orbitals: for UHF and ROHF a
  matrix with two rows (alpha, beta) of 0/1 values, such as `mf$mo_occ`
  of a UHF calculation (a list of two vectors is not accepted); for GHF
  one vector. \[Reconstructed based on pyscf source code, tested to
  work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.mom_occ_` (copyright the PySCF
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

Docstring of `pyscf.scf.mom_occ_` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Use the initial maximum overlap method (IMOM) to determine orbital occupations.

    At each iteration, select orbitals with the largest overlap with the initial
    occupied orbitals specified by occorb and setocc.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$mom_occ_` for direct access to the
Python object.
