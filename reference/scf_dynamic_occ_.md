# Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO (`pyscf.scf.dynamic_occ_`)

Dynamically adjust the occupancy to avoid degeneracy between HOMO and
LUMO R interface to the Python object `pyscf.scf.dynamic_occ_`. The same
Python object is also available as `dynamic_occ` (R: `scf_dynamic_occ`).

## Usage

``` r
scf_dynamic_occ_(mf, tol = 0.001)

scf_dynamic_occ(mf, tol = 0.001)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and
  [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md)
  need a Hartree-Fock object (an error for a Kohn-Sham one; convert it
  with `mf$to_hf()`). \[Reconstructed based on pyscf source code, tested
  to work.\]

- tol:

  PySCF default: `0.001`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.dynamic_occ_` (copyright the PySCF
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

Docstring of `pyscf.scf.dynamic_occ_` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Dynamically adjust the occupancy to avoid degeneracy between HOMO and LUMO

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$dynamic_occ_` for direct access to
the Python object.
