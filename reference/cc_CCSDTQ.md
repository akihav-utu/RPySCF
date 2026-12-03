# RHF-CCSDTQ with T4 amplitudes stored only for the i \<= j \<= k \<= l index combinations (`pyscf.cc.CCSDTQ`)

Creates a restricted CCSDTQ (coupled cluster with full triples and
quadruples) object for an RHF object (as
[`cc_RCCSDTQ`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDTQ.md));
UHF, ROHF and GHF references are not supported. Run it with `$kernel()`.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.cc.CCSDTQ`.

## Usage

``` r
cc_CCSDTQ(
  mf,
  frozen = NULL,
  mo_coeff = NULL,
  mo_occ = NULL,
  compact_tamps = TRUE,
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

- frozen:

  int or list. If integer is given, the inner-most orbitals are frozen
  from CC amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in CC calculation.
  See the examples in section 'PySCF documentation'. PySCF default:
  `NULL`.

- mo_coeff:

  Molecular orbital coefficients (AOs in rows) used instead of
  `mf$mo_coeff`. `NULL` takes `mf$mo_coeff`, running `mf` first if it
  has no orbitals. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- mo_occ:

  Numeric vector. Orbital occupation numbers used instead of
  `mf$mo_occ`; `NULL` takes `mf$mo_occ`. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- compact_tamps:

  Logical. If `TRUE`, the T4 amplitudes are stored only for unique
  occupied-index combinations (i \<= j \<= k \<= l); if `FALSE`, the
  implementation storing the full amplitude arrays is used. \[Taken from
  pyscf help prose\]. PySCF default: `TRUE`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.cc.rccsdtq.RCCSDTQ` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.cc.CCSDTQ`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ`,
`compact_tamps` and then sets the attributes given in `...`, the same as
`pyscf_import("cc")$CCSDTQ(mf, frozen, mo_coeff, mo_occ, compact_tamps)$set(...)`.
Whole numbers given for `frozen` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.cc.rccsdtq.RCCSDTQ` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$ao2mo`, `$ccsd`,
`$ccsd_t`, `$ccsdt`, `$ccsdt_q`, `$ccsdtq`, `$density_fit`, `$dump_chk`,
`$dump_flags`, `$eaccsd`, `$eeccsd`, `$eomea_method`,
`$eomee_ccsd_singlet`, `$eomee_ccsd_triplet`, `$eomee_method`,
`$eomip_method`, `$eomsf_ccsd`, `$get_e_hf`, `$get_init_guess`,
`$get_nmo`, `$get_nocc`, `$ipccsd`, `$nuc_grad_method`, `$run_diis`,
`$set_einsum_backend`, `$set_frozen`, `$solve_lambda`, `$update_amps`,
`$vector_size` reconstructed from the PySCF source code and tested to
work.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$amplitudes_to_vector(tamps)`:

  Convert T-amplitudes to a vector form, storing only symmetry-unique
  elements (triangular components)

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for CCSD PES

- `$build_unique_tamps_map()`:

  Build the mapping for the symmetry-unique part of the T-amplitudes

- `$ccsd(t1 = NULL, t2 = NULL, eris = NULL)`:

  Runs the CCSD iterations (from `t1`, `t2` or the MP2 guess), stores
  `e_corr`, `t1`, `t2`, `converged` and returns `list(e_corr, t1, t2)`.
  Fails on CCSDT and CCSDTQ objects (use `$ccsdt()`, `$ccsdtq()`).

- `$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. QCISD
  objects provide `$qcisd_t()` and
  [`cc_RCCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDT.md)
  objects `$ccsdt_q()` instead.

- `$ccsdt(tamps = NULL, eris = NULL)`:

  Runs the coupled-cluster iterations (from `tamps` if given, else the
  MP2 guess), stores `e_corr`, `tamps` (list of T1, T2, T3 amplitudes,
  plus T4 for
  [`cc_RCCSDTQ`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDTQ.md))
  and `converged` in the object and returns `list(e_corr, tamps)`.

- `$ccsdt_q(tamps = NULL, eris = NULL)`:

  Computes the CCSDT\[Q\] and CCSDT(Q) perturbative quadruples
  corrections from `tamps` (default: the stored amplitudes) and returns
  them as `list(e_q_bracket, e_q_paren)`; the object is not changed.

