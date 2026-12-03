# Density-fitting (resolution of the identity) approximation for an SCF object (`pyscf.scf.density_fit`)

Returns a copy of the SCF object `mf` whose Coulomb (J) and exchange (K)
matrices are computed with density-fitting integrals; same as
`mf$density_fit()`. Run the returned object with `$kernel()`. \[Taken
from pyscf help prose\] R interface to the Python object
`pyscf.scf.density_fit`.

## Usage

``` r
scf_density_fit(mf, auxbasis = NULL, with_df = NULL, only_dfj = FALSE)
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

- auxbasis:

  Auxiliary basis set, in the same format as `mol$basis` (a basis name
  such as `"weigend"` or a named list). If NULL, a suitable auxiliary
  basis is chosen from the AO basis (and, for DFT, the functional).
  \[Taken from pyscf help prose\]. PySCF default: `NULL`.

- with_df:

  An existing density-fitting object to use for the integrals; if NULL,
  a new one is created for `mf$mol` with `auxbasis`. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- only_dfj:

  Logical. If TRUE, density fitting is used for the Coulomb (J) matrix
  only and the exchange (K) matrix is computed without approximation
  (like RIJONX in ORCA). \[Taken from pyscf help prose\]. PySCF default:
  `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.scf.density_fit`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$density_fit` for direct access to
the Python object.
