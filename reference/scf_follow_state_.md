# Follow an electronic state by maximum overlap with given orbitals (`pyscf.scf.follow_state_`)

Modifies the SCF object `mf` in place so that in each iteration the
occupied orbitals are those with the largest overlap with the occupied
orbitals of the previous iteration (instead of the aufbau principle),
and returns `mf`. The occupation number is 2 for `mol$nelectron %/% 2`
orbitals, i.e. it is meant for restricted closed-shell calculations.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.scf.follow_state_`. The same
Python object is also available as `follow_state` (R:
`scf_follow_state`).

## Usage

``` r
scf_follow_state_(mf, occorb = NULL)

scf_follow_state(mf, occorb = NULL)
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

- occorb:

  Matrix of reference occupied orbital coefficients (AOs in rows) for
  the first SCF iteration. If NULL, the first iteration uses the default
  occupation of `mf`, and later iterations follow the occupied orbitals
  of the previous iteration. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.scf.follow_state_`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$follow_state_` for direct access to
the Python object.
