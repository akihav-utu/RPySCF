# Direct random-phase approximation (dRPA, Casida equation) (`pyscf.tddft.dRPA`)

Creates a direct-RPA excited-state object for a Kohn-Sham object: TDDFT
on a copy of the SCF object with the exchange-correlation functional set
to `""` (no XC kernel); ROKS is first converted to UKS, HF objects give
an error. Run it with `$kernel()`. \[Reconstructed based on pyscf source
code, tested to work.\] R interface to the Python object
`pyscf.tddft.dRPA`.

## Usage

``` r
tddft_dRPA(mf, frozen = NULL)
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

- frozen:

  Frozen orbitals, passed on to the excited-state object: an integer `n`
  freezes the `n` lowest orbitals; an integer vector gives the 0-based
  indices of the frozen orbitals (for an unrestricted reference also a
  list of two vectors, alpha and beta). `NULL` keeps all orbitals
  active. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.tddft.dRPA`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `frozen` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## See also

[`pyscf.tddft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tddft.md)
for an overview of all `tddft` wrappers; `pyscf_import("tddft")$dRPA`
for direct access to the Python object.
