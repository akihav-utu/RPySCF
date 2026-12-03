# Kohn-Sham: RKS or UKS chosen from the spin (`pyscf.scf.KS`)

Creates a Kohn-Sham DFT object for the molecule `mol`; it calls
[`dft_KS`](https://akihav-utu.github.io/RPySCF/reference/dft_KS.md),
which returns a restricted
([`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md))
object if `mol$spin` is 0 and an unrestricted
([`dft_UKS`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS.md))
object otherwise. Run it with `$kernel()`. The arguments after `mol`
(e.g. `xc`) are passed on unchanged. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.scf.KS`.

## Usage

``` r
scf_KS(mol, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.dft.rks.RKS` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.scf.KS`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `scf$KS(mol)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.dft.rks.RKS` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$energy_nuc`
reconstructed from the PySCF source code and tested to work; of
`$get_hcore`, `$get_ovlp`, `$density_fit` taken from the PySCF help
prose of the function the method calls.)

- `$kernel(dm0 = NULL, ...)`:

  SCF main driver

- `$run(...)`:

  Call the kernel function of current object

- `$scf(dm0 = NULL, ...)`:

  SCF main driver

- `$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)`:

  One-particle density matrix in AO representation

- `$get_hcore(mol = NULL)`:

  Core Hamiltonian

- `$get_ovlp(mol = NULL)`:

  Overlap matrix

- `$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)`:

  Compute J, K matrices for all input density matrices

- `$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute J matrices for all input density matrices

- `$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute K matrices for all input density matrices

- `$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)`:

  Coulomb + XC functional

- `$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)`:

  F = h^{core} + V^{HF}

- `$get_occ(mo_energy = NULL, mo_coeff = NULL)`:

  Label the occupancies for each orbital

- `$get_grad(mo_coeff, mo_occ, fock = NULL)`:

  RHF orbital gradients

- `$eig(h, s, overwrite = FALSE, x = NULL)`:

  Solver for generalized eigenvalue problem

- `$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)`:

  Electronic part of RKS energy

- `$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)`:

  Total Hartree-Fock energy, electronic part plus nuclear repulsion See
  `scf$hf$energy_elec` for the electron part

- `$energy_nuc()`:

  Returns the nuclear repulsion energy of the molecule in Hartree as a
  single number.

- `$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)`:

  Mulliken population analysis

- `$dip_moment(mol = NULL, dm = NULL, unit = "Debye", origin = NULL, verbose = 3L, ...)`:

  Dipole moment calculation

- `$analyze(verbose = NULL, with_meta_lowdin = TRUE, ...)`:

  Analyze the given SCF object: print orbital energies, occupancies;
  print orbital coefficients; Mulliken population analysis; Diople
  moment

- `$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)`:

  RHF/RKS stability analysis

- `$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)`:

  Returns a new copy of this mean-field object that builds the Coulomb
  and exchange matrices with density fitting (auxiliary basis
  `auxbasis`, default chosen from the orbital basis; `only_dfj = TRUE`
  fits only Coulomb); the original is unchanged.

- `$newton()`:

  Create an SOSCF object based on the mean-field object

- `$nuc_grad_method()`:

  Hook to create object for analytical nuclear gradients

- `$dump_chk(envs_or_file)`:

  Serialize the SCF object and save it to the specified chkfile

- `$spin_square(mo_coeff = NULL, s = NULL)`:

  Spin square and multiplicity of RHF determinant

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `verbose`:

  int. Print level. Default value equals to `Mole$verbose`.

- `max_memory`:

  float or int. Allowed memory in MB. Default equals to
  `Mole$max_memory`.

- `chkfile`:

  str. checkpoint file to save MOs, orbital energies etc. Writing to
  chkfile can be disabled if this attribute is set to NULL or FALSE.

- `conv_tol`:

  float. converge threshold. Default is 1e-9. (Installed default:
  `1e-09`.)

- `conv_tol_grad`:

  float. gradients converge threshold. Default is sqrt(conv_tol).
  (Installed default: `NULL`.)

- `max_cycle`:

  int. max number of iterations. If max_cycle \<= 0, SCF iteration will
  be skipped and the kernel function will compute only the total energy
  based on the initial guess. Default value is 50. (Installed default:
  `50`.)

- `init_guess`:

  str. initial guess method. It can be one of 'minao', 'atom', 'huckel',
  'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'. Default is 'minao'.
  (Installed default: `"minao"`.)

- `sap_basis`:

  str or dict. basis for SAP initial guess, either filename or path as
  str or internal format dictionary. (Installed default:
  `"sapgrasplarge"`.)

- `diis`:

  boolean or object of DIIS class defined in `scf$diis`. Default is the
  object associated to the attribute `x$DIIS`. Set it to NULL/FALSE to
  turn off DIIS. Note if this attribute is initialized as a DIIS object,
  the SCF driver will use this object in the iteration. The DIIS
  information (vector basis and error vector) will be held inside this
  object. When kernel function is called again, the old states (vector
  basis and error vector) will be reused. (Installed default: `TRUE`.)

- `diis_space`:

  int. DIIS space size. By default, 8 Fock matrices and errors vector
  are stored. (Installed default: `8`.)

- `diis_damp`:

  float. DIIS damping factor. Default is 0. (Installed default: `0`.)

- `diis_start_cycle`:

  int. The step to start DIIS. Default is 1. (Installed default: `1`.)

- `diis_file`:

  'str'. File to store DIIS vectors and error vectors. (Installed
  default: `NULL`.)

- `level_shift`:

  float or int. Level shift (in AU) for virtual space. Default is 0.
  (Installed default: `0`.)

- `direct_scf`:

  bool. Direct SCF is used by default. (Installed default: `TRUE`.)

- `direct_scf_tol`:

  float. Direct SCF cutoff threshold. Default is 1e-13. (Installed
  default: `1e-13`.)

- `callback`:

  function(envs_dict) =\> NULL. callback function takes one dict as the
  argument which is generated by the builtin function `locals`, so that
  the callback function can access all local variables in the current
  environment. (Installed default: `NULL`.)

- `conv_check`:

  bool. An extra cycle to check convergence after SCF iterations.
  (Installed default: `TRUE`.)

- `check_convergence`:

  function(envs) =\> bool. A hook for overloading convergence criteria
  in SCF iterations. (Installed default: `NULL`.)

- `xc`:

  str. 'X_name,C_name' for the XC functional. Default is 'lda,vwn'.
  (Installed default: `"LDA,VWN"`.)

- `nlc`:

  str. 'NLC_name' for the NLC functional. Default is ” (i.e., NULL).
  (Installed default: `""`.)

- `grids`:

  Grids object. grids\$level (0 - 9) big number for large mesh grids.
  Default is 3 radii_adjust \| dft_treutler_atomic_radii_adjust
  (default) \| dft_becke_atomic_radii_adjust \| NULL : to switch off
  atomic radii adjustment grids\$atomic_radii \| dft\$radi\$BRAGG_RADII
  (default) \| dft\$radi\$COVALENT_RADII \| NULL : to switch off atomic
  radii adjustment grids\$radi_method scheme for radial grids \|
  dft_treutler (default) \| dft_delley \| dft_mura_knowles \|
  dft_gauss_chebyshev grids\$becke_scheme weight partition function \|
  dft_original_becke (default) \| dft_stratmann grids\$prune scheme to
  reduce number of grids \| dft_nwchem_prune (default) \| dft_sg1_prune
  \| dft_treutler_prune \| NULL : to switch off grids pruning
  grids\$symmetry TRUE/FALSE to symmetrize mesh grids (TODO)
  grids\$atom_grid Set (radial, angular) grids for particular atoms. Eg,
  grids\$atom_grid = {'H': (20,110)} will generate 20 radial grids and
  110 angular grids for H atom.

- `small_rho_cutoff`:

  float. Drop grids if their contribution to total electrons smaller
  than this cutoff value. Default is 1e-7. (Installed default: `0`.)

- `second_grids`:

  Grids object. Secondary grids for SCF linear response functions (CPHF,
  TDDFT, second-order SCF solvers, stability analysis, etc). If set, it
  is used by `mf$gen_response` in place of `x$grids`. A coarser grid
  like level 1 is often sufficiently accurate. Default is NULL (response
  functions use `x$grids`). Easy to assign with the helper method
  `mf$set_second_grids` (level 1 by default; 'sg1' for the SG1 standard
  grid). See the examples in section 'PySCF documentation'. (Installed
  default: `NULL`.)

- `TDHF`:

  (Installed default: `NULL`.)

- `conv_tol_cpscf`:

  (Installed default: `1e-08`.)

- `converged`:

  (Installed default: `FALSE`.)

- `cycles`:

  (Installed default: `0`.)

- `damp`:

  (Installed default: `0`.)

- `diis_space_rollback`:

  (Installed default: `0`.)

- `disp`:

  (Installed default: `NULL`.)

- `e_tot`:

  (Installed default: `0`.)

- `gcp`:

  (Installed default: `NULL`.)

- `mo_coeff`:

  (Installed default: `NULL`.)

- `mo_energy`:

  (Installed default: `NULL`.)

- `mo_occ`:

  (Installed default: `NULL`.)

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$KS` for direct access to the Python
object.
