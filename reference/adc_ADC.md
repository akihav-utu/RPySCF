# Ground state calculations (`pyscf.adc.ADC`)

Ground state calculations R interface to the Python object
`pyscf.adc.ADC`.

## Usage

``` r
adc_ADC(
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

  Molecular orbital coefficients used instead of `mf$mo_coeff`: for an
  RHF `mf` a matrix (AOs in rows), for a UHF or ROHF `mf` a list of two
  matrices (alpha, beta) or a 3-d array like `mf$mo_coeff` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md).
  Same meaning as in
  [`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md)
  (RHF) or
  [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md)
  (UHF, ROHF): orbital energies come from `mf` unless `frozen` is given,
  and with an ROHF `mf` `f_ov` is required as well. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  Occupation numbers used instead of `mf$mo_occ`: for an RHF `mf` a 1-d
  array (e.g. `c(2, 2, 0)`), for a UHF `mf` a 2-row matrix like
  `mf$mo_occ` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md);
  ignored for an ROHF `mf`. Same meaning as in
  [`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md)
  or
  [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md):
  it does not change the occupied orbitals unless `frozen` is given (UHF
  only). \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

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
  matrices in the orbitals `mo_coeff` (Hartree). Required when
  `mo_coeff` is given (error otherwise); with `mo_coeff = NULL` it is
  computed from the semicanonicalized ROHF orbitals, as in
  [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.adc.radc.RADC` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.adc.ADC` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ`,
`mo_energy`, `f_ov` and then sets the attributes given in `...`, the
same as
`pyscf_import("adc")$ADC(mf, frozen, mo_coeff, mo_occ, mo_energy, f_ov)$set(...)`.
Whole numbers given for `frozen` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.adc.radc.RADC` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$analyze`,
`$compute_amplitudes`, `$compute_dyson_mo`, `$compute_energy`,
`$density_fit`, `$dump_flags`, `$dump_flags_gs`, `$ea_adc`, `$ee_adc`,
`$get_frozen_mask`, `$ip_adc`, `$ip_cvs_adc`, `$kernel_gs`,
`$make_rdm1`, `$make_ref_rdm1`, `$transform_integrals` reconstructed
from the PySCF source code and tested to work.)

- `$analyze()`:

  Prints the eigenvector analysis and, if `$compute_properties` is
  `TRUE`, the spectroscopic factor or amplitude analysis of the states
  from the last `$kernel()` call (verbose \>= 4); returns `NULL`.

- `$compute_amplitudes(eris)`:

  Computes the ADC ground-state amplitudes from integrals `eris` (from
  `$transform_integrals()`) and returns a list (t1 list, t2 list, ladder
  term or `NULL`) without changing the object.

- `$compute_dyson_mo()`:

  Returns the Dyson orbitals of the IP or EA states from the last
  `$kernel()` call as a matrix (AOs x roots). For `method_type = \"ee\"`
  it fails in PySCF 2.15.0 (RecursionError).

- `$compute_energy(t2, eris)`:

  Returns the MP2 (ADC(2), ADC(2)-x) or MP3 (ADC(3)) correlation energy
  from amplitudes `t2` and integrals `eris`, and prints it at verbose
  \>= 4.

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

- `$kernel(nroots = 1L, guess = NULL, eris = NULL)`:

  Kernel function is the main driver of a method

- `$kernel_gs(eris = NULL)`:

  Computes the ADC ground-state (MPn) amplitudes and correlation energy
  without excited states, stores `$e_corr`, `$t1` and `$t2`, and returns
  them as a list.

