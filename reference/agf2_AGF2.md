# Restricted AGF2 with canonical HF reference (`pyscf.agf2.AGF2`)

Restricted AGF2 with canonical HF reference R interface to the Python
object `pyscf.agf2.AGF2`.

## Usage

``` r
agf2_AGF2(
  mf,
  nmom = NULL,
  frozen = NULL,
  mo_energy = NULL,
  mo_coeff = NULL,
  mo_occ = NULL,
  ...
)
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

- nmom:

  Two-element list `list(n_gf, n_se)`: the numbers of moments of the
  Green's function and of the self-energy conserved when the auxiliary
  space is compressed (integers; `NULL` means no compression at that
  step). `list(NULL, 0L)`, or any value with second element 0 and first
  element not 0, gives the standard AGF2 method. Other values use a
  slower general implementation with different results, and cannot be
  combined with a density-fitted `mf` (error). \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `list(NULL, 0L)`.

- frozen:

  Orbitals excluded from the self-energy: `NULL` or 0 for none, an
  integer n for the first n orbitals, or an integer vector or list of
  0-based orbital indices (a single integer is read as a count, so give
  one index as `list(0L)`). For a UHF or ROHF `mf` the indices apply to
  alpha and beta orbitals alike, or a list of two index lists sets them
  separately. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- mo_energy:

  Orbital energies (Hartree) used instead of `mf$mo_energy`: a 1-d array
  for an RHF `mf`, a 2-row matrix like `mf$mo_energy` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md)
  for a UHF `mf`. They are the poles of the initial (Hartree-Fock)
  Green's function and enter the initial MP2 energy `e_init`.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- mo_coeff:

  Orbital coefficients used instead of `mf$mo_coeff`: a matrix (AOs in
  rows) for an RHF `mf`, a list of two matrices or a 3-d array like
  `mf$mo_coeff` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md)
  for a UHF `mf`. The two-electron integrals and the initial Fock matrix
  are transformed into these orbitals; they set the starting point and
  the initial MP2 energy `e_init`, but the converged AGF2 energy does
  not change when the orbitals are rotated, because the Fock matrix is
  rebuilt self-consistently. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  Occupation numbers used instead of `mf$mo_occ`: a 1-d array for an RHF
  `mf` (e.g. `c(2, 2, 0)`), a 2-row matrix like `mf$mo_occ` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md)
  for a UHF `mf`. The number of positive entries is the number of
  occupied orbitals (the first columns of `mo_coeff`); with `mo_coeff`
  it gives the density of the initial Fock matrix, which the
  self-consistent iterations then rebuild. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.agf2.ragf2.RAGF2` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.agf2.AGF2` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `nmom`, `frozen`, `mo_energy`,
`mo_coeff`, `mo_occ` and then sets the attributes given in `...`, the
same as
`pyscf_import("agf2")$AGF2(mf, nmom, frozen, mo_energy, mo_coeff, mo_occ)$set(...)`.
Whole numbers given for `frozen` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.agf2.ragf2.RAGF2` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$density_fit`,
`$dump_chk`, `$dump_flags`, `$energy_nuc`, `$get_ea`, `$get_ip`,
`$update`, `$update_from_chk`, `$update_from_chk_` reconstructed from
the PySCF source code and tested to work; of `$energy_mp2` taken from
the PySCF help prose of the function the method calls.)

- `$ao2mo(mo_coeff = NULL)`:

  Get the electronic repulsion integrals in MO basis

- `$build_gf(eri = NULL, gf = NULL, se = NULL)`:

  Builds the auxiliaries of the Green's function by solving the Dyson
  equation

- `$build_se(eri = NULL, gf = NULL, os_factor = NULL, ss_factor = NULL, se_prev = NULL)`:

  Builds the auxiliaries of the self-energy

- `$build_se_part(eri, gf_occ, gf_vir, os_factor = 1.0, ss_factor = 1.0)`:

  Builds either the auxiliaries of the occupied self-energy, or virtual
  if `gf_occ` and `gf_vir` are swapped

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Returns a new density-fitted version of this method (for example a
  DF-MP2 object for MP2) built on the same mean-field object, with
  auxiliary basis `auxbasis` or a default one; the original object is
  not changed.

- `$dump_chk(chkfile = NULL, key = "agf2", gf = NULL, se = NULL, frozen = NULL, nmom = NULL, mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)`:

  Saves the Green's function, the self-energy and the orbital data under
  the key `key` (default `"agf2"`) in the HDF5 file `chkfile` (default:
  the `chkfile` of the object) and returns the object; nothing is
  written when no file is set.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$eaagf2(nroots = 5L)`:

  Find the (N+1)-electron charged excitations, corresponding to the
  smallest `nroots` poles of the virtual Green's function

