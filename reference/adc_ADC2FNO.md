# Unrestricted ADC-based frozen natural orbital (FNO) generator (`pyscf.adc.ADC2FNO`)

Unrestricted ADC-based frozen natural orbital (FNO) generator. The
open-shell OSFNO variant follows P. Pokhilko, D. Izmodenov, and A. I.
Krylov, J. Chem. Phys. 152, 034105 (2020). See `adc$radc_fno$RADC2FNO`
for the common FNO attributes. R interface to the Python object
`pyscf.adc.ADC2FNO`.

## Usage

``` r
adc_ADC2FNO(
  mf,
  frozen = NULL,
  mo_coeff = NULL,
  mo_occ = NULL,
  mo_energy = NULL,
  f_ov = NULL,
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

  NULL, int or iterables. Specifies frozen orbitals. If an integer is
  provided, the lowest-energy orbitals are frozen. If an iterable is
  provided, the specified (0-based) orbital indices are excluded from
  the calculation. Note, the `frozen` attribute is immutable and cannot
  be modified after object instantiation. PySCF default: `NULL`.

- mo_coeff:

  Molecular orbital coefficients of the reference used instead of
  `mf$mo_coeff`: for an RHF `mf` a matrix (AOs in rows), for a UHF `mf`
  a list of two matrices (alpha, beta) or a 3-d array like `mf$mo_coeff`
  of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md);
  orbital energies come from `mf` unless `frozen` is given, as in
  [`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md)
  and
  [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md).
  With an ROHF `mf` it requires `f_ov` (error otherwise), and the FNO
  calculation then fails in PySCF 2.15.0, so leave it `NULL` for ROHF.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- mo_occ:

  Occupation numbers of the reference used instead of `mf$mo_occ`: for
  an RHF `mf` a 1-d array (e.g. `c(2, 2, 0)`), which does not change the
  occupied orbitals; for a UHF `mf` a 2-row matrix like `mf$mo_occ` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md);
  ignored for an ROHF `mf`. The correction step of the FNO procedure
  always uses `mf$mo_occ`, and for a UHF `mf` a different occupation
  pattern gives an error. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- mo_energy:

  Orbital energies (Hartree) of `mo_coeff`: for an RHF `mf` a 1-d array,
  for a UHF or ROHF `mf` a 2-row matrix or a list of two 1-d arrays.
  Used only when both `frozen` and `mo_coeff` are given (entries of
  frozen orbitals are dropped); otherwise the energies of `mf` are used,
  as in
  [`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md)
  and
  [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- f_ov:

  Only used with an ROHF `mf` (ignored for RHF and UHF): list of two
  matrices, the occupied-virtual blocks of the alpha and beta Fock
  matrices in the orbitals `mo_coeff` (Hartree). It is required when
  `mo_coeff` is given (error otherwise), but that combination then fails
  in the FNO calculation in PySCF 2.15.0; with `mo_coeff = NULL` it is
  computed from the semicanonicalized ROHF orbitals. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.adc.radc_fno.RADC2FNO` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.adc.ADC2FNO` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ`,
`mo_energy`, `f_ov` and then sets the attributes given in `...`, the
same as
`pyscf_import("adc")$ADC2FNO(mf, frozen, mo_coeff, mo_occ, mo_energy, f_ov)$set(...)`.
Whole numbers given for `frozen` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.adc.radc_fno.RADC2FNO` object, called
with `$` and the Python argument names. Their arguments are converted
like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$analyze`,
`$compute_amplitudes`, `$compute_correction`, `$compute_dyson_mo`,
`$compute_energy`, `$density_fit`, `$dump_flags`, `$dump_flags_gs`,
`$ea_adc`, `$ee_adc`, `$get_frozen_mask`, `$ip_adc`, `$ip_cvs_adc`,
`$kernel_gs`, `$make_fno`, `$make_rdm1`, `$make_ref_rdm1`,
`$make_ss_rdm1`, `$transform_integrals` reconstructed from the PySCF
source code and tested to work.)

- `$analyze()`:

  Prints the eigenvector analysis and, if `$compute_properties` is
  `TRUE`, the spectroscopic factor or amplitude analysis of the states
  from the last `$kernel()` call (verbose \>= 4); returns `NULL`.

- `$compute_amplitudes(eris)`:

  Computes the ADC ground-state amplitudes from integrals `eris` (from
  `$transform_integrals()`) and returns a list (t1 list, t2 list, ladder
  term or `NULL`) without changing the object.

- `$compute_correction(mf, nroots = NULL, eris = NULL, guess = NULL, if_gs = FALSE)`:

  Runs a canonical-reference ADC in the current frozen-natural-orbital
  space and stores the FNO corrections (`$delta_e_corr`, and `$delta_e`
  for excited states) on the object; returns `NULL`. Call after
  `$make_ss_rdm1()` and `$make_fno()`.

