# The PySCF module scf: Hartree-Fock and other self-consistent field methods

`scf` is the Python module `pyscf.scf` itself. Any of its attributes is
reached with `$` and its Python name, e.g. `scf$RHF(...)`. Hartree-Fock
(restricted, unrestricted, restricted open-shell, generalized,
relativistic) and the Kohn-Sham shortcuts, plus solvers, convergence
aids and conversions for SCF objects.

## Usage

``` r
scf
```

## Format

A Python module object (class `python.builtin.module`).

## Details

Every public function and class of `pyscf.scf` has an R wrapper named
`scf_<Python name>` (55 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
and
[`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## SCF methods

- [`scf_DHF`](https://akihav-utu.github.io/RPySCF/reference/scf_DHF.md):

  Dirac-Hartree-Fock (four-component relativistic Hartree-Fock).

- [`scf_DKS`](https://akihav-utu.github.io/RPySCF/reference/scf_DKS.md):

  Dirac-Kohn-Sham (four-component relativistic DFT).

- [`scf_GHF`](https://akihav-utu.github.io/RPySCF/reference/scf_GHF.md):

  Generalized Hartree-Fock.

- [`scf_GKS`](https://akihav-utu.github.io/RPySCF/reference/scf_GKS.md):

  Generalized Kohn-Sham.

- [`scf_HF`](https://akihav-utu.github.io/RPySCF/reference/scf_HF.md):

  Hartree-Fock: RHF or UHF chosen from the spin.

- [`scf_KS`](https://akihav-utu.github.io/RPySCF/reference/scf_KS.md):

  Kohn-Sham: RKS or UKS chosen from the spin.

- [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md):

  Restricted Hartree-Fock.

- [`scf_RKS`](https://akihav-utu.github.io/RPySCF/reference/scf_RKS.md):

  Restricted Kohn-Sham.

- [`scf_ROHF`](https://akihav-utu.github.io/RPySCF/reference/scf_ROHF.md):

  Restricted open-shell Hartree-Fock.

- [`scf_ROKS`](https://akihav-utu.github.io/RPySCF/reference/scf_ROKS.md):

  Restricted open-shell Kohn-Sham.

- [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md):

  Unrestricted Hartree-Fock.

- [`scf_UKS`](https://akihav-utu.github.io/RPySCF/reference/scf_UKS.md):

  Unrestricted Kohn-Sham.

- [`scf_X2C`](https://akihav-utu.github.io/RPySCF/reference/scf_X2C.md),
  [`scf_X2C_HF`](https://akihav-utu.github.io/RPySCF/reference/scf_X2C.md):

  X2C Hartree-Fock.

## Solvers, approximations and relativistic corrections

- [`scf_density_fit`](https://akihav-utu.github.io/RPySCF/reference/scf_density_fit.md):

  Density-fitting (resolution of the identity) approximation for an SCF
  object.

- [`scf_fast_newton`](https://akihav-utu.github.io/RPySCF/reference/scf_fast_newton.md):

  This is a wrap function which combines several operations.

- [`scf_newton`](https://akihav-utu.github.io/RPySCF/reference/scf_newton.md):

  Second-order (Newton) SCF solver.

- [`scf_sfx2c1e`](https://akihav-utu.github.io/RPySCF/reference/scf_sfx2c1e.md),
  [`scf_sfx2c`](https://akihav-utu.github.io/RPySCF/reference/scf_sfx2c1e.md):

  spin-free (the scalar part) X2C with 1-electron X-matrix.

- [`scf_smearing`](https://akihav-utu.github.io/RPySCF/reference/scf_smearing.md):

  Fractional occupations by Fermi or Gaussian smearing.

- [`scf_smearing_`](https://akihav-utu.github.io/RPySCF/reference/scf_smearing_.md):

  Fractional occupations by smearing, modifying the SCF object in place.

## Convergence aids and occupation control

- [`scf_dynamic_level_shift_`](https://akihav-utu.github.io/RPySCF/reference/scf_dynamic_level_shift_.md),
  [`scf_dynamic_level_shift`](https://akihav-utu.github.io/RPySCF/reference/scf_dynamic_level_shift_.md):

  Dynamically change the level shift in each SCF cycle.

- [`scf_dynamic_occ_`](https://akihav-utu.github.io/RPySCF/reference/scf_dynamic_occ_.md),
  [`scf_dynamic_occ`](https://akihav-utu.github.io/RPySCF/reference/scf_dynamic_occ_.md):

  Dynamically adjust the occupancy to avoid degeneracy between HOMO and
  LUMO.

- [`scf_float_occ_`](https://akihav-utu.github.io/RPySCF/reference/scf_float_occ_.md),
  [`scf_dynamic_sz_`](https://akihav-utu.github.io/RPySCF/reference/scf_float_occ_.md),
  [`scf_float_occ`](https://akihav-utu.github.io/RPySCF/reference/scf_float_occ_.md):

  For UHF, allowing the Sz value being changed during SCF iteration.

- [`scf_follow_state_`](https://akihav-utu.github.io/RPySCF/reference/scf_follow_state_.md),
  [`scf_follow_state`](https://akihav-utu.github.io/RPySCF/reference/scf_follow_state_.md):

  Follow an electronic state by maximum overlap with given orbitals.

- [`scf_frac_occ_`](https://akihav-utu.github.io/RPySCF/reference/scf_frac_occ_.md),
  [`scf_frac_occ`](https://akihav-utu.github.io/RPySCF/reference/scf_frac_occ_.md):

  Addons for SCF methods to assign fractional occupancy for degenerated
  occupied HOMOs.

- [`scf_mom_occ_`](https://akihav-utu.github.io/RPySCF/reference/scf_mom_occ_.md),
  [`scf_mom_occ`](https://akihav-utu.github.io/RPySCF/reference/scf_mom_occ_.md):

  Use the initial maximum overlap method (IMOM) to determine orbital
  occupations.

- [`scf_remove_linear_dep_`](https://akihav-utu.github.io/RPySCF/reference/scf_remove_linear_dep_.md),
  [`scf_remove_linear_dep`](https://akihav-utu.github.io/RPySCF/reference/scf_remove_linear_dep_.md):

  Remove linear dependencies of the basis in an SCF object.

## DIIS extrapolation

- [`scf_ADIIS`](https://akihav-utu.github.io/RPySCF/reference/scf_ADIIS.md):

  Ref: JCP 132, 054109 (2010); DOI:10.1063/1.3304922.

- [`scf_CDIIS`](https://akihav-utu.github.io/RPySCF/reference/scf_CDIIS.md),
  [`scf_DIIS`](https://akihav-utu.github.io/RPySCF/reference/scf_CDIIS.md):

  Direct inversion in the iterative subspace method.

- [`scf_EDIIS`](https://akihav-utu.github.io/RPySCF/reference/scf_EDIIS.md):

  SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195.

## Conversion and projection between SCF objects and bases

- [`scf_convert_to_ghf`](https://akihav-utu.github.io/RPySCF/reference/scf_convert_to_ghf.md):

  Convert the given mean-field object to the generalized HF/KS object.

- [`scf_convert_to_rhf`](https://akihav-utu.github.io/RPySCF/reference/scf_convert_to_rhf.md):

  Convert the given mean-field object to the restricted HF/KS object.

- [`scf_convert_to_uhf`](https://akihav-utu.github.io/RPySCF/reference/scf_convert_to_uhf.md):

  Convert the given mean-field object to the unrestricted HF/KS object.

- [`scf_project_dm_nr2nr`](https://akihav-utu.github.io/RPySCF/reference/scf_project_dm_nr2nr.md):

  Project density matrix representation from basis set 1 (mol1) to basis
  set 2 (mol2).

- [`scf_project_dm_nr2r`](https://akihav-utu.github.io/RPySCF/reference/scf_project_dm_nr2r.md):

  Project density matrix representation from basis set 1 (mol1) to basis
  set 2 (mol2).

- [`scf_project_dm_r2r`](https://akihav-utu.github.io/RPySCF/reference/scf_project_dm_r2r.md):

  Project density matrix representation from basis set 1 (mol1) to basis
  set 2 (mol2).

- [`scf_project_mo_nr2nr`](https://akihav-utu.github.io/RPySCF/reference/scf_project_mo_nr2nr.md):

  Project orbital coefficients from basis set 1 (C1 for mol1) to basis
  set 2 (C2 for mol2).

- [`scf_project_mo_nr2r`](https://akihav-utu.github.io/RPySCF/reference/scf_project_mo_nr2r.md):

  Project orbital coefficients from basis set 1 (C1 for mol1) to basis
  set 2 (C2 for mol2).

- [`scf_project_mo_r2r`](https://akihav-utu.github.io/RPySCF/reference/scf_project_mo_r2r.md):

  Project orbital coefficients from basis set 1 (C1 for mol1) to basis
  set 2 (C2 for mol2).

## Initial guesses, orthogonalization and analysis

- [`scf_canonical_orth_`](https://akihav-utu.github.io/RPySCF/reference/scf_canonical_orth_.md):

  Löwdin's canonical orthogonalization.

- [`scf_get_ghf_orbspin`](https://akihav-utu.github.io/RPySCF/reference/scf_get_ghf_orbspin.md):

  Spin of each GHF orbital when the GHF orbitals are converted from
  RHF/UHF orbitals.

- [`scf_get_init_guess`](https://akihav-utu.github.io/RPySCF/reference/scf_get_init_guess.md):

  Generate density matrix for initial guess.

- [`scf_partial_cholesky_orth_`](https://akihav-utu.github.io/RPySCF/reference/scf_partial_cholesky_orth_.md):

  Partial Cholesky orthogonalization for curing overcompleteness.

- [`scf_pivoted_cholesky`](https://akihav-utu.github.io/RPySCF/reference/scf_pivoted_cholesky.md):

  Performs a Cholesky factorization of A with full pivoting.

- [`scf_spin_square`](https://akihav-utu.github.io/RPySCF/reference/scf_spin_square.md):

  Spin square and multiplicity of UHF determinant.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("scf.addons")`: `addons`, `atom_hf`, `chkfile`,
`cphf`, `dhf`, `diis`, `dispersion`, `gcp`, `ghf`, `ghf_symm`, `hf`,
`hf_symm`, `jk`, `rhf`, `rhf_symm`, `rohf`, `stability`, `ucphf`, `uhf`,
`uhf_symm`.

## Constants

Module-level constants, read as `scf$NAME`: `CHOLESKY_THRESHOLD`,
`FORCE_PIVOTED_CHOLESKY`, `SMEARING_METHOD`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).

## Examples

``` r
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g", verbose = 0)
# Python: scf.RHF(mol).run().e_tot
scf$RHF(mol)$run()$e_tot
#> [1] -75.98395
# wrapper with attributes, then a modifier from scf.addons
mf <- scf_density_fit(scf_RHF(mol, conv_tol = 1e-10))
mf$kernel()
#> [1] -75.98394
```
