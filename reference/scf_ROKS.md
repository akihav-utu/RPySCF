# Restricted open-shell Kohn-Sham (`pyscf.scf.ROKS`)

Creates a restricted open-shell Kohn-Sham DFT object for the molecule
`mol`; it calls
[`dft_ROKS`](https://akihav-utu.github.io/RPySCF/reference/dft_ROKS.md)
(point-group symmetry adapted if `mol` uses symmetry). Run it with
`$kernel()`. The arguments after `mol` (e.g. `xc`) are passed on
unchanged. \[Reconstructed based on pyscf source code, tested to work.\]
R interface to the Python object `pyscf.scf.ROKS`.

## Usage

``` r
scf_ROKS(mol, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.dft.roks.ROKS` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.scf.ROKS`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `scf$ROKS(mol)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.dft.roks.ROKS` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$energy_nuc`
reconstructed from the PySCF source code and tested to work; of
`$get_hcore`, `$get_ovlp`, `$energy_elec`, `$density_fit` taken from the
PySCF help prose of the function the method calls.)

- `$kernel(dm0 = NULL, ...)`:

  SCF main driver

- `$run(...)`:

  Call the kernel function of current object

- `$scf(dm0 = NULL, ...)`:

  SCF main driver

- `$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)`:

  One-particle density matrix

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

  Coulomb + XC functional for UKS

- `$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)`:

  Build fock matrix based on Roothaan's effective fock

- `$get_occ(mo_energy = NULL, mo_coeff = NULL)`:

  Label the occupancies for each orbital

- `$get_grad(mo_coeff, mo_occ, fock = NULL)`:

  ROHF gradients is the off-diagonal block \[co + cv + ov\], where \[ cc
  co cv \] \[ oc oo ov \] \[ vc vo vv \]

- `$eig(fock, s, overwrite = FALSE, x = NULL)`:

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
  print orbital coefficients; Mulliken population analysis

- `$stability(internal = TRUE, external = FALSE, verbose = NULL, return_status = FALSE, ...)`:

  ROHF/ROKS stability analysis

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

- `CISD`:

  (Installed default: `NULL`.)

- `TDA`:

  (Installed default: `NULL`.)

- `TDDFT`:

  (Installed default: `NULL`.)

- `TDDFTNoHybrid`:

  (Installed default: `NULL`.)

- `TDHF`:

  (Installed default: `NULL`.)

- `callback`:

  (Installed default: `NULL`.)

- `check_convergence`:

  (Installed default: `NULL`.)

- `chkfile`:

  Name of the HDF5 checkpoint file to which `$kernel()` writes the
  molecule (group `"mol"`) and the SCF results (group `"scf"`: `e_tot`,
  `mo_energy`, `mo_occ`, `mo_coeff`). By default a new temporary file in
  PySCF's temporary directory; `NULL` writes nothing. The results can be
  read back with `pyscf_import("scf.chkfile")$load(chkfile, "scf")`, or
  used as the initial guess of another calculation with
  `init_guess = "chkfile"`. \[Reconstructed based on pyscf source code,
  tested to work.\]

- `conv_check`:

  (Installed default: `TRUE`.)

- `conv_tol`:

  (Installed default: `1e-09`.)

- `conv_tol_cpscf`:

  (Installed default: `1e-08`.)

- `conv_tol_grad`:

  (Installed default: `NULL`.)

- `converged`:

  (Installed default: `FALSE`.)

- `cycles`:

  (Installed default: `0`.)

- `dRPA`:

  (Installed default: `NULL`.)

- `dTDA`:

  (Installed default: `NULL`.)

- `damp`:

  (Installed default: `0`.)

- `diis`:

  (Installed default: `TRUE`.)

- `diis_damp`:

  (Installed default: `0`.)

- `diis_file`:

  (Installed default: `NULL`.)

- `diis_space`:

  (Installed default: `8`.)

- `diis_space_rollback`:

  (Installed default: `0`.)

- `diis_start_cycle`:

  (Installed default: `1`.)

- `direct_scf`:

  (Installed default: `TRUE`.)

- `direct_scf_tol`:

  (Installed default: `1e-13`.)

- `disp`:

  (Installed default: `NULL`.)

- `e_tot`:

  (Installed default: `0`.)

- `gcp`:

  (Installed default: `NULL`.)

- `init_guess`:

  (Installed default: `"minao"`.)

- `level_shift`:

  (Installed default: `0`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_memory`:

  Memory limit in MB for intermediate arrays (e.g. two-electron
  integrals kept in memory). The initial value is `mol$max_memory`: 4000
  unless set in `gto_M(max_memory = ...)` or by the environment variable
  `PYSCF_MAX_MEMORY`. \[Reconstructed based on pyscf source code, tested
  to work.\]

- `mo_coeff`:

  (Installed default: `NULL`.)

- `mo_energy`:

  (Installed default: `NULL`.)

- `mo_occ`:

  (Installed default: `NULL`.)

- `nlc`:

  (Installed default: `""`.)

- `sap_basis`:

  (Installed default: `"sapgrasplarge"`.)

- `second_grids`:

  (Installed default: `NULL`.)

- `small_rho_cutoff`:

  (Installed default: `0`.)

- `verbose`:

  Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2
  warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9
  increasing debug output (the constants `QUIET`, `ERROR`, `WARN`,
  `NOTE`, `INFO`, `DEBUG` ... `DEBUG4` of `pyscf_import("lib.logger")`).
  The initial value is `mol$verbose`. \[Reconstructed based on pyscf
  source code, tested to work.\]

- `xc`:

  (Installed default: `"LDA,VWN"`.)

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$ROKS` for direct access to the
Python object.
