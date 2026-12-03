# Two-component X2C relativistic Kohn-Sham object (`pyscf.x2c.UKS`)

Two-component X2C relativistic Kohn-Sham object. It uses the exact
two-component (X2C) Hamiltonian, including scalar-relativistic and
spin-orbit effects. The orbitals are complex and expanded in the
j-adapted spinor basis (`mol$nao_2c()` functions), so `mo_coeff` is a
complex matrix; set the functional with `xc` and run it with
`$kernel()`. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.x2c.UKS`.

## Usage

``` r
x2c_UKS(mol, xc = "LDA,VWN", ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- xc:

  str. 'X_name,C_name' for the XC functional. Default is 'lda,vwn'.
  PySCF default: `"LDA,VWN"`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.x2c.dft.UKS` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.x2c.UKS` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol`, `xc` and then sets the attributes
given in `...`, the same as `pyscf_import("x2c")$UKS(mol, xc)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.x2c.dft.UKS` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$get_hcore`,
`$get_ovlp`, `$energy_nuc` reconstructed from the PySCF source code and
tested to work; of `$density_fit` taken from the PySCF help prose of the
function the method calls.)

- `$kernel(dm0 = NULL, ...)`:

  SCF main driver

- `$run(...)`:

  Call the kernel function of current object

- `$scf(dm0 = NULL, ...)`:

  SCF main driver

- `$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)`:

  One-particle density matrix in AO representation

- `$get_hcore(mol = NULL)`:

  Returns the one-electron X2C Hamiltonian in the two-component spinor
  basis as a complex matrix of dimension `mol$nao_2c()`.

- `$get_ovlp(mol = NULL)`:

  Returns the overlap matrix of the two-component spinor basis as a
  complex matrix of dimension `mol$nao_2c()`.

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

- `$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, picture_change = TRUE, ...)`:

  Dipole moment calculation with picture change correction

- `$analyze(verbose = NULL)`:

  Analyze the given SCF object: print orbital energies, occupancies;
  print orbital coefficients; Mulliken population analysis; Diople
  moment

- `$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE)`:

  X2C-HF/X2C-KS stability analysis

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

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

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

  (Installed default: `4000`.)

- `mo_coeff`:

  (Installed default: `NULL`.)

- `mo_energy`:

  (Installed default: `NULL`.)

- `mo_occ`:

  (Installed default: `NULL`.)

- `sap_basis`:

  (Installed default: `"sapgrasplarge"`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.x2c.UKS` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Attributes for Kohn-Sham DFT:
        xc : str
            'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
        nlc : str
            'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
        omega : float
            Omega of the range-separated Coulomb operator e^{-omega r_{12}^2} / r_{12}
        grids : Grids object
            grids$level (0 - 9)  big number for large mesh grids. Default is 3

            radii_adjust
                | dft_treutler_atomic_radii_adjust (default)
                | dft_becke_atomic_radii_adjust
                | NULL : to switch off atomic radii adjustment

            grids$atomic_radii
                | dft$radi$BRAGG_RADII  (default)
                | dft$radi$COVALENT_RADII
                | NULL : to switch off atomic radii adjustment

            grids$radi_method  scheme for radial grids
                | dft_treutler  (default)
                | dft_delley
                | dft_mura_knowles
                | dft_gauss_chebyshev

            grids$becke_scheme  weight partition function
                | dft_original_becke  (default)
                | dft_stratmann

            grids$prune  scheme to reduce number of grids
                | dft_nwchem_prune  (default)
                | dft_sg1_prune
                | dft_treutler_prune
                | NULL : to switch off grids pruning

            grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)

            grids$atom_grid  Set (radial, angular) grids for particular atoms.
            Eg, grids$atom_grid = {'H': (20,110)} will generate 20 radial
            grids and 110 angular grids for H atom.

        small_rho_cutoff : float
            Drop grids if their contribution to total electrons smaller than
            this cutoff value.  Default is 1e-7.

        second_grids : Grids object
            Secondary grids for SCF linear response functions (CPHF, TDDFT,
            second-order SCF solvers, stability analysis, etc). If set, it is
            used by mf$gen_response in place of x$grids. A coarser
            grid like level 1 is often sufficiently accurate.
            Default is NULL (response functions use x$grids).
            Easy to assign with the helper method mf$set_second_grids
            (level 1 by default; 'sg1' for the SG1 standard grid).

            > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
            > mf <- dft_RKS(mol)$run()
            > mf$set_second_grids(1L)

    Examples:

    > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
    > mf <- dft_RKS(mol)
    > mf$xc <- "b3lyp"
    > mf$kernel()
    -76.415443079840458

## See also

[`pyscf.x2c`](https://akihav-utu.github.io/RPySCF/reference/pyscf.x2c.md)
for an overview of all `x2c` wrappers; `pyscf_import("x2c")$UKS` for
direct access to the Python object.
