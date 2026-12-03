# Index of the PySCF modules wrapped by RPySCF

The top level of each listed PySCF module is wrapped: every public
function and class has an R function named `<module>_<Python name>`,
e.g.
[`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
for `pyscf.dft.RKS`. Each module has an overview page listing its
wrappers. Anything not wrapped (submodules such as `pyscf.scf.hf`,
modules not listed here such as `pyscf.lib`) is reached with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md).

## Wrapped modules (PySCF 2.15.0)

- [`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md):

  Molecular structure (gto) (103 wrappers).

- [`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md):

  Self-consistent field methods (scf) (55 wrappers).

- [`pyscf.adc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.adc.md):

  Algebraic diagrammatic construction (ADC) for ionization and excited
  states (4 wrappers).

- [`pyscf.agf2`](https://akihav-utu.github.io/RPySCF/reference/pyscf.agf2.md):

  Auxiliary second-order Green's function perturbation theory (AGF2) (6
  wrappers).

- [`pyscf.ao2mo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.ao2mo.md):

  Integral transformation from atomic to molecular orbitals (7
  wrappers).

- [`pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md):

  Coupled-cluster methods (13 wrappers).

- [`pyscf.ci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.ci.md):

  Configuration interaction (CISD) (6 wrappers).

- [`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md):

  Density fitting (11 wrappers).

- [`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md):

  Density functional theory (Kohn-Sham) (32 wrappers).

- [`pyscf.eph`](https://akihav-utu.github.io/RPySCF/reference/pyscf.eph.md):

  Electron-phonon matrix elements (1 wrapper).

- [`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md):

  Full configuration interaction solvers (11 wrappers).

- [`pyscf.geomopt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.geomopt.md):

  Geometry optimization (2 wrappers).

- [`pyscf.grad`](https://akihav-utu.github.io/RPySCF/reference/pyscf.grad.md):

  Analytical nuclear gradients (10 wrappers).

- [`pyscf.gw`](https://akihav-utu.github.io/RPySCF/reference/pyscf.gw.md):

  GW approximation (1 wrapper).

- [`pyscf.hessian`](https://akihav-utu.github.io/RPySCF/reference/pyscf.hessian.md):

  Analytical nuclear Hessians (3 wrappers).

- [`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md):

  Orbital localization and local orbitals (15 wrappers).

- [`pyscf.mcpdft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcpdft.md):

  Multiconfiguration pair-density functional theory (MC-PDFT) (7
  wrappers).

- [`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md):

  Multiconfigurational SCF (CASCI and CASSCF) (40 wrappers).

- [`pyscf.md`](https://akihav-utu.github.io/RPySCF/reference/pyscf.md.md):

  Molecular dynamics (2 wrappers).

- [`pyscf.mp`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mp.md):

  Moller-Plesset perturbation theory (5 wrappers).

- [`pyscf.mrpt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mrpt.md):

  Multireference perturbation theory (NEVPT2) (3 wrappers).

- [`pyscf.pbc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.pbc.md):

  Periodic boundary conditions (top level only) (1 wrapper).

- [`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md):

  QM/MM with point charges (12 wrappers).

- [`pyscf.sgx`](https://akihav-utu.github.io/RPySCF/reference/pyscf.sgx.md):

  Seminumerical exchange (SGX) (2 wrappers).

- [`pyscf.solvent`](https://akihav-utu.github.io/RPySCF/reference/pyscf.solvent.md):

  Implicit solvent models (7 wrappers).

- [`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md):

  Point-group symmetry (41 wrappers).

- [`pyscf.tddft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tddft.md):

  Time-dependent DFT and Hartree-Fock (excited states) (14 wrappers).

- [`pyscf.tdscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tdscf.md):

  Time-dependent SCF (TDHF and TDDFT) (14 wrappers).

- [`pyscf.x2c`](https://akihav-utu.github.io/RPySCF/reference/pyscf.x2c.md):

  Exact two-component (X2C) relativistic methods (4 wrappers).

In total 432 wrappers in 29 modules. The list of all wrappers with their
Python objects is in the file
`system.file("pyscf_wrappers.csv", package = "RPySCF")`.

## See also

[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
[`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md).