- `$energy_1body(eri, gf)`:

  Calculates the one-body energy according to the RHF form

- `$energy_2body(gf, se)`:

  Calculates the two-body energy using analytically integrated
  Galitskii-Migdal formula

- `$energy_mp2(mo_energy = NULL, se = NULL)`:

  Calculates the two-body energy using analytically integrated
  Galitskii-Migdal formula for an MP2 self-energy

- `$energy_nuc()`:

  Returns the nuclear repulsion energy of the molecule in Hartree as a
  single number.

- `$fock_loop(eri, gf, se)`:

  Self-consistent loop for the density matrix via the HF self-
  consistent field

- `$get_ea(gf, nroots = 5L)`:

  Returns a list of the lowest `nroots` electron affinities (virtual
  pole energies) of the Green's function `gf` (e.g. `$gf` after
  `$kernel()`) and the list of their coupling vectors over the MOs.

- `$get_fock(eri = NULL, gf = NULL, rdm1 = NULL)`:

  Computes the physical space Fock matrix in MO basis

- `$get_ip(gf, nroots = 5L)`:

  Returns a list of the lowest `nroots` ionization potentials (negated
  occupied pole energies, ascending) of the Green's function `gf` (e.g.
  `$gf` after `$kernel()`) and the list of their coupling vectors over
  the MOs.

- `$get_jk(eri, rdm1, with_j = TRUE, with_k = TRUE)`:

  Get the J/K matrices

- `$init_gf(frozen = FALSE)`:

  Builds the Hartree-Fock Green's function

- `$ipagf2(nroots = 5L)`:

  Find the (N-1)-electron charged excitations, corresponding to the
  largest `nroots` poles of the occupied Green's function

- `$kernel(eri = NULL, gf = NULL, se = NULL, dump_chk = TRUE)`:

  Kernel function is the main driver of a method

