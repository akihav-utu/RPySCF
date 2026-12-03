# Unrestricted CCSD (`pyscf.cc.UCCSD`)

Creates an unrestricted CCSD object; a non-UHF SCF object is first
converted to UHF (e.g. from
[`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md)).
A density-fitted SCF object gives the density-fitted UCCSD. Run it with
`$kernel()`. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.cc.UCCSD`.

## Usage

``` r
cc_UCCSD(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...)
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

  Molecular orbital coefficients used instead of `mf$mo_coeff`: alpha
  and beta matrices (AOs in rows). `NULL` takes `mf$mo_coeff`, running
  `mf` first if it has no orbitals. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  Orbital occupation numbers (alpha and beta vectors) used instead of
  `mf$mo_occ`; `NULL` takes `mf$mo_occ`. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.cc.uccsd.UCCSD` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.cc.UCCSD`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ` and
then sets the attributes given in `...`, the same as
`pyscf_import("cc")$UCCSD(mf, frozen, mo_coeff, mo_occ)$set(...)`. Whole
numbers given for `frozen` are sent as Python `int`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.cc.uccsd.UCCSD` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$EOMEA`, `$EOMEE`,
`$EOMEESpinFlip`, `$EOMEESpinKeep`, `$EOMIP`, `$Gradients`,
`$amplitudes_from_rccsd`, `$amplitudes_to_vector`, `$ao2mo`, `$ccsd_t`,
`$density_fit`, `$dump_chk`, `$dump_flags`, `$eaccsd`, `$eeccsd`,
`$eomea_method`, `$eomee_ccsd`, `$eomee_ccsd_singlet`,
`$eomee_ccsd_triplet`, `$eomee_method`, `$eomip_method`, `$eomsf_ccsd`,
`$get_e_hf`, `$get_init_guess`, `$get_nmo`, `$get_nocc`, `$init_amps`,
`$ipccsd`, `$nuc_grad_method`, `$run_diis`, `$set_frozen`,
`$solve_lambda`, `$spin_square`, `$uccsd_t`, `$update_amps`,
`$vector_size`, `$vector_to_amplitudes` reconstructed from the PySCF
source code and tested to work.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$EOMEA(...)`:

  Returns a new EOM-EA-CCSD object (Python class
  `pyscf.cc.eom_uccsd.EOMEA`) for this coupled-cluster object; its
  `$kernel()` computes electron-attachment energies.

- `$EOMEE(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_uccsd.EOMEE`) for this coupled-cluster object; its
  `$kernel()` computes the lowest excitation energies over
  spin-conserving and spin-flip states.

- `$EOMEESpinFlip(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_uccsd.EOMEESpinFlip`) for this coupled-cluster object;
  its `$kernel()` computes spin-flip excitation energies.

- `$EOMEESpinKeep(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_uccsd.EOMEESpinKeep`) for this coupled-cluster object;
  its `$kernel()` computes spin-conserving excitation energies.

- `$EOMIP(...)`:

  Returns a new EOM-IP-CCSD object (Python class
  `pyscf.cc.eom_uccsd.EOMIP`) for this coupled-cluster object; its
  `$kernel()` computes ionization energies.

- `$Gradients(...)`:

  Creates the nuclear-gradient object for this method, as
  `$nuc_grad_method()` does; its `$kernel()` returns the energy gradient
  as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).

- `$amplitudes_from_rccsd(t1, t2)`:

  Converts restricted (RCCSD) amplitudes `t1`, `t2` to the unrestricted
  form and returns `list(list(t1, t1), list(t2aa, t2, t2aa))`, where
  t2aa is t2 minus t2 with its two virtual indices swapped.

- `$amplitudes_to_vector(t1, t2, out = NULL)`:

  Packs `list(t1a, t1b)` and `list(t2aa, t2ab, t2bb)` into one numeric
  vector of length `$vector_size()`; `$vector_to_amplitudes()` reverses
  it.

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for CCSD PES

- `$ccsd(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)`:

  Ground-state unrestricted (U)CCSD

- `$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Computes the UCCSD(T) perturbative triples correction from `t1`, `t2`
  (default: the stored amplitudes) and returns it as a number; the
  object is not changed.

- `$ddCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Returns a new density-fitted version of this method (for example a
  DF-MP2 object for MP2) built on the same mean-field object, with
  auxiliary basis `auxbasis` or a default one; the original object is
  not changed.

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

  Runs unrestricted EOM-EA-CCSD and returns a list of the `nroots`
  lowest electron-attachment energies and their eigenvectors (a single
  number and vector when `nroots` = 1).

- `$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs EOM-EE-UCCSD over spin-conserving and spin-flip states and
  returns a list of the `nroots` lowest excitation energies and their
  eigenvectors (a single number and vector when `nroots` = 1).

- `$energy(t1 = NULL, t2 = NULL, eris = NULL)`:

  UCCSD correlation energy

- `$eomea_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_uccsd.EOMEA` for this coupled-cluster object, the same
  as `$EOMEA()`.

- `$eomee_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs spin-conserving EOM-EE-UCCSD and returns a list of the `nroots`
  lowest excitation energies and their eigenvectors (a single number and
  vector when `nroots` = 1).

- `$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. For
  `cc_UCCSD` use `$eomee_ccsd()`.

- `$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Not implemented for this class: raises a NotImplementedError. For
  `cc_UCCSD` use `$eomee_ccsd()` or `$eomsf_ccsd()`.

- `$eomee_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_uccsd.EOMEE` for this coupled-cluster object, the same
  as `$EOMEE()`.

- `$eomip_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_uccsd.EOMIP` for this coupled-cluster object, the same
  as `$EOMIP()`.

- `$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs spin-flip EOM-EE-UCCSD and returns a list of the `nroots` lowest
  excitation energies and their eigenvectors (a single number and vector
  when `nroots` = 1).

- `$get_e_hf(mo_coeff = NULL)`:

  Returns the Hartree-Fock reference energy in Hartree: `e_tot` of the
  converged mean-field object, or the HF energy recomputed for the
  orbitals `mo_coeff` when other orbitals are given.

- `$get_frozen_mask()`:

  Get boolean mask for the unrestricted reference orbitals

- `$get_init_guess(eris = NULL)`:

  Returns the initial amplitudes of `$init_amps()` without the MP2
  energy: `list(t1, t2)` for CCSD-type objects, a one-element list
  holding the amplitude list (T1, T2, zero T3...) for CCSDT and CCSDTQ
  objects.

- `$get_nmo()`:

  Returns the numbers of active (not frozen) alpha and beta molecular
  orbitals as a list of two integers.

- `$get_nocc()`:

  Returns the numbers of active (not frozen) occupied alpha and beta
  molecular orbitals as a list of two integers.

- `$init_amps(eris = NULL)`:

  Computes the UMP2 first-order amplitudes and returns
  `list(emp2, list(t1a, t1b), list(t2aa, t2ab, t2bb))`; the MP2
  correlation energy is also stored in `emp2`.

- `$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Runs unrestricted EOM-IP-CCSD and returns a list of the `nroots`
  lowest ionization energies and their eigenvectors (a single number and
  vector when `nroots` = 1).

- `$kernel(t1 = NULL, t2 = NULL, eris = NULL, mbpt2 = FALSE)`:

  Kernel function is the main driver of a method

- `$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)`:

  Un-relaxed 1-particle density matrix in MO space

- `$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)`:

  2-particle density matrix in spin-orbital basis

- `$nuc_grad_method()`:

  Returns a new nuclear-gradient object for this method; its `$kernel()`
  returns the energy gradient as a matrix with one row per atom and
  columns x, y, z (Hartree/Bohr).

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

  Solves the UCCSD Lambda equations, stores `l1`, `l2` and
  `converged_lambda` in the object and returns `list(l1, l2)` with the
  same spin-block structure as `t1`, `t2`.

- `$spin_square(mo_coeff = NULL, s = NULL)`:

  Returns `list(S^2, 2S+1)` from the unrelaxed UCCSD one- and
  two-particle density matrices, solving the Lambda equations first if
  `l1` is not set.

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$uccsd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Computes the UCCSD(T) perturbative triples correction from `t1`, `t2`
  (default: the stored amplitudes) and returns it as a number; the
  object is not changed.

- `$update_amps(t1, t2, eris)`:

  Performs one UCCSD amplitude-update (Jacobi) step with the MO
  integrals `eris` (from `$ao2mo()`) and returns the new amplitudes
  `list(list(t1a, t1b), list(t2aa, t2ab, t2bb))`; the object is not
  changed.

- `$vector_size(nmo = NULL, nocc = NULL)`:

  Returns the length of the packed UCCSD amplitude vector: the alpha and
  beta singles, the unique i \> j, a \> b same-spin doubles and all
  alpha-beta doubles.

- `$vector_to_amplitudes(vector, nmo = NULL, nocc = NULL)`:

  Unpacks a vector made by `$amplitudes_to_vector()` into
  `list(list(t1a, t1b), list(t2aa, t2ab, t2bb))`.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `verbose`:

  int. Print level. Default value equals to `Mole$verbose`. (Installed
  default: `0`.)

- `max_memory`:

  float or int. Allowed memory in MB. Default value equals to
  `Mole$max_memory`. (Installed default: `4000`.)

- `conv_tol`:

  float. converge threshold. Default is 1e-7. (Installed default:
  `1e-07`.)

- `conv_tol_normt`:

  float. converge threshold for norm(t1,t2). Default is 1e-5. (Installed
  default: `1e-06`.)

- `max_cycle`:

  int. max number of iterations. Default is 50. (Installed default:
  `50`.)

- `diis_space`:

  int. DIIS space size. Default is 6. (Installed default: `6`.)

- `diis_start_cycle`:

  int. The step to start DIIS. Default is 0. (Installed default: `0`.)

- `iterative_damping`:

  float. The self consistent damping parameter. (Installed default:
  `1.0`.)

- `direct`:

  bool. AO-direct CCSD. Default is FALSE. (Installed default: `FALSE`.)

- `async_io`:

  bool. Allow for asynchronous function execution. Default is TRUE.
  (Installed default: `TRUE`.)

- `incore_complete`:

  bool. Avoid all I/O (also for DIIS). Default is FALSE. (Installed
  default: `FALSE`.)

- `level_shift`:

  float. A shift on virtual orbital energies to stabilize the CCSD
  iteration. (Installed default: `0`.)

- `frozen`:

  int or list. If integer is given, the inner-most orbitals are frozen
  from CC amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in CC calculation.
  See the examples in section 'PySCF documentation'. (Installed default:
  `NULL`.)

- `callback`:

  function(envs_dict) =\> NULL. callback function takes one dict as the
  argument which is generated by the builtin function `locals`, so that
  the callback function can access all local variables in the current
  environment. (Installed default: `NULL`.)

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

- `diis_start_energy_diff`:

  (Installed default: `1000000000.0`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `e_hf`:

  (Installed default: `NULL`.)

- `emp2`:

  (Installed default: `NULL`.)

- `l1`:

  (Installed default: `NULL`.)

- `l2`:

  (Installed default: `NULL`.)

- `t1`:

  (Installed default: `NULL`.)

- `t2`:

  (Installed default: `NULL`.)

## See also

[`pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md)
for an overview of all `cc` wrappers; `pyscf_import("cc")$UCCSD` for
direct access to the Python object.
