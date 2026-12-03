# restricted CISD (`pyscf.ci.CISD`)

restricted CISD R interface to the Python object `pyscf.ci.CISD`.

## Usage

``` r
ci_CISD(mf, frozen = NULL, mo_coeff = NULL, mo_occ = NULL, ...)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and `ci_CISD` need a Hartree-Fock object (an error for a Kohn-Sham
  one; convert it with `mf$to_hf()`). \[Reconstructed based on pyscf
  source code, tested to work.\]

- frozen:

  int or list. If integer is given, the inner-most orbitals are frozen
  from CI amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in CI calculation.
  See the examples in section 'PySCF documentation'. PySCF default:
  `NULL`.

- mo_coeff:

  Matrix of orbital coefficients (AOs in rows) used instead of
  `mf$mo_coeff`; the first columns, as many as there are positive
  entries in `mo_occ`, are the occupied orbitals. The integrals and the
  Fock matrix (rebuilt from the density of `mo_coeff` and `mo_occ`) are
  transformed into these orbitals, so they need not be canonical:
  rotations among the occupied (or among the virtual) orbitals leave the
  correlation energy unchanged. For a UHF `mf`: a list of two matrices
  (alpha, beta) or a 3-d array like `mf$mo_coeff` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- mo_occ:

  1-d array of occupation numbers (2 occupied, 0 virtual) used instead
  of `mf$mo_occ`, e.g. `c(2, 2, 0)`. The number of positive entries is
  the number of occupied orbitals (the first columns of `mo_coeff`);
  with `mo_coeff` it also gives the density from which the Fock matrix
  is built. For a UHF `mf`: a 2-row matrix (alpha, beta; entries 1 or 0)
  like `mf$mo_occ` of
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.ci.cisd.RCISD` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.ci.CISD` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen`, `mo_coeff`, `mo_occ` and
then sets the attributes given in `...`, the same as
`pyscf_import("ci")$CISD(mf, frozen, mo_coeff, mo_occ)$set(...)`. Whole
numbers given for `frozen` are sent as Python `int`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.ci.cisd.RCISD` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`,
`$amplitudes_to_cisdvec`, `$ao2mo`, `$cisd`, `$cisdvec_to_amplitudes`,
`$density_fit`, `$dump_chk`, `$dump_flags`, `$get_e_hf`, `$get_nmo`,
`$get_nocc`, `$nuc_grad_method` reconstructed from the PySCF source code
and tested to work; of `$from_fcivec`, `$to_fcivec` taken from the PySCF
help prose of the function the method calls.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$Gradients(...)`:

  Creates the nuclear-gradient object for this method, as
  `$nuc_grad_method()` does; its `$kernel()` returns the energy gradient
  as a matrix with one row per atom and columns x, y, z (Hartree/Bohr).

- `$PCM(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$amplitudes_to_cisdvec(c0, c1, c2)`:

  Packs the reference coefficient `c0`, singles `c1` (occupied x virtual
  matrix) and doubles `c2` (occ x occ x vir x vir array) into one CISD
  vector; the inverse of `$cisdvec_to_amplitudes()`.

- `$ao2mo(mo_coeff = NULL)`:

  Transforms the two-electron integrals to the molecular orbitals
  `mo_coeff` (default: the active orbitals of the object) and returns an
  ERIs object with the needed integral blocks as fields (e.g. `$ovov`,
  or `$pppp` for CCSDT/CCSDTQ) and `$fock`.

- `$as_scanner()`:

  Generating a scanner/solver for CISD PES

- `$cisd(ci0 = NULL, eris = NULL)`:

  Solves the CISD equations (like `$kernel()`), stores `$e_hf`,
  `$converged`, `$e_corr` and `$ci`, and returns a list of the
  correlation energy and the CI vector.

- `$cisdvec_to_amplitudes(civec, nmo = NULL, nocc = NULL, copy = TRUE)`:

  Unpacks a CISD vector into a list of the reference coefficient
  (number), singles (occupied x virtual matrix) and doubles (occ x occ x
  vir x vir array), using `$nmo` and `$nocc` by default.

- `$contract(civec, eris)`:

  Application of CISD hamiltonian onto civec

- `$ddCOSMO(solvent_obj = NULL, dm = NULL)`:

  A wrapper of solvent model for post-SCF methods (CC, CI, MP etc.)

- `$density_fit()`:

  Not implemented for this class in PySCF 2.15.0; calling it raises an
  error.

- `$dump_chk(ci = NULL, frozen = NULL, mo_coeff = NULL, mo_occ = NULL)`:

  Saves the correlation energy, the amplitudes (the CI vector for CISD)
  and the `frozen` setting to the HDF5 file named in `chkfile` and
  returns `NULL`; if `chkfile` is empty, nothing is written and the
  object is returned.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$from_fcivec(fcivec, norb = NULL, nelec = NULL)`:

  Extract CISD coefficients from FCI coefficients

- `$get_e_hf(mo_coeff = NULL)`:

  Returns the Hartree-Fock reference energy in Hartree: `e_tot` of the
  converged mean-field object, or the HF energy recomputed for the
  orbitals `mo_coeff` when other orbitals are given.

- `$get_frozen_mask()`:

  Get boolean mask for the restricted reference orbitals

- `$get_init_guess(eris = NULL, nroots = 1L, diag = NULL)`:

  MP2 energy and MP2 initial guess(es) for CISD coefficients

- `$get_nmo()`:

  Returns the number of active (not frozen) molecular orbitals as an
  integer.

- `$get_nocc()`:

  Returns the number of active (not frozen) occupied molecular orbitals
  as an integer.

- `$kernel(ci0 = NULL, eris = NULL)`:

  Kernel function is the main driver of a method

- `$make_diagonal(eris)`:

  Return diagonal of CISD hamiltonian in Slater determinant basis

- `$make_rdm1(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)`:

  Spin-traced one-particle density matrix in MO basis (the
  occupied-virtual blocks from the orbital response contribution are not
  included)

- `$make_rdm2(civec = NULL, nmo = NULL, nocc = NULL, ao_repr = FALSE)`:

  Spin-traced two-particle density matrix in MO basis

- `$nuc_grad_method()`:

  Returns a new nuclear-gradient object for this method; its `$kernel()`
  returns the energy gradient as a matrix with one row per atom and
  columns x, y, z (Hartree/Bohr).

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$to_fcivec(cisdvec, norb = NULL, nelec = NULL, frozen = NULL)`:

  Convert CISD coefficients to FCI coefficients

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$trans_rdm1(cibra, ciket, nmo = NULL, nocc = NULL)`:

  Spin-traced one-particle transition density matrix in MO basis

- `$vector_size()`:

  The size of the vector which was returned from `amplitudes_to_cisdvec`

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

  float. converge threshold. Default is 1e-9. (Installed default:
  `1e-09`.)

- `max_cycle`:

  int. max number of iterations. Default is 50. (Installed default:
  `50`.)

- `max_space`:

  int. Davidson diagonalization space size. Default is 12. (Installed
  default: `12`.)

- `direct`:

  bool. AO-direct CISD. Default is FALSE. (Installed default: `FALSE`.)

- `async_io`:

  bool. Allow for asynchronous function execution. Default is TRUE.
  (Installed default: `TRUE`.)

- `frozen`:

  int or list. If integer is given, the inner-most orbitals are frozen
  from CI amplitudes. Given the orbital indices (0-based) in a list,
  both occupied and virtual orbitals can be frozen in CI calculation.
  See the examples in section 'PySCF documentation'. (Installed default:
  `NULL`.)

- `chkfile`:

  Name of the HDF5 checkpoint file of this calculation. It starts as the
  file of the SCF object (`mf$chkfile`), so the results go into the same
  file as the SCF results; `NULL` writes nothing. `$kernel()` does not
  write to it; `$dump_chk()` writes the correlation energy and the CI
  vector (group `"cisd"`; `"ccsd"` for QCISD). \[Reconstructed based on
  pyscf source code, tested to work.\]

- `ci`:

  (Installed default: `NULL`.)

- `converged`:

  (Installed default: `FALSE`.)

- `e_corr`:

  (Installed default: `NULL`.)

- `e_hf`:

  (Installed default: `NULL`.)

- `emp2`:

  (Installed default: `NULL`.)

- `level_shift`:

  (Installed default: `0.001`.)

- `lindep`:

  (Installed default: `1e-14`.)

- `nroots`:

  (Installed default: `1`.)

## PySCF documentation

Docstring of `pyscf.ci.CISD` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    restricted CISD

    Attributes:
        verbose : int
            Print level.  Default value equals to Mole$verbose
        max_memory : float or int
            Allowed memory in MB.  Default value equals to
            Mole$max_memory
        conv_tol : float
            converge threshold.  Default is 1e-9.
        max_cycle : int
            max number of iterations.  Default is 50.
        max_space : int
            Davidson diagonalization space size.  Default is 12.
        direct : bool
            AO-direct CISD. Default is FALSE.
        async_io : bool
            Allow for asynchronous function execution. Default is TRUE.
        frozen : int or list
            If integer is given, the inner-most orbitals are frozen from CI
            amplitudes.  Given the orbital indices (0-based) in a list, both
            occupied and virtual orbitals can be frozen in CI calculation.

            > mol <- gto_M(atom = "H 0 0 0; F 0 0 1.1", basis = "ccpvdz")
            > mf <- scf_RHF(mol)$run()
            > # freeze 2 core orbitals
            > myci <- ci_CISD(mf)$set(frozen = 2L)$run()
            > # freeze 2 core orbitals and 3 high lying unoccupied orbitals
            > myci$set(frozen = c(0L, 1L, 16L, 17L, 18L))$run()

    Saved results

        converged : bool
            CISD converged or not
        e_corr : float
            CISD correlation correction
        e_tot : float
            Total CCSD energy (HF + correlation)
        ci :
            CI wavefunction coefficients

## See also

[`pyscf.ci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.ci.md)
for an overview of all `ci` wrappers; `pyscf_import("ci")$CISD` for
direct access to the Python object.