- `$compute_dyson_mo()`:

  Returns the Dyson orbitals of the IP or EA states from the last
  `$kernel()` call as a matrix (AOs x roots). For `method_type = \"ee\"`
  it fails in PySCF 2.15.0 (RecursionError).

- `$compute_energy(t2, eris)`:

  Returns the MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy
  from amplitudes `t2` and integrals `eris`, and prints it at verbose
  \>= 4.

- `$correct(e)`:

  Additively-corrected excitation energies e + delta_e

- `$correct_corr(e)`:

  Additively-corrected correlation energy e + delta_e_corr

- `$density_fit(auxbasis = NULL, with_df = NULL)`:

  Attaches a new density-fitting object (`$with_df`) with auxiliary
  basis `auxbasis` to this object in place and returns it; without
  `auxbasis` the mean-field object must itself be density-fitted,
  because its auxiliary basis is reused.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$dump_flags_gs(verbose = NULL)`:

  Prints the class name and the memory settings (`$max_memory`) to the
  output (verbose \>= 4) and returns the ADC object.

- `$ea_adc(nroots = 1L, guess = NULL, eris = NULL)`:

  Computes `nroots` electron-attachment (EA) ADC states from the
  ground-state amplitudes of `$kernel_gs()` and returns a list:
  energies, eigenvectors, spectroscopic factors, spectroscopic
  amplitudes (matrix, MOs x roots) and the solver object.

- `$ee_adc(nroots = 1L, guess = NULL, eris = NULL)`:

  Computes `nroots` excitation (EE) ADC states from the ground-state
  amplitudes of `$kernel_gs()` and returns a list: energies,
  eigenvectors, oscillator strengths, transition-moment arrays (roots x
  MOs x MOs) and the solver object.

- `$get_frozen_mask()`:

  Returns a logical vector over all MOs that is `FALSE` for the orbitals
  frozen by `$frozen` (a count or 0-based indices) and `TRUE` for the
  active ones.

- `$ip_adc(nroots = 1L, guess = NULL, eris = NULL)`:

  Computes `nroots` ionization (IP) ADC states from the ground-state
  amplitudes of `$kernel_gs()` and returns a list: energies,
  eigenvectors, spectroscopic factors, spectroscopic amplitudes (matrix,
  MOs x roots) and the solver object.

- `$ip_cvs_adc(nroots = 1L, guess = NULL, eris = NULL)`:

  Computes `nroots` core-ionized states with core-valence-separated
  IP-ADC (`$ncvs` core orbitals, must be set) from the amplitudes of
  `$kernel_gs()`; returns a list: energies, eigenvectors, spectroscopic
  factors, amplitudes and the solver object.

- `$kernel(nroots = 1L, guess = NULL, eris = NULL, thresh = 0.0001, pct_occ = NULL, nvir_act = NULL)`:

  Kernel function is the main driver of a method

- `$kernel_gs(eris = NULL, thresh = 0.0001, pct_occ = NULL, nvir_act = NULL)`:

  Builds ground-state frozen natural orbitals (kept by `thresh`,
  `pct_occ` or `nvir_act`), sets `$frozen`, `$mo_coeff` and `$mo_energy`
  to the truncated space, stores the correction `$delta_e_corr`, and
  returns `NULL`.

- `$make_fno(rdm1_ss, mf, thresh, pct_occ, nvir_act)`:

  Diagonalizes the virtual block of the density matrix `rdm1_ss`, keeps
  the natural orbitals selected by `thresh`, `pct_occ` or `nvir_act`,
  and replaces `$mo_coeff`, `$mo_energy` and `$frozen`; returns `NULL`.

- `$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)`:

  Returns a list of excited-state one-particle density matrices (MOs x
  MOs, one per root) from the last `$kernel()` call; `ao_repr = TRUE`
  gives AO-basis matrices. Fails after `$kernel()` of `adc_ADC2FNO` with
  frozen orbitals in PySCF 2.15.0.

- `$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)`:

  Returns the ground-state (reference) one-particle density matrix built
  from the ADC amplitudes as a matrix (MOs x MOs, trace = number of
  electrons); run `$kernel_gs()` or `$kernel()` first.

- `$make_ss_rdm1(nroots, guess, if_gs = FALSE)`:

  Runs a canonical ADC calculation (ground state only if `if_gs = TRUE`)
  and stores the state-specific density matrix `$rdm1_ss` (reference
  density plus that of state `$ref_state`) and `$e_corr_can`; returns
  `NULL`.

- `$transform_integrals()`:

  Transforms the in-memory two-electron integrals of the SCF object to
  the MO blocks needed by ADC and returns an integral object whose
  blocks (`$oooo`, `$ovvo`, `$ovvv`, ...) are arrays.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `delta_e`:

  list of floats. Additive correction to the excitation energies.
  (Installed default: `NULL`.)

- `delta_e_corr`:

  float. Additive correction to the ground state correlation energy.
  (Installed default: `NULL`.)

- `delta_e_qp`:

  float. Additive correction to the quasiparticle energies. (Installed
  default: `NULL`.)

- `if_ref_qp`:

  bool. When TRUE, ref_state counts quasiparticle states in IP/EA
  calculations, identified by spec. factor larger than is_qp, and
  delta_e_qp is computed. Default is FALSE. (Installed default:
  `FALSE`.)

- `is_qp`:

  float. Threshold for the spec. factor to determine whether an IP/EA
  state is a quasiparticle state. Default value is 0.5. (Installed
  default: `0.5`.)

- `e_can`:

  list of floats. Canonical ADC excitation energies. (Installed default:
  `NULL`.)

- `v_can`:

  array. Canonical ADC eigenvectors. (Installed default: `NULL`.)

- `p_can`:

  array. Canonical ADC spec. factor/oscillator strength. (Installed
  default: `NULL`.)

- `p_ssfno`:

  array. State-specific FNO ADC spec. factor/oscillator strength.
  (Installed default: `NULL`.)

- `e_corr_can`:

  float. Canonical ADC correlation energy. (Installed default: `NULL`.)

- `rdm1_ss`:

  array. State-specific one-particle reduced density matrix. (Installed
  default: `NULL`.)

- `ref_state`:

  int. Target state for the state-specific RDM1. ref_state = 0 (default)
  is the ground state; ref_state = n is the nth root, or the nth
  quasiparticle state in IP/EA when if_ref_qp is TRUE. (Installed
  default: `NULL`.)

- `trans_guess`:

  bool. Whether to use the canonical eigenvectors as the initial guess
  for the FNO ADC calculation. Only for IP and when the number of
  core-valence separation is 0. Default value is FALSE. (Installed
  default: `FALSE`.)

- `E`:

  (Installed default: `NULL`.)

- `P`:

  (Installed default: `NULL`.)

- `U`:

  (Installed default: `NULL`.)

- `X`:

  (Installed default: `NULL`.)

- `approx_trans_moments`:

  (Installed default: `FALSE`.)

- `async_io`:

  (Installed default: `TRUE`.)

- `blkmin`:

  (Installed default: `4`.)

- `chkfile`:

  Name of an HDF5 checkpoint file, copied from the SCF object
  (`mf$chkfile`). ADC objects do not write to it (they have no
  `$dump_chk()` method). \[Reconstructed based on pyscf source code,
  tested to work.\]

- `compute_properties`:

  (Installed default: `TRUE`.)

- `conv_tol`:

  (Installed default: `1e-08`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `eris`:

  (Installed default: `NULL`.)

- `evec_print_tol`:

  (Installed default: `0.1`.)

- `frozen`:

  (Installed default: `NULL`.)

- `if_heri_eris`:

  (Installed default: `FALSE`.)

- `if_naf`:

  (Installed default: `FALSE`.)

- `incore_complete`:

  (Installed default: `FALSE`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_memory`:

  (Installed default: `4000`.)

