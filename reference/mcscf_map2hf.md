# The overlap between the CASSCF optimized orbitals and the canonical HF orbitals (`pyscf.mcscf.map2hf`)

The overlap between the CASSCF optimized orbitals and the canonical HF
orbitals. R interface to the Python object `pyscf.mcscf.map2hf`.

## Usage

``` r
mcscf_map2hf(casscf, mf_mo = NULL, base = 1L, tol = 0.4)
```

## Arguments

- casscf:

  A CASSCF or CASCI object after a calculation; its `mo_coeff` is
  compared with `mf_mo`. Returns an integer matrix of 0-based index
  pairs (CAS orbital, reference orbital) whose overlap exceeds `tol` in
  absolute value. \[Reconstructed based on pyscf source code, tested to
  work.\]

- mf_mo:

  Reference orbital coefficient matrix (AOs in rows) to compare with;
  `NULL` uses the orbitals of the SCF object of `casscf`
  (`` casscf$`_scf`$mo_coeff ``). \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- base:

  Integer, 0 or 1: index origin of the orbital pairs written to the log
  (at `verbose` 4 or higher); the returned matrix is always 0-based.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `1L`.

- tol:

  PySCF default: `0.4`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.map2hf` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `base` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.map2hf` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    The overlap between the CASSCF optimized orbitals and the canonical HF orbitals.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers; `pyscf_import("mcscf")$map2hf`
for direct access to the Python object.
