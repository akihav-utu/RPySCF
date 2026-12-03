# restricted QCISD (`pyscf.cc.RQCISD`)

restricted QCISD R interface to the Python object `pyscf.cc.RQCISD`.

## Usage

``` r
cc_RQCISD(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...)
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

  int or list. If integer is given, the inner-most orbitals are frozen
  from CC amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in CC calculation.
  See the examples in section 'PySCF documentation'. PySCF default:
  `NULL`.

- mo_coeff:

  Matrix of orbital coefficients (AOs in rows) used instead of
  `mf$mo_coeff`; the first columns, as many as there are positive
  entries in `mo_occ`, are the occupied orbitals. The integrals and the
  Fock matrix (rebuilt from the density of `mo_coeff` and `mo_occ`) are
  transformed into these orbitals, so they need not be canonical:
  rotations among the occupied (or among the virtual) orbitals leave the
  correlation energy unchanged. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  1-d array of occupation numbers (2 occupied, 0 virtual) used instead
  of `mf$mo_occ`, e.g. `c(2, 2, 0)`. The number of positive entries is
  the number of occupied orbitals (the first columns of `mo_coeff`);
  with `mo_coeff` it also gives the density from which the Fock matrix
  is built. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.cc.qcisd.QCISD` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.cc.RQCISD` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ` and
then sets the attributes given in `...`, the same as
`pyscf_import("cc")$RQCISD(mf, frozen, mo_coeff, mo_occ)$set(...)`.
Whole numbers given for `frozen` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.cc.qcisd.QCISD` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of
`$amplitudes_to_vector`, `$ao2mo`, `$ccsd`, `$ccsd_t`, `$density_fit`,
`$dump_chk`, `$dump_flags`, `$eaccsd`, `$eeccsd`, `$eomea_method`,
`$eomee_ccsd_singlet`, `$eomee_ccsd_triplet`, `$eomee_method`,
`$eomip_method`, `$eomsf_ccsd`, `$get_e_hf`, `$get_init_guess`,
`$get_nmo`, `$get_nocc`, `$init_amps`, `$ipccsd`, `$kernel`,
`$nuc_grad_method`, `$qcisd_t`, `$run_diis`, `$set_frozen`,
`$solve_lambda`, `$update_amps`, `$vector_size`, `$vector_to_amplitudes`
reconstructed from the PySCF source code and tested to work.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$amplitudes_to_vector(t1, t2, out = NULL)`:

  Packs `t1` and `t2` into one numeric vector of length `$vector_size()`
  (T2 stored by its unique symmetric pair elements);
  `$vector_to_amplitudes()` reverses it.

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for CCSD PES

- `$ccsd(...)`:

  Not available for QCISD objects: raises a NotImplementedError (use
  `$kernel()` to run QCISD).

- `$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. QCISD
  objects provide `$qcisd_t()` and
  [`cc_RCCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDT.md)
  objects `$ccsdt_q()` instead.

- `$ddCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

- `$dump_chk(t1_t2 = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)`:

  Saves the correlation energy, the amplitudes (the CI vector for CISD)
  and the `frozen` setting to the HDF5 file named in `chkfile` and
  returns `NULL`; if `chkfile` is empty, nothing is written and the
  object is returned.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$energy(t1 = NULL, t2 = NULL, eris = NULL)`:

  QCISD correlation energy

- `$eomea_method()`:

  Not implemented for this class: raises a NotImplementedError.

- `$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. For
  [`cc_UCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_UCCSD.md)
  use `$eomee_ccsd()`.

- `$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. For
  [`cc_UCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_UCCSD.md)
  use `$eomee_ccsd()` or `$eomsf_ccsd()`.

- `$eomee_method()`:

  Not implemented for this class: raises a NotImplementedError.

- `$eomip_method()`:

  Not implemented for this class: raises a NotImplementedError.

- `$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$get_e_hf(mo_coeff = NULL)`:

  Returns the Hartree-Fock reference energy in Hartree: `e_tot` of the
  converged mean-field object, or the HF energy recomputed for the
  orbitals `mo_coeff` when other orbitals are given.

- `$get_frozen_mask()`:

  Get boolean mask for the restricted reference orbitals

- `$get_init_guess(eris = NULL)`:

  Returns the initial amplitudes of `$init_amps()` without the MP2
  energy: `list(t1, t2)` for CCSD-type objects, a one-element list
  holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ
  objects.

- `$get_nmo()`:

  Returns the number of active (not frozen) molecular orbitals as an
  integer.

