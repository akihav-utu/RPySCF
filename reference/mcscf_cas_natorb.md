# Natural orbitals in CAS space (`pyscf.mcscf.cas_natorb`)

Natural orbitals in CAS space R interface to the Python object
`pyscf.mcscf.cas_natorb`.

## Usage

``` r
mcscf_cas_natorb(casscf, mo_coeff = NULL, ci = NULL, sort = FALSE)
```

## Arguments

- casscf:

  A CASSCF or CASCI object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md))
  with spin-restricted orbitals (one `mo_coeff` matrix); its active
  orbitals are turned into natural orbitals. Returns a list: orbitals,
  CI vector in the new orbitals and orbital occupations. A UHF-based
  object
  ([`mcscf_UCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASSCF.md))
  raises an error. \[Reconstructed based on pyscf source code, tested to
  work.\]

- mo_coeff:

  Orbital coefficient matrix (AOs in rows) whose active columns are
  rotated to natural orbitals; `NULL` uses `casscf$mo_coeff`. A list of
  two matrices (alpha, beta) raises an error. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ci:

  Active-space CI vector belonging to `mo_coeff`, from which the active
  one-particle density matrix is built; it is returned transformed to
  the natural orbitals. `NULL` uses `casscf$ci`. \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- sort:

  Logical. If `TRUE`, the active natural orbitals are ordered by
  decreasing occupation across all irreps; if `FALSE`, for a molecule
  with symmetry they are grouped by irrep (decreasing occupation within
  each irrep). \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.cas_natorb` (copyright the PySCF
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

Docstring of `pyscf.mcscf.cas_natorb` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Natural orbitals in CAS space

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$cas_natorb` for direct access to the Python
object.