- `$make_rdm1(gf = NULL)`:

  Computes the one-body reduced density matrix in MO basis

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$run_diis(se, diis = NULL)`:

  Runs the direct inversion of the iterative subspace for the
  self-energy

- `$update(chkfile = NULL, key = "agf2")`:

  Intended to load the AGF2 results saved in `chkfile` (default
  `$chkfile`) into the object and return it; in PySCF 2.15.0 it always
  fails with a TypeError (the checkpoint loader is called with an extra
  argument).

- `$update_from_chk(chkfile = NULL, key = "agf2")`:

  Intended to load the AGF2 results saved in `chkfile` (default
  `$chkfile`) into the object and return it; in PySCF 2.15.0 it always
  fails with a TypeError (the checkpoint loader is called with an extra
  argument).

- `$update_from_chk_(chkfile = NULL, key = "agf2")`:

  Intended to load the AGF2 results saved in `chkfile` (default
  `$chkfile`) into the object and return it; in PySCF 2.15.0 it always
  fails with a TypeError (the checkpoint loader is called with an extra
  argument).

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `verbose`:

  int. Print level. Default value equals to `Mole$verbose`. (Installed
  default: `0`.)

- `max_memory`:

  float or int. Allowed memory in MB. Default value equals to
  `Mole$max_memory`. (Installed default: `4000`.)

- `incore_complete`:

  bool. Avoid all I/O. Default is FALSE. (Installed default: `FALSE`.)

- `conv_tol`:

  float. Convergence threshold for AGF2 energy. Default value is 1e-7.
  (Installed default: `1e-07`.)

- `conv_tol_rdm1`:

  float. Convergence threshold for first-order reduced density matrix.
  Default value is 1e-8. (Installed default: `1e-08`.)

- `conv_tol_nelec`:

  float. Convergence threshold for the number of electrons. Default
  value is 1e-6. (Installed default: `1e-06`.)

- `max_cycle`:

  int. Maximum number of AGF2 iterations. Default value is 50.
  (Installed default: `50`.)

- `max_cycle_outer`:

  int. Maximum number of outer Fock loop iterations. Default value
  is 20. (Installed default: `20`.)

- `max_cycle_inner`:

  int. Maximum number of inner Fock loop iterations. Default value
  is 50. (Installed default: `50`.)

- `weight_tol`:

  float. Threshold in spectral weight of auxiliaries to be considered
  zero. Default 1e-11. (Installed default: `1e-11`.)

- `diis`:

  bool or lib\$diis\$DIIS. Whether to use DIIS, can also be a
  lib\$diis\$DIIS object. Default value is TRUE. (Installed default:
  `TRUE`.)

- `diis_space`:

  int. DIIS space size. Default value is 8. (Installed default: `8`.)

- `diis_min_space`:

  int. Minimum space of DIIS. Default value is 1. (Installed default:
  `1`.)

- `fock_diis_space`:

  int. DIIS space size for Fock loop iterations. Default value is 6.
  (Installed default: `6`.)

- `fock_diis_min_space`:

  int. Minimum space of DIIS. Default value is 1. (Installed default:
  `1`.)

- `os_factor`:

  float. Opposite-spin factor for spin-component-scaled (SCS)
  calculations. Default 1.0. (Installed default: `1.0`.)

- `ss_factor`:

  float. Same-spin factor for spin-component-scaled (SCS) calculations.
  Default 1.0. (Installed default: `1.0`.)

- `damping`:

  float. Damping factor for the self-energy. Default value is 0.0.
  (Installed default: `0.0`.)

- `async_io`:

  (Installed default: `TRUE`.)

- `chkfile`:

  Name of the HDF5 checkpoint file of this calculation. It starts as the
  file of the SCF object (`mf$chkfile`), so the results go into the same
  file as the SCF results; `NULL` writes nothing. `$kernel()` writes the
  molecule and the AGF2 results (Green's function and self-energy;
  groups `"mol"` and `"agf2"`). \[Reconstructed based on pyscf source
  code, tested to work.\]

- `converged`:

  (Installed default: `FALSE`.)

- `e_1b`:

  One-body part of the AGF2 total energy (Hartree), so that
  `e_tot = e_1b + e_2b`. It starts as `mf$e_tot` and is updated by
  `$kernel()`. \[Reconstructed based on pyscf source code, tested to
  work.\]

- `e_2b`:

  (Installed default: `0.0`.)

- `e_init`:

  (Installed default: `0.0`.)

- `frozen`:

  (Installed default: `NULL`.)

- `gf`:

  (Installed default: `NULL`.)

- `se`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.agf2.AGF2` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Restricted AGF2 with canonical HF reference

    Attributes:
        verbose : int
            Print level. Default value equals to Mole$verbose
        max_memory : float or int
            Allowed memory in MB. Default value equals to Mole$max_memory
        incore_complete : bool
            Avoid all I/O. Default is FALSE.
        conv_tol : float
            Convergence threshold for AGF2 energy. Default value is 1e-7
        conv_tol_rdm1 : float
            Convergence threshold for first-order reduced density matrix.
            Default value is 1e-8.
        conv_tol_nelec : float
            Convergence threshold for the number of electrons. Default
            value is 1e-6.
        max_cycle : int
            Maximum number of AGF2 iterations. Default value is 50.
        max_cycle_outer : int
            Maximum number of outer Fock loop iterations. Default
            value is 20.
        max_cycle_inner : int
            Maximum number of inner Fock loop iterations. Default
            value is 50.
        weight_tol : float
            Threshold in spectral weight of auxiliaries to be considered
            zero. Default 1e-11.
        diis : bool or lib$diis$DIIS
            Whether to use DIIS, can also be a lib$diis$DIIS object. Default
            value is TRUE.
        diis_space : int
            DIIS space size. Default value is 8.
        diis_min_space : int
            Minimum space of DIIS. Default value is 1.
        fock_diis_space : int
            DIIS space size for Fock loop iterations. Default value is 6.
        fock_diis_min_space : int
            Minimum space of DIIS. Default value is 1.
        os_factor : float
            Opposite-spin factor for spin-component-scaled (SCS)
            calculations. Default 1.0
        ss_factor : float
            Same-spin factor for spin-component-scaled (SCS)
            calculations. Default 1.0
        damping : float
            Damping factor for the self-energy. Default value is 0.0

    Saved results

        e_corr : float
            AGF2 correlation energy
        e_tot : float
            Total energy (HF + correlation)
        e_1b : float
            One-body part of e_tot
        e_2b : float
            Two-body part of e_tot
        e_init : float
            Initial correlation energy (truncated MP2)
        converged : bool
            Whether convergence was successful
        se : SelfEnergy
            Auxiliaries of the self-energy
        gf : GreensFunction
            Auxiliaries of the Green's function

## See also

[`pyscf.agf2`](https://akihav-utu.github.io/RPySCF/reference/pyscf.agf2.md)
for an overview of all `agf2` wrappers; `pyscf_import("agf2")$AGF2` for
direct access to the Python object.