- `$get_nocc()`:

  Returns the number of active (not frozen) occupied molecular orbitals
  as an integer.

- `$init_amps(eris = NULL)`:

  Computes the MP2 first-order amplitudes and returns
  `list(emp2, t1, t2)`; the MP2 correlation energy is also stored in
  `emp2`.

- `$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$kernel(t1 = NULL, t2 = NULL, eris = NULL)`:

  Runs the CCSD iterations (from `t1`, `t2` or the MP2 guess), stores
  `e_corr`, `t1`, `t2`, `converged` and returns `list(e_corr, t1, t2)`.
  Fails on CCSDT and CCSDTQ objects (use `$ccsdt()`, `$ccsdtq()`).

- `$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)`:

  Un-relaxed 1-particle density matrix in MO space

- `$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)`:

  2-particle density matrix in MO space

- `$nuc_grad_method()`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

- `$qcisd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Computes the QCISD(T) perturbative triples correction from `t1`, `t2`
  (default: the stored amplitudes) and returns it as a number; the
  object is not changed.

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$restore_from_diis_(diis_file, inplace = TRUE)`:

  Reuse an existed DIIS object in the CCSD calculation

- `$run_diis(t1, t2, istep, normt, de, adiis)`:

  Returns `list(t1, t2)` after a DIIS extrapolation with `adiis` when
  `istep` \>= `diis_start_cycle` and abs(`de`) \<
  `diis_start_energy_diff`; otherwise, or when `adiis` is `NULL`,
  unchanged.

- `$set_frozen(method = "auto", window = c(-1000.0, 1000.0))`:

  Sets `frozen` in place and returns the object: `method = "auto"`
  freezes the chemical core orbitals (counted in spin orbitals for
  generalized methods), `method = "window"` the orbitals with energies
  (Hartree) outside `window`, as 0-based indices.

- `$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$update_amps(t1, t2, eris)`:

  Performs one QCISD amplitude-update (Jacobi) step with the MO
  integrals `eris` (from `$ao2mo()`) and returns the new amplitudes
  `list(t1, t2)`; the object is not changed.

- `$vector_size(nmo = NULL, nocc = NULL)`:

  Returns the length of the packed amplitude vector, nocc\*nvir +
  nov\*(nov + 1)/2 with nov = nocc\*nvir.

- `$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)`:

  Unpacks a vector made by `$amplitudes_to_vector()` into
  `list(t1, t2)`.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `async_io`:

  (Installed default: `TRUE`.)

- `callback`:

  (Installed default: `NULL`.)

- `cc2`:

  (Installed default: `FALSE`.)

- `chkfile`:

  Name of the HDF5 checkpoint file of this calculation. It starts as the
  file of the SCF object (`mf$chkfile`), so the results go into the same
  file as the SCF results; `NULL` writes nothing. `$kernel()` does not
  write to it; `$dump_chk()` writes the correlation energy and the
  amplitudes (group `"ccsd"`; `"rccsdt"`, `"rccsdtq"` or `"uccsdt"` for
  the higher-order methods). \[Reconstructed based on pyscf source code,
  tested to work.\]

- `conv_tol`:

  (Installed default: `1e-07`.)

- `conv_tol_normt`:

  (Installed default: `1e-05`.)

- `converged`:

  (Installed default: `FALSE`.)

- `converged_lambda`:

  (Installed default: `FALSE`.)

- `cycles`:

  (Installed default: `NULL`.)

- `diis`:

  (Installed default: `TRUE`.)

- `diis_file`:

  (Installed default: `NULL`.)

- `diis_space`:

  (Installed default: `6`.)

- `diis_start_cycle`:

  (Installed default: `0`.)

- `diis_start_energy_diff`:

  (Installed default: `1000000000.0`.)

- `direct`:

  (Installed default: `FALSE`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `e_hf`:

  (Installed default: `NULL`.)

- `emp2`:

  (Installed default: `NULL`.)

- `frozen`:

  (Installed default: `NULL`.)

- `incore_complete`:

  (Installed default: `FALSE`.)

- `iterative_damping`:

  (Installed default: `1.0`.)

- `l1`:

  (Installed default: `NULL`.)

- `l2`:

  (Installed default: `NULL`.)

- `level_shift`:

  (Installed default: `0`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_memory`:

  (Installed default: `4000`.)

- `t1`:

  (Installed default: `NULL`.)

- `t2`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.cc.RQCISD` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    restricted QCISD

## See also

[`pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md)
for an overview of all `cc` wrappers; `pyscf_import("cc")$RQCISD` for
direct access to the Python object.
