# Generalized Fock matrix in AO representation (`pyscf.mcscf.get_fock`)

Generalized Fock matrix in AO representation R interface to the Python
object `pyscf.mcscf.get_fock`.

## Usage

``` r
mcscf_get_fock(casscf, mo_coeff = NULL, ci = NULL)
```

## Arguments

- casscf:

  A CASSCF or CASCI object with spin-restricted orbitals (one `mo_coeff`
  matrix); the generalized Fock matrix in the AO basis is built from its
  core and active density. A UHF-based object
  ([`mcscf_UCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASSCF.md))
  raises an error. \[Reconstructed based on pyscf source code, tested to
  work.\]

- mo_coeff:

  Orbital coefficient matrix (AOs in rows); `NULL` uses
  `casscf$mo_coeff`. A list of two matrices (alpha, beta) raises an
  error. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

- ci:

  Active-space CI vector used for the active density; `NULL` uses
  `casscf$ci`. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.get_fock` (copyright the PySCF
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

Docstring of `pyscf.mcscf.get_fock` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Generalized Fock matrix in AO representation

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$get_fock` for direct access to the Python object.
