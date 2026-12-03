# Second-order Moller-Plesset perturbation theory (MP2) (`pyscf.mp.MP2`)

Creates an MP2 object matching the SCF type:
[`mp_UMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_UMP2.md)
for UHF,
[`mp_GMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_GMP2.md)
for GHF, otherwise
[`mp_RMP2`](https://akihav-utu.github.io/RPySCF/reference/mp_RMP2.md).
Run it with `$kernel()`; the correlation energy (Hartree) is then in
`$e_corr`. \[Reconstructed based on pyscf source code, tested to work.\]
R interface to the Python object `pyscf.mp.MP2`.

## Usage

``` r
mp_MP2(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...)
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

  int or list. If integer is given, the inner-most orbitals are excluded
  from MP2 amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in MP2 calculation.
  See the examples in section 'PySCF documentation'. PySCF default:
  `NULL`.

- mo_coeff:

  Molecular orbital coefficients (AOs in rows; alpha and beta matrices
  for UHF) used instead of `mf$mo_coeff`. `NULL` takes `mf$mo_coeff`,
  running `mf` first if it has no orbitals. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  Orbital occupation numbers used instead of `mf$mo_occ`: a numeric
  vector, or alpha and beta vectors (e.g. a 2-row matrix) for UHF.
  `NULL` takes `mf$mo_occ`. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mp.mp2.RMP2` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mp.MP2`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ` and
then sets the attributes given in `...`, the same as
`pyscf_import("mp")$MP2(mf, frozen, mo_coeff, mo_occ)$set(...)`. Whole
numbers given for `frozen` are sent as Python `int`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mp.mp2.RMP2` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`, `$ao2mo`,
`$density_fit`, `$dump_flags`, `$get_e_hf`, `$get_nmo`, `$get_nocc`,
`$init_amps`, `$kernel`, `$nuc_grad_method`, `$set_frozen` reconstructed
from the PySCF source code and tested to work.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$Gradients(...)`:

  Creates the nuclear-gradient object for this method, as
  `$nuc_grad_method()` does; its `$kernel()` returns the energy gradient
  as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).

- `$PCM(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for MP2 PES

- `$ddCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Returns a new density-fitted version of this method (for example a
  DF-MP2 object for MP2) built on the same mean-field object, with
  auxiliary basis `auxbasis` or a default one; the original object is
  not changed.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$energy(t2, eris)`:

  MP2 energy including the first-order singles (T1) contribution

- `$get_e_hf(mo_coeff = NULL)`:

  Returns the Hartree-Fock reference energy in Hartree: `e_tot` of the
  converged mean-field object, or the HF energy recomputed for the
  orbitals `mo_coeff` when other orbitals are given.

- `$get_frozen_mask()`:

  Get boolean mask for the restricted reference orbitals

- `$get_nmo()`:

  Returns the number of active (not frozen) molecular orbitals as an
  integer.

- `$get_nocc()`:

  Returns the number of active (not frozen) occupied molecular orbitals
  as an integer.

- `$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)`:

  Computes the MP2 correlation energy and t2 amplitudes without storing
  them (only `$t1` is set to zeros) and returns a list of the energy and
  the t2 array (occ x occ x vir x vir).

- `$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)`:

  Runs MP2, stores `$e_hf`, `$e_corr` (with `$e_corr_ss`, `$e_corr_os`)
  and `$t2`, and returns a list of the correlation energy and the t2
  amplitudes (`NULL` if `with_t2 = FALSE`).

- `$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL)`:

  Frozen natural orbitals

- `$make_rdm1(t2 = NULL, eris = NULL, ao_repr = FALSE, with_frozen = TRUE)`:

  Spin-traced one-particle density matrix

- `$make_rdm2(t2 = NULL, eris = NULL, ao_repr = FALSE)`:

  Spin-traced two-particle density matrix in MO basis

- `$nuc_grad_method()`:

  Returns a new nuclear-gradient object for this method; its `$kernel()`
  returns the energy gradient as a matrix with one row per atom and
  columns x, y, z (Hartree/Bohr).

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$set_frozen(method = "auto", window = c(-1000.0, 1000.0))`:

  Sets `frozen` in place and returns the object: `method = "auto"`
  freezes the chemical core orbitals (counted in spin orbitals for
  generalized methods), `method = "window"` the orbitals with energies
  (Hartree) outside `window`, as 0-based indices.

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$update_amps(t1, t2, eris)`:

  Update non-canonical MP2 amplitudes (T1 and T2)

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

  float. For non-canonical MP2, converge threshold for MP2 correlation
  energy. Default value is 1e-7. (Installed default: `1e-07`.)

- `conv_tol_normt`:

  float. For non-canonical MP2, converge threshold for norm(t2). Default
  value is 1e-5. (Installed default: `1e-05`.)

- `max_cycle`:

  int. For non-canonical MP2, max number of MP2 iterations. Default
  value is 50. (Installed default: `50`.)

- `level_shift`:

  float. A shift on virtual orbital energies to stabilize the MP2
  iterations. (Installed default: `0`.)

- `frozen`:

  int or list. If integer is given, the inner-most orbitals are excluded
  from MP2 amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in MP2 calculation.
  See the examples in section 'PySCF documentation'. (Installed default:
  `NULL`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `e_corr_os`:

  (Installed default: `NULL`.)

- `e_corr_singles`:

  (Installed default: `NULL`.)

- `e_corr_ss`:

  (Installed default: `NULL`.)

- `e_hf`:

  (Installed default: `NULL`.)

- `exclude_t1`:

  (Installed default: `FALSE`.)

- `t1`:

  (Installed default: `NULL`.)

- `t2`:

  (Installed default: `NULL`.)

## See also

[`pyscf.mp`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mp.md)
for an overview of all `mp` wrappers; `pyscf_import("mp")$MP2` for
direct access to the Python object.
