# density-fitted ROMP2 with semi-canonicalized ROHF orbitals (`pyscf.mp.ROMP2`)

density-fitted ROMP2 with semi-canonicalized ROHF orbitals R interface
to the Python object `pyscf.mp.ROMP2`.

## Usage

``` r
mp_ROMP2(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...)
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

  Not supported: any value other than `NULL` raises an error, because
  the ROHF orbitals are always semicanonicalized. \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- mo_occ:

  Not supported: any value other than `NULL` raises an error, because
  the ROHF orbitals are always semicanonicalized. \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mp.romp2.ROMP2` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mp.ROMP2` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ` and
then sets the attributes given in `...`, the same as
`pyscf_import("mp")$ROMP2(mf, frozen, mo_coeff, mo_occ)$set(...)`. Whole
numbers given for `frozen` are sent as Python `int`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mp.romp2.ROMP2` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`, `$ao2mo`,
`$density_fit`, `$dump_flags`, `$get_nmo`, `$get_nocc`, `$init_amps`,
`$kernel`, `$nuc_grad_method`, `$set_frozen` reconstructed from the
PySCF source code and tested to work.)

- `$Gradients(...)`:

  Returns a UMP2 gradient object (`pyscf.grad.ump2.Gradients`), but its
  `$kernel()` fails for ROMP2 in PySCF 2.15.0 (error in an array
  operation), so ROMP2 nuclear gradients are not available.

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for MP2 PES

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

  UMP2 energy including the first-order singles (T1) contribution

- `$get_e_hf(mo_coeff = NULL)`:

  HF energy of the ROHF reference

- `$get_frozen_mask()`:

  Get boolean mask for the unrestricted reference orbitals

- `$get_nmo()`:

  Returns the numbers of active (not frozen) alpha and beta molecular
  orbitals as a list of two integers.

- `$get_nocc()`:

  Returns the numbers of active (not frozen) occupied alpha and beta
  molecular orbitals as a list of two integers.

- `$init_amps(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)`:

  Computes the ROMP2 correlation energy (doubles plus singles
  correction) and t2 amplitudes in the current orbitals without storing
  them, and returns a list of the energy and the t2 arrays (alpha-alpha,
  alpha-beta, beta-beta).

- `$kernel(mo_energy = NULL, mo_coeff = NULL, eris = NULL, with_t2 = TRUE)`:

  Semi-canonicalizes the ROHF orbitals (storing `$mo_coeff`,
  `$mo_energy`, `$mo_occ`, `$fock_semi`), runs MP2 with the singles
  correction, and returns a list of the correlation energy and the
  alpha-alpha, alpha-beta, beta-beta t2 arrays. Supplied orbitals are
  ignored with a warning.

- `$make_fno(thresh = 1e-06, pct_occ = NULL, nvir_act = NULL, t2 = NULL, eris = NULL)`:

  Frozen natural orbitals

- `$make_rdm1(t2 = NULL, ao_repr = FALSE, with_frozen = TRUE)`:

  One-particle spin density matrices dm1a, dm1b in MO basis

- `$make_rdm2(t2 = NULL, ao_repr = FALSE)`:

  Two-particle spin density matrices dm2aa, dm2ab, dm2bb in MO basis

- `$nuc_grad_method()`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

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

- `$update_amps(t2, eris)`:

  Update non-canonical MP2 amplitudes (T1 and T2)

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `include_singles`:

  bool. Whether to include the second-order singles correction. Default
  value is TRUE. (Installed default: `TRUE`.)

- `conv_tol`:

  (Installed default: `1e-07`.)

- `conv_tol_normt`:

  (Installed default: `1e-05`.)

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

- `frozen`:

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

Docstring of `pyscf.mp.ROMP2` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    density-fitted ROMP2 with semi-canonicalized ROHF orbitals

    Saved results

        e_corr : float
            ROMP2 correlation correction (doubles + singles)
        e_corr_ss/os : float
            Same-spin and opposite-spin component of the doubles correlation
            energy (the singles correction is not included in either component)
        e_corr_singles : float
            Second-order singles correction of the semi-canonical formalism
        e_tot : float
            Total ROMP2 energy (HF + correlation)
        t2 :
            T amplitudes t2[i,j,a,b]  (i,j in occ, a,b in virt)

    Attributes:
        include_singles : bool
            Whether to include the second-order singles correction.
            Default value is TRUE.
        with_df : DF object
            Density fitting object used for the 3-center integrals.

## See also

[`pyscf.mp`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mp.md)
for an overview of all `mp` wrappers; `pyscf_import("mp")$ROMP2` for
direct access to the Python object.