- `$make_rdm1(with_frozen = TRUE, ao_repr = FALSE)`:

  Returns a list of excited-state one-particle density matrices (MOs x
  MOs, one per root) from the last `$kernel()` call; `ao_repr = TRUE`
  gives AO-basis matrices. Fails after `$kernel()` of
  [`adc_ADC2FNO`](https://akihav-utu.github.io/RPySCF/reference/adc_ADC2FNO.md)
  with frozen orbitals in PySCF 2.15.0.

- `$make_ref_rdm1(with_frozen = TRUE, ao_repr = FALSE)`:

  Returns the ground-state (reference) one-particle density matrix built
  from the ADC amplitudes as a matrix (MOs x MOs, trace = number of
  electrons); run `$kernel_gs()` or `$kernel()` first.

- `$transform_integrals()`:

  Transforms the in-memory two-electron integrals of the SCF object to
  the MO blocks needed by ADC and returns an integral object whose
  blocks (`$oooo`, `$ovvo`, `$ovvv`, ...) are arrays.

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

- `method`:

  string. nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3).
  Default is ADC(2). (Installed default: `"adc(2)"`.)

- `frozen`:

  NULL, int or iterables. Specifies frozen orbitals. If an integer is
  provided, the lowest-energy orbitals are frozen. If an iterable is
  provided, the specified (0-based) orbital indices are excluded from
  the calculation. Note, the `frozen` attribute is immutable and cannot
  be modified after object instantiation. (Installed default: `NULL`.)

- `naux`:

  int. Number of auxiliary basis functions for density fitting. Default
  is NULL. (Installed default: `NULL`.)

- `if_naf`:

  bool. Use natural auxiliary functions (NAF) for density fitting.
  Default is FALSE. (Installed default: `FALSE`.)

- `thresh_naf`:

  float. Threshold for the natural auxiliary functions. Default is 1e-2.
  (Installed default: `0.01`.)

- `eris`:

  object. Electron repulsion integrals in MO basis. Default is NULL.
  (Installed default: `NULL`.)

- `if_heri_eris`:

  bool. Save the ERIs in MO basis. Default is FALSE. (Installed default:
  `FALSE`.)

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

- `evec_print_tol`:

  (Installed default: `0.1`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_space`:

  (Installed default: `12`.)

- `memorymin`:

  (Installed default: `2000`.)

- `method_type`:

  (Installed default: `"ip"`.)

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

- `tol_residual`:

  (Installed default: `1e-05`.)

- `with_df`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.adc.ADC` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Ground state calculations

    Attributes:
        verbose : int
            Print level.  Default value equals to Mole$verbose
        max_memory : float or int
            Allowed memory in MB.  Default value equals to Mole$max_memory
        incore_complete : bool
            Avoid all I/O. Default is FALSE.
        method : string
            nth-order ADC method. Options are : ADC(2), ADC(2)-X, ADC(3). Default is ADC(2).
        frozen : NULL, int or iterables
            Specifies frozen orbitals.
            If an integer is provided, the lowest-energy orbitals are frozen.
            If an iterable is provided, the specified (0-based) orbital indices
            are excluded from the calculation.
            Note, the frozen attribute is immutable and cannot be modified
            after object instantiation.
        naux : int
            Number of auxiliary basis functions for density fitting. Default is NULL.
        if_naf : bool
            Use natural auxiliary functions (NAF) for density fitting. Default is FALSE.
        thresh_naf : float
            Threshold for the natural auxiliary functions. Default is 1e-2.
        eris : object
            Electron repulsion integrals in MO basis. Default is NULL.
        if_heri_eris : bool
            Save the ERIs in MO basis. Default is FALSE.

    Saved results

        e_corr : float
            MPn correlation correction
        e_tot : float
            Total energy (HF + correlation)
        t1, t2 :
            T amplitudes t1[i,a], t2[i,j,a,b]  (i,j in occ, a,b in virt)

    Examples:
        > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
        > mf <- scf_RHF(mol)$run()
        > myadc <- adc_UADC(mf)$run()

## See also

[`pyscf.adc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.adc.md)
for an overview of all `adc` wrappers; `pyscf_import("adc")$ADC` for
direct access to the Python object.
