# Spin of each GHF orbital when the GHF orbitals are converted from RHF/UHF orbitals (`pyscf.scf.get_ghf_orbspin`)

Spin of each GHF orbital when the GHF orbitals are converted from
RHF/UHF orbitals R interface to the Python object
`pyscf.scf.get_ghf_orbspin`.

## Usage

``` r
scf_get_ghf_orbspin(mo_energy, mo_occ, is_rhf = NULL)
```

## Arguments

- mo_energy:

  Orbital energies as a numeric array: for RHF/ROHF orbitals the 1-d
  array `mf$mo_energy` of
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)/[`scf_ROHF`](https://akihav-utu.github.io/RPySCF/reference/scf_ROHF.md),
  for UHF orbitals the 2-row matrix (alpha, beta) of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md)
  (a plain R vector is sent to Python as a 1-d array). For UHF the
  occupied and then the virtual orbitals of both spins are ordered by
  energy; the result gives the spin (0 alpha, 1 beta) of each GHF
  orbital. \[Reconstructed based on pyscf source code, tested to work.\]

- mo_occ:

  Occupation numbers, in the same form as `mo_energy` (`mf$mo_occ`).
  Occupied orbitals (occupation \> 0) come first in the result. For
  RHF/ROHF, each doubly occupied orbital gives an alpha-beta pair, each
  singly occupied one an alpha orbital whose beta partner is placed
  first among the virtual orbitals, and each virtual orbital an
  alpha-beta pair. \[Reconstructed based on pyscf source code, tested to
  work.\]

- is_rhf:

  Logical. `TRUE` if `mo_energy` and `mo_occ` are RHF/ROHF quantities
  (one set of orbitals for both spins), `FALSE` for UHF quantities
  (alpha and beta sets). With `NULL` this is decided from `mo_energy`: a
  1-d array means RHF/ROHF. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.get_ghf_orbspin` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.scf.get_ghf_orbspin` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Spin of each GHF orbital when the GHF orbitals are converted from
    RHF/UHF orbitals

    For RHF orbitals, the orbspin corresponds to first occupied orbitals then
    unoccupied orbitals.  In the occupied orbital space, if degenerated, first
    alpha then beta, last the (open-shell) singly occupied (alpha) orbitals. In
    the unoccupied orbital space, first the (open-shell) unoccupied (beta)
    orbitals if applicable, then alpha and beta orbitals

    For UHF orbitals, the orbspin corresponds to first occupied orbitals then
    unoccupied orbitals.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$get_ghf_orbspin` for direct access
to the Python object.