- `$ccsdtq(tamps = NULL, eris = NULL)`:

  Runs the CCSDTQ iterations (from `tamps` if given, else the MP2
  guess), stores `e_corr`, `tamps` (list of T1 to T4 amplitudes) and
  `converged` in the object and returns `list(e_corr, tamps)`.

- `$ddCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

- `$dump_chk(tamps = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)`:

  Saves the correlation energy, the amplitudes (`tamps`) and the
  `frozen` setting to the HDF5 file named in `chkfile` and returns the
  object; if `chkfile` is empty, nothing is written.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$eaccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$energy(tamps, eris = NULL)`:

  CC correlation energy for an RHF reference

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

  Initialize CC T-amplitudes for an RHF reference

- `$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$kernel(tamps = NULL, eris = NULL)`:

  Kernel function is the main driver of a method

- `$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)`:

  Un-relaxed 1-particle density matrix in MO space

- `$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)`:

  2-particle density matrix in MO space

- `$memory_estimate_log()`:

  Estimate the memory cost

- `$nuc_grad_method()`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$restore_from_diis_(diis_file, inplace = TRUE)`:

  Reuse an existed DIIS object in the CC calculation

- `$run_diis(tamps, istep, normt, de, adiis)`:

  Returns the amplitude list `tamps` after a DIIS extrapolation with
  `adiis` when `istep` \>= `diis_start_cycle` and abs(`de`) \<
  `diis_start_energy_diff`; otherwise, or when `adiis` is `NULL`,
  unchanged.

- `$set_einsum_backend(backend)`:

  Sets `einsum_backend` (`"numpy"`, `"pyscf"` or `"pytblis"`, which
  falls back to numpy without the optional pytblis library) for later
  calculations and returns `NULL`; unknown names fail only when a
  calculation runs.

- `$set_frozen(method = "auto", window = c(-1000.0, 1000.0))`:

  Sets `frozen` in place and returns the object: `method = "auto"`
  freezes the chemical core orbitals (counted in spin orbitals for
  generalized methods), `method = "window"` the orbitals with energies
  (Hartree) outside `window`, as 0-based indices.

- `$setup_tri2block()`:

  Build the map used to unpack and accumulate between the
  triangular-stored T3 and the block of full T3 tensor

- `$solve_lambda(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError.

- `$tamps_full2tri(tamps_full)`:

  Convert full T amplitudes to their triangular-stored form

- `$tamps_tri2full(tamps_tri)`:

  Convert triangular-stored T amplitudes to their full tensor form

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$update_amps(t1, t2, eris)`:

  Performs one CCSD amplitude-update (Jacobi) step with the MO integrals
  `eris` (from `$ao2mo()`) and returns the new amplitudes
  `list(t1, t2)`; the object is not changed. On CCSDT and CCSDTQ objects
  this inherited CCSD routine fails with their integrals.

- `$update_amps_(tamps, eris)`:

  Update RCCSDTQ amplitudes in place, with T4 amplitudes stored in
  triangular form

- `$vector_size(nmo = NULL, nocc = NULL)`:

  Returns the length of the amplitude vector over all excitation levels
  n = 1, ..., `cc_order` (3 for CCSDT, 4 for CCSDTQ), the sum of
  choose(nocc + n - 1, n) \* nvir^n (occupied indices stored as unique
  combinations).

- `$vector_to_amplitudes(vector)`:

  Reconstruct T-amplitudes from a vector, expanding the stored unique
  elements into the full tensor

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `async_io`:

  (Installed default: `TRUE`.)

- `blksize`:

  (Installed default: `4`.)

- `blksize_oooo`:

  (Installed default: `4`.)

- `blksize_oovv`:

  (Installed default: `4`.)

- `callback`:

  (Installed default: `NULL`.)

- `cc2`:

  (Installed default: `FALSE`.)

- `cc_order`:

  (Installed default: `4`.)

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

  (Installed default: `1e-06`.)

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

- `do_diis_max_t`:

  (Installed default: `TRUE`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `e_hf`:

  (Installed default: `NULL`.)

- `einsum_backend`:

  (Installed default: `"numpy"`.)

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

- `unique_tamps_map`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

## See also

[`pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md)
for an overview of all `cc` wrappers; `pyscf_import("cc")$CCSDTQ` for
direct access to the Python object.
