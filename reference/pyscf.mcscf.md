# The PySCF module mcscf: Multiconfigurational SCF (CASCI and CASSCF)

The Python module `pyscf.mcscf` itself is loaded with
`pyscf_import("mcscf")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.mcscf` has an R wrapper named
`mcscf_<Python name>` (40 for PySCF 2.15.0), each with its own help
page, listed below. The wrappers pass only the arguments you supply,
send whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`mcscf_CASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASCI.md),
[`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md)
and
[`mcscf_DFCASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_DFCASCI.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`mcscf_CASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASCI.md),
  [`mcscf_RCASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASCI.md):

  Complete active space configuration interaction (CASCI).

- [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md),
  [`mcscf_RCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md):

  Complete active space SCF (CASSCF).

- [`mcscf_DFCASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_DFCASCI.md):

  Density-fitted CASCI.

- [`mcscf_DFCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_DFCASSCF.md):

  Density-fitted CASSCF.

- [`mcscf_StateAverageFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageFCISolver.md):

  Mixin class that turns an FCI solver into a state-averaged solver.

- [`mcscf_StateAverageMCSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMCSCF.md):

  Mixin class for state-averaged CASCI/CASSCF objects.

- [`mcscf_StateAverageMCSCFSolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMCSCFSolver.md):

  Marker (tag) class that defines no attributes or methods of its own.

- [`mcscf_StateAverageMixFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMixFCISolver.md):

  State-averaged solver built from several FCI solvers (e.g.

- [`mcscf_StateAverageMixFCISolver_solver_args`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMixFCISolver_solver_args.md):

  Container that marks an argument as having one entry per FCI solver.

- [`mcscf_StateAverageMixFCISolver_state_args`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMixFCISolver_state_args.md):

  Container that marks an argument as having one entry per electronic
  state (e.g.

- [`mcscf_StateSpecificFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateSpecificFCISolver.md):

  Mixin class that turns an FCI solver into a state-specific solver.

- [`mcscf_UCASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASCI.md):

  Unrestricted CASCI.

- [`mcscf_UCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASSCF.md):

  Unrestricted CASSCF.

## Functions

- [`mcscf_approx_hessian`](https://akihav-utu.github.io/RPySCF/reference/mcscf_approx_hessian.md):

  Approximate the orbital hessian with density fitting integrals.

- [`mcscf_cas_natorb`](https://akihav-utu.github.io/RPySCF/reference/mcscf_cas_natorb.md):

  Natural orbitals in CAS space.

- [`mcscf_caslst_by_irrep`](https://akihav-utu.github.io/RPySCF/reference/mcscf_caslst_by_irrep.md):

  Given number of active orbitals for each irrep, return the orbital
  indices of active space.

- [`mcscf_density_fit`](https://akihav-utu.github.io/RPySCF/reference/mcscf_density_fit.md):

  Density fitting for a CASCI or CASSCF object.

- [`mcscf_get_fock`](https://akihav-utu.github.io/RPySCF/reference/mcscf_get_fock.md):

  Generalized Fock matrix in AO representation.

- [`mcscf_get_spin_square`](https://akihav-utu.github.io/RPySCF/reference/mcscf_get_spin_square.md):

  Computes the expectation value of the total spin squared, \<S^2\>,
  from the active-space...

- [`mcscf_make_natural_orbitals`](https://akihav-utu.github.io/RPySCF/reference/mcscf_make_natural_orbitals.md):

  Make natural orbitals from a general PySCF method object.

- [`mcscf_make_rdm1`](https://akihav-utu.github.io/RPySCF/reference/mcscf_make_rdm1.md):

  One-particle density matrix in AO representation.

- [`mcscf_make_rdm12`](https://akihav-utu.github.io/RPySCF/reference/mcscf_make_rdm12.md):

  Computes the spin-traced one- and two-particle density matrices of a
  spin-restricted...

- [`mcscf_make_rdm1s`](https://akihav-utu.github.io/RPySCF/reference/mcscf_make_rdm1s.md):

  Alpha and beta one-particle density matrices in AO representation.

- [`mcscf_make_spin_casdm1`](https://akihav-utu.github.io/RPySCF/reference/mcscf_make_spin_casdm1.md):

  Computes the one-particle spin density matrix of the active space from
  the spin-traced...

- [`mcscf_map2hf`](https://akihav-utu.github.io/RPySCF/reference/mcscf_map2hf.md):

  The overlap between the CASSCF optimized orbitals and the canonical HF
  orbitals.

- [`mcscf_newton`](https://akihav-utu.github.io/RPySCF/reference/mcscf_newton.md):

  Second-order (Newton) solver for a CASSCF object.

- [`mcscf_project_init_guess`](https://akihav-utu.github.io/RPySCF/reference/mcscf_project_init_guess.md):

  Project the given initial guess to the current CASSCF problem giving
  using a sequence...

- [`mcscf_project_init_guess_old`](https://akihav-utu.github.io/RPySCF/reference/mcscf_project_init_guess_old.md):

  Project the given initial guess to the current CASSCF problem.

- [`mcscf_select_mo_by_irrep`](https://akihav-utu.github.io/RPySCF/reference/mcscf_select_mo_by_irrep.md):

  Obsolete.

- [`mcscf_sort_mo`](https://akihav-utu.github.io/RPySCF/reference/mcscf_sort_mo.md):

  Pick orbitals for CAS space.

- [`mcscf_sort_mo_by_irrep`](https://akihav-utu.github.io/RPySCF/reference/mcscf_sort_mo_by_irrep.md):

  Given number of active orbitals for each irrep, construct the mo
  initial guess for CASSCF.

- [`mcscf_spin_square`](https://akihav-utu.github.io/RPySCF/reference/mcscf_spin_square.md):

  Spin square of the UHF-CASSCF wavefunction.

- [`mcscf_state_average`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average.md):

  State average over the energy.

- [`mcscf_state_average_`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_.md):

  Inplace version of state_average.

- [`mcscf_state_average_mix`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_mix.md):

  State-average CASSCF over multiple FCI solvers.

- [`mcscf_state_average_mix_`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_mix_.md):

  Inplace version of state_average.

- [`mcscf_state_specific_`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_specific_.md),
  [`mcscf_state_specific`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_specific_.md):

  For excited state.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("mcscf.addons")`: `addons`, `casci`, `casci_symm`,
`casci_uhf`, `chkfile`, `df`, `mc1step`, `mc1step_symm`, `mc1step_uhf`,
`mc2step`, `mc_ao2mo`, `newton_casscf`, `ucasci`, `umc1step`,
`umc_ao2mo`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
