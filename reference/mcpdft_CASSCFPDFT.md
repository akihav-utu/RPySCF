# Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on... (`pyscf.mcpdft.CASSCFPDFT`)

Creates a multiconfiguration pair-density functional theory (MC-PDFT)
object based on a CASSCF wave function (same as `mcpdft_CASSCF`). The
returned object combines
[`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md)
with the chosen on-top functional; run it with `$kernel()` or `$run()`.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcpdft.CASSCFPDFT`. The same
Python object is also available as `CASSCF` (R: `mcpdft_CASSCF`).

## Usage

``` r
mcpdft_CASSCFPDFT(
  mc_or_mf_or_mol,
  ot,
  ncas,
  nelecas,
  ncore = NULL,
  frozen = NULL,
  ...
)

mcpdft_CASSCF(
  mc_or_mf_or_mol,
  ot,
  ncas,
  nelecas,
  ncore = NULL,
  frozen = NULL,
  ...
)
```

## Arguments

- mc_or_mf_or_mol:

  A CASCI/CASSCF object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md)),
  an SCF object (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md))
  or a PySCF `Mole` object (e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)).
  When a CASCI/CASSCF object is given, its SCF object is used and its
  `mo_coeff`, `ci`, `converged`, `verbose` and `stdout` are copied to
  the new object. Periodic (`Cell`) systems are not supported.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ot:

  On-top pair-density functional: a character string consisting of the
  prefix `"t"` (translated) or `"ft"` (fully translated) and a Kohn-Sham
  functional name, e.g. `"tPBE"`, or an on-top functional object. A
  hybrid Kohn-Sham part can be built with
  [`mcpdft_hyb`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_hyb.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- ncas:

  Integer. Number of active-space orbitals. \[Reconstructed based on
  pyscf source code, tested to work.\]

- nelecas:

  Number of active electrons: an integer total (split into alpha and
  beta electrons according to `mol$spin`) or a length-2 integer vector
  `c(nalpha, nbeta)`. \[Reconstructed based on pyscf source code, tested
  to work.\]

- ncore:

  Integer. Number of doubly occupied (inactive) core orbitals. If
  `NULL`, it is computed as (number of electrons - number of active
  electrons) / 2. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- frozen:

  Orbitals excluded from the orbital optimization: an integer n freezes
  the lowest n orbitals; an integer vector of length \> 1 or a list
  gives the 0-based indices of the frozen orbitals (give a single index
  i as `list(i)`, because a single number is read as n). `NULL` freezes
  nothing. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcpdft.CASSCFPDFT`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `ncas`, `nelecas`, `ncore`, `frozen` are sent as
Python `int`. R matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcpdft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcpdft.md)
for an overview of all `mcpdft` wrappers;
`pyscf_import("mcpdft")$CASSCFPDFT` for direct access to the Python
object.
