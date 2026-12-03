# Fractional occupations by Fermi or Gaussian smearing (`pyscf.scf.smearing`)

Fermi-Dirac or Gaussian smearing R interface to the Python object
`pyscf.scf.smearing`.

## Usage

``` r
scf_smearing(mf, sigma = NULL, method = "fermi", mu0 = NULL, fix_spin = FALSE)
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

- sigma:

  Smearing width (electronic temperature) in Hartree, e.g. 0.01. `NULL`
  or 0 means no smearing (integer occupations). \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- method:

  Character. `"fermi"` for Fermi-Dirac smearing; any other value (e.g.
  `"gaussian"`) gives Gaussian smearing. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `"fermi"`.

- mu0:

  Chemical potential (Fermi level) in Hartree. `NULL` (default): mu is
  optimized so that the occupations sum to the number of electrons. A
  value fixes mu instead (one value, or two values for alpha and beta
  with `fix_spin = TRUE`). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- fix_spin:

  Logical. For UHF/UKS: `TRUE` keeps the numbers of alpha and beta
  electrons fixed, with separate Fermi levels; `FALSE` uses one common
  Fermi level. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.smearing` (copyright the PySCF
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

Docstring of `pyscf.scf.smearing` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Fermi-Dirac or Gaussian smearing

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$smearing` for direct access to the
Python object.
