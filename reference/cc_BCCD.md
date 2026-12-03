# Brueckner coupled-cluster doubles (BCCD) (`pyscf.cc.BCCD`)

Creates a Brueckner coupled-cluster (BCCD) object: a CCSD object (as
from
[`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md))
whose `$kernel()` first runs CCSD with `conv_tol` 1e-3 and then rotates
the orbitals in an outer loop until the T1 amplitudes vanish.
`$kernel()` returns the total energy (Hartree); the orbitals of the
underlying SCF object are modified. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.cc.BCCD`.

## Usage

``` r
cc_BCCD(
  mf,
  frozen = NULL,
  u = NULL,
  conv_tol_normu = 1e-05,
  max_cycle = 20L,
  diis = TRUE,
  canonicalization = TRUE,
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

- u:

  Initial orbital transformation (unitary) matrix of the Brueckner loop;
  for an unrestricted reference an array of alpha and beta matrices.
  `NULL` builds it from the CCSD T1 amplitudes. \[Taken from pyscf help
  prose\]. PySCF default: `NULL`.

- conv_tol_normu:

  Numeric. Convergence threshold of the Brueckner loop: it stops when
  the norm of the T1 amplitudes is below this value. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `1e-05`.

- max_cycle:

  int. max number of iterations. Default is 50. PySCF default: `20L`.

- diis:

  Logical. Whether to use DIIS extrapolation of the accumulated orbital
  rotation, with the T1 amplitudes as error vector. \[Taken from pyscf
  help prose\]. PySCF default: `TRUE`.

- canonicalization:

  Logical. Whether to semi-canonicalize the final Brueckner orbitals
  (diagonalize the occupied-occupied and virtual-virtual Fock blocks of
  the active orbitals). \[Taken from pyscf help prose\]. PySCF default:
  `TRUE`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.cc.BCCD` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.cc.BCCD`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `frozen`, `u`, `conv_tol_normu`,
`max_cycle`, `diis`, `canonicalization` and then sets the attributes
given in `...`, the same as
`pyscf_import("cc")$BCCD(mf, frozen, u, conv_tol_normu, max_cycle, diis, canonicalization)$set(...)`.
Whole numbers given for `frozen`, `max_cycle` are sent as Python `int`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.cc.BCCD` object, called with `$` and the
Python argument names. Their arguments are converted like those of the
wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$EOMEA`, `$EOMEE`,
`$EOMEESinglet`, `$EOMEESpinFlip`, `$EOMEETriplet`, `$EOMIP`,
`$Gradients`, `$amplitudes_to_vector`, `$ao2mo`, `$ccsd`, `$ccsd_t`,
`$density_fit`, `$dump_chk`, `$dump_flags`, `$eaccsd`, `$eeccsd`,
`$eomea_method`, `$eomee_ccsd_singlet`, `$eomee_ccsd_triplet`,
`$eomee_method`, `$eomip_method`, `$eomsf_ccsd`, `$get_d1_diagnostic`,
`$get_d2_diagnostic`, `$get_e_hf`, `$get_init_guess`, `$get_nmo`,
`$get_nocc`, `$init_amps`, `$ipccsd`, `$kernel`, `$nuc_grad_method`,
`$run_diis`, `$set_frozen`, `$solve_lambda`, `$update_amps`,
`$vector_size`, `$vector_to_amplitudes` reconstructed from the PySCF
source code and tested to work; of `$get_t1_diagnostic` taken from the
PySCF help prose of the function the method calls.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$EOMEA(...)`:

  Returns a new EOM-EA-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMEA`) for this coupled-cluster object; its
  `$kernel()` computes electron-attachment energies.

- `$EOMEA_Ta(...)`:

  Class for EOM EACCSD(T)\*(a) method by Matthews and Stanton

- `$EOMEE(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMEE`) for this coupled-cluster object; its
  `$kernel()` computes the lowest excitation energies over singlet,
  triplet and spin-flip states.

- `$EOMEESinglet(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMEESinglet`) for this coupled-cluster object;
  its `$kernel()` computes singlet excitation energies.

- `$EOMEESpinFlip(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMEESpinFlip`) for this coupled-cluster object;
  its `$kernel()` computes spin-flip excitation energies.

- `$EOMEETriplet(...)`:

  Returns a new EOM-EE-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMEETriplet`) for this coupled-cluster object;
  its `$kernel()` computes triplet excitation energies.

- `$EOMIP(...)`:

  Returns a new EOM-IP-CCSD object (Python class
  `pyscf.cc.eom_rccsd.EOMIP`) for this coupled-cluster object; its
  `$kernel()` computes ionization energies.

- `$EOMIP_Ta(...)`:

  Class for EOM IPCCSD(T)\*(a) method by Matthews and Stanton

- `$Gradients(...)`:

  Creates the nuclear-gradient object for this method, as
  `$nuc_grad_method()` does; its `$kernel()` returns the energy gradient
  as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).

- `$PCM(solvent_obj = NULL, dm = NULL)`:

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

- `$ccsd(t1 = NULL, t2 = NULL, eris = NULL)`:

  Runs the CCSD iterations (from `t1`, `t2` or the MP2 guess), stores
  `e_corr`, `t1`, `t2`, `converged` and returns `list(e_corr, t1, t2)`.
  Fails on CCSDT and CCSDTQ objects (use `$ccsdt()`, `$ccsdtq()`).

- `$ccsd_t(t1 = NULL, t2 = NULL, eris = NULL)`:

  Computes the CCSD(T) perturbative triples correction from `t1`, `t2`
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

  Runs EOM-EA-CCSD and returns a list of the `nroots` lowest
  electron-attachment energies and their eigenvectors (a single number
  and vector when `nroots` = 1).

- `$eeccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs EOM-EE-CCSD over singlet, triplet and spin-flip states and
  returns a list of the `nroots` lowest excitation energies and their
  eigenvectors (a single number and vector when `nroots` = 1).

- `$energy(t1 = NULL, t2 = NULL, eris = NULL)`:

  CCSD correlation energy

- `$eomea_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_rccsd.EOMEA` for this coupled-cluster object, the same
  as `$EOMEA()`.

- `$eomee_ccsd_singlet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs EOM-EE-CCSD for singlet excited states and returns a list of the
  `nroots` lowest excitation energies and their eigenvectors (a single
  number and vector when `nroots` = 1).

- `$eomee_ccsd_triplet(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs EOM-EE-CCSD for triplet excited states and returns a list of the
  `nroots` lowest excitation energies and their eigenvectors (a single
  number and vector when `nroots` = 1).

- `$eomee_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_rccsd.EOMEE` for this coupled-cluster object, the same
  as `$EOMEE()`.

- `$eomip_method()`:

  Returns a new EOM-CCSD object of Python class
  `pyscf.cc.eom_rccsd.EOMIP` for this coupled-cluster object, the same
  as `$EOMIP()`.

- `$eomsf_ccsd(nroots = 1L, koopmans = FALSE, guess = NULL, eris = NULL)`:

  Runs spin-flip EOM-EE-CCSD and returns a list of the `nroots` lowest
  excitation energies and their eigenvectors (a single number and vector
  when `nroots` = 1).

- `$get_d1_diagnostic(t1 = NULL)`:

  Returns the D1 diagnostic (Janssen and Nielsen, 1998) of the T1
  amplitudes (default: `t1`): the largest singular value of the T1
  matrix, as a number.

- `$get_d2_diagnostic(t2 = NULL)`:

  Returns the D2 diagnostic (Nielsen and Janssen, 1999) of the T2
  amplitudes (default: `t2`) as a number: the square root of the largest
  eigenvalue of the occupied or virtual T2 contraction (defined for
  closed shells).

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

- `$get_t1_diagnostic(t1 = NULL)`:

  Returns the t1 amplitude norm, normalized by number of correlated
  electrons

- `$init_amps(eris = NULL)`:

  Computes the MP2 first-order amplitudes and returns
  `list(emp2, t1, t2)`; the MP2 correlation energy is also stored in
  `emp2`.

- `$ipccsd(nroots = 1L, left = FALSE, koopmans = FALSE, guess = NULL, partition = NULL, eris = NULL)`:

  Runs EOM-IP-CCSD and returns a list of the `nroots` lowest ionization
  energies and their eigenvectors (a single number and vector when
  `nroots` = 1).

- `$kernel()`:

  Runs Brueckner CCSD: a loosely converged CCSD (`conv_tol` 1e-3)
  followed by orbital rotations until the T1 amplitudes vanish; updates
  `mo_coeff` of the object and of its mean-field object, `t1`, `t2`, and
  returns the total energy.

- `$make_rdm1(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_mf = TRUE)`:

  Un-relaxed 1-particle density matrix in MO space

- `$make_rdm2(t1 = NULL, t2 = NULL, l1 = NULL, l2 = NULL, ao_repr = FALSE, with_frozen = TRUE, with_dm1 = TRUE)`:

  2-particle density matrix in MO space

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

  Solves the CCSD Lambda equations, stores `l1`, `l2` and
  `converged_lambda` in the object and returns `list(l1, l2)` (same
  shapes as `t1`, `t2`).

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$update_amps(t1, t2, eris)`:

  Performs one CCSD amplitude-update (Jacobi) step with the MO integrals
  `eris` (from `$ao2mo()`) and returns the new amplitudes
  `list(t1, t2)`; the object is not changed. On CCSDT and CCSDTQ objects
  this inherited CCSD routine fails with their integrals.

- `$vector_size(nmo = NULL, nocc = NULL)`:

  Returns the length of the packed amplitude vector, nocc\*nvir +
  nov\*(nov + 1)/2 with nov = nocc\*nvir.

- `$vector_to_amplitudes(vec, nmo = NULL, nocc = NULL)`:

  Unpacks a vector made by `$amplitudes_to_vector()` into
  `list(t1, t2)`.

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
  default: `1e-05`.)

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
  file as the SCF results; `NULL` writes nothing. Neither `$kernel()`
  nor `$dump_chk()` writes to it for a BCCD object. \[Reconstructed
  based on pyscf source code, tested to work.\]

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
for an overview of all `cc` wrappers; `pyscf_import("cc")$BCCD` for
direct access to the Python object.