- `max_space`:

  (Installed default: `12`.)

- `memorymin`:

  (Installed default: `2000`.)

- `method`:

  (Installed default: `"adc(2)"`.)

- `method_type`:

  (Installed default: `"ip"`.)

- `naux`:

  (Installed default: `NULL`.)

- `ncvs`:

  (Installed default: `NULL`.)

- `scf_energy`:

  Reference (SCF) energy in Hartree: `mf$e_tot`. Only when `frozen` and
  `mo_coeff` are both given (and `mo_energy` is not), it is the
  Hartree-Fock energy recomputed with those orbitals. `$kernel_gs()`
  returns the ground-state correlation energy (also stored as `e_corr`);
  the ground-state total energy is `scf_energy + e_corr`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- `spec_factor_print_tol`:

  (Installed default: `0.1`.)

- `t1`:

  (Installed default: `NULL`.)

- `t2`:

  (Installed default: `NULL`.)

- `thresh_naf`:

  (Installed default: `0.01`.)

- `tol_residual`:

  (Installed default: `1e-05`.)

- `verbose`:

  (Installed default: `0`.)

- `with_df`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.adc.ADC2FNO` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Unrestricted ADC-based frozen natural orbital (FNO) generator.
    The open-shell OSFNO variant follows P. Pokhilko, D. Izmodenov, and
    A. I. Krylov, J. Chem. Phys. 152, 034105 (2020).
    See adc$radc_fno$RADC2FNO for the common FNO attributes.

    Attributes:
        if_osfno : bool
            Truncate the alpha and beta virtual spaces as natural-orbital pairs
            from the SVD of the singlet density, always keeping the virtual
            partners of the singly occupied orbitals. Default is FALSE.

## See also

[`pyscf.adc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.adc.md)
for an overview of all `adc` wrappers; `pyscf_import("adc")$ADC2FNO` for
direct access to the Python object.
