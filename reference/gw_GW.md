# GW approximation (frequency integration 'ac', 'cd' or 'exact') (`pyscf.gw.GW`)

Creates a G0W0 object for quasiparticle energies; `freq_int` selects the
class (GWAC, GWCD or GWExact). `"ac"` and `"cd"` work with RHF and RKS
objects, `"exact"` only with RKS objects (its `$kernel()` fails for
RHF). GHF/GKS objects give an error, and so do UHF/UKS objects with
`"cd"` or `"exact"`; with `"ac"` PySCF 2.15.0 returns the restricted
GWAC class for UHF/UKS objects, whose `$kernel()` then fails. Run it
with `$kernel()`; the quasiparticle energies (Hartree) are then in
`$mo_energy`. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.gw.GW`.

## Usage

``` r
gw_GW(mf, freq_int = "ac", frozen = NULL, tdmf = NULL, ...)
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

- freq_int:

  Character (case-insensitive). Frequency treatment: `"ac"` (analytic
  continuation), `"cd"` (contour deformation) or `"exact"` (full RPA
  excitations). \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `"ac"`.

- frozen:

  Frozen orbitals: an integer `n` freezes the `n` lowest orbitals; an
  integer vector gives the 0-based indices of the frozen orbitals.
  `NULL` keeps all orbitals active. In PySCF 2.15.0 only
  `freq_int = "ac"` supports frozen orbitals (`$kernel()` gives an error
  for `"cd"` and `"exact"`). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- tdmf:

  Used only with `freq_int = "exact"`: a TDDFT/RPA object of the same
  Kohn-Sham `mf` supplying the excitation energies and vectors. `NULL`
  makes `$kernel()` create and run
  [`tdscf_dRPA`](https://akihav-utu.github.io/RPySCF/reference/tdscf_dRPA.md)
  with all occupied-virtual states. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.gw.gw_ac.GWAC` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gw.GW`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `freq_int`, `frozen`, `tdmf` and
then sets the attributes given in `...`, the same as
`pyscf_import("gw")$GW(mf, freq_int, frozen, tdmf)$set(...)`. Whole
numbers given for `frozen` are sent as Python `int`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.gw.gw_ac.GWAC` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_flags`,
`$get_nmo`, `$get_nocc` reconstructed from the PySCF source code and
tested to work.)

- `$ao2mo(mo_coeff = NULL)`:

  Transform density-fitting integral from AO to MO

- `$dump_flags()`:

  Writes the main settings of the object (thresholds, orbital counts and
  similar) to the output log when `verbose` is 4 or higher; returns
  `NULL`.

- `$energy_tot()`:

  Compute GW total energy according to Galitskii-Migdal formula

- `$get_ef(mo_energy = NULL)`:

  Get Fermi level

- `$get_frozen_mask()`:

  Get boolean mask for the restricted reference orbitals

- `$get_nmo()`:

  Returns the number of active (not frozen) molecular orbitals as an
  integer.

- `$get_nocc()`:

  Returns the number of active (not frozen) occupied molecular orbitals
  as an integer.

- `$get_sigma_exchange(mo_coeff)`:

  Get exchange self-energy (EXX)

- `$initialize_df(auxbasis = NULL)`:

  Initialize density fitting

- `$kernel()`:

  Do one-shot GW calculation using analytical continuation

- `$loop_ao2mo(mo_coeff = NULL, ijslice = NULL, blksize = NULL)`:

  Transform density-fitting integral from AO to MO by block

- `$make_gf(omega, eta = 0.0, mode = "dyson")`:

  Get G0W0 Green's function by AC fitting

- `$make_rdm1(ao_repr = FALSE, mode = "linear")`:

  Get GW density matrix from G(it=0)

- `$setup_evaluation_grid(fallback_freqs = NULL, fallback_wts = NULL)`:

  Set up self-energy grid, aka freqs2, aka gw\$freqs

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `Lpq`:

  (Installed default: `NULL`.)

- `ac`:

  (Installed default: `"pade"`.)

- `ac_idx`:

  (Installed default: `NULL`.)

- `ac_iw_cutoff`:

  (Installed default: `5.0`.)

- `ac_pade_npts`:

  (Installed default: `18`.)

- `ac_pade_step_ratio`:

  Ratio of the final to the initial step size of the frequency points
  used in the Pade approximation of the analytic continuation
  (`ac = "pade"`); default 2/3. For an SCF object with smearing
  `$kernel()` sets it to 5/6. \[Reconstructed based on pyscf source
  code, tested to work.\]

- `ac_pes_disp`:

  (Installed default: `FALSE`.)

- `ac_pes_maxiter`:

  (Installed default: `200`.)

- `ac_pes_mmax`:

  (Installed default: `6`.)

- `acobj`:

  (Installed default: `NULL`.)

- `auxbasis`:

  (Installed default: `NULL`.)

- `ef`:

  (Installed default: `NULL`.)

- `eta`:

  (Installed default: `0.005`.)

- `freqs`:

  (Installed default: `NULL`.)

- `frozen`:

  (Installed default: `NULL`.)

- `fullsigma`:

  (Installed default: `FALSE`.)

- `max_memory`:

  (Installed default: `4000`.)

- `nw`:

  (Installed default: `100`.)

- `nw2`:

  (Installed default: `NULL`.)

- `orbs`:

  (Installed default: `NULL`.)

- `orbs_frz`:

  (Installed default: `NULL`.)

- `outcore`:

  (Installed default: `FALSE`.)

- `qpe_linearized`:

  (Installed default: `FALSE`.)

- `qpe_max_iter`:

  (Installed default: `100`.)

- `qpe_tol`:

  (Installed default: `1e-06`.)

- `rdm`:

  (Installed default: `FALSE`.)

- `segsize`:

  (Installed default: `100`.)

- `sigmaI`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

- `vhf_df`:

  (Installed default: `FALSE`.)

- `vk`:

  (Installed default: `NULL`.)

- `vxc`:

  (Installed default: `NULL`.)

- `writefile`:

  (Installed default: `0`.)

- `wts`:

  (Installed default: `NULL`.)

## See also

[`pyscf.gw`](https://akihav-utu.github.io/RPySCF/reference/pyscf.gw.md)
for an overview of all `gw` wrappers; `pyscf_import("gw")$GW` for direct
access to the Python object.
