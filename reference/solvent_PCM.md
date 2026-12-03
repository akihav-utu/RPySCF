# Initialize PCM model (`pyscf.solvent.PCM`)

Initialize PCM model. R interface to the Python object
`pyscf.solvent.PCM`.

## Usage

``` r
solvent_PCM(method_or_mol, solvent_obj = NULL, dm = NULL, ...)
```

## Arguments

- method_or_mol:

  Either a molecule (`Mole`, e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)),
  for which a bare PCM solvent-model object is returned, or an SCF
  object (HF or DFT, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)),
  a CASCI/CASSCF object, a TDDFT object or a post-HF object (with
  `$_scf`), to which the solvent model is attached; the solvated version
  of it is returned. \[Reconstructed based on pyscf source code, tested
  to work.\]

- solvent_obj:

  Solvent: a solvent name (character, e.g. `"water"`, `"toluene"`), for
  which a new PCM object with the dielectric constant (`$eps`) of that
  solvent is created, or an existing PCM solvent object (e.g. from
  `solvent_PCM(mol)`) to attach. With `NULL` a new object with the
  dielectric constant of water is created. For a `Mole` input only a
  name is used (other values are ignored). \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- dm:

  Density matrix in the AO basis (e.g. `mf$make_rdm1()`) from which a
  frozen solvent potential is computed once: the solvent then does not
  respond to changes of the density during the calculation
  (`$with_solvent$frozen` is `TRUE`). Ignored for a `Mole` input.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.solvent._attach_solvent.PCMRHF` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.solvent.PCM` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `method_or_mol`, `solvent_obj`, `dm` and
then sets the attributes given in `...`, the same as
`pyscf_import("solvent")$PCM(method_or_mol, solvent_obj, dm)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.solvent._attach_solvent.PCMRHF` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$get_veff`,
`$get_fock`, `$energy_elec`, `$energy_nuc`, `$nuc_grad_method`
reconstructed from the PySCF source code and tested to work; of
`$get_hcore`, `$get_ovlp`, `$stability`, `$density_fit` taken from the
PySCF help prose of the function the method calls.)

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

- `$get_veff(mol = NULL, dm = NULL, ...)`:

  Returns the HF/KS effective potential matrix and updates the solvent
  energy and potential in `$with_solvent` unless it is frozen; the
  Python result is tagged with `e_solvent` and `v_solvent`, which are
  lost in the R matrix.

- `$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)`:

  Returns the Fock matrix including the solvent reaction potential,
  computing the potentials with `$get_veff()` when `vhf` does not carry
  them.

- `$get_occ(mo_energy = NULL, mo_coeff = NULL)`:

  Label the occupancies for each orbital

- `$get_grad(mo_coeff, mo_occ, fock = NULL)`:

  RHF orbital gradients

- `$eig(h, s, overwrite = FALSE, x = NULL)`:

  Solver for generalized eigenvalue problem

- `$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)`:

  Returns `list(e_elec, e_coul)` with the solvent energy (and for SMD
  the CDS term) added to the electronic energy, and stores them in
  `$scf_summary`.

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

- `$stability(...)`:

  Runs the stability analysis of the underlying SCF class, including the
  solvent response unless the solvent is frozen, and returns its result
  (new orbitals, or orbitals and status flags).

- `$density_fit(auxbasis = NULL, with_df = NULL, only_dfj = FALSE)`:

  Returns a new copy of this mean-field object that builds the Coulomb
  and exchange matrices with density fitting (auxiliary basis
  `auxbasis`, default chosen from the orbital basis; `only_dfj = TRUE`
  fits only Coulomb); the original is unchanged.

- `$newton()`:

  Create an SOSCF object based on the mean-field object

- `$nuc_grad_method()`:

  Returns a nuclear-gradient object that includes the solvent-model
  contribution; its `$kernel()` returns the gradient as a matrix with
  one row per atom (Hartree/Bohr).

- `$dump_chk(envs_or_file)`:

  Serialize the SCF object and save it to the specified chkfile

- `$spin_square(mo_coeff = NULL, s = NULL)`:

  Spin square and multiplicity of RHF determinant

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `verbose`:

  int. Print level. Default value equals to `Mole$verbose`. (Installed
  default: `0`.)

- `max_memory`:

  float or int. Allowed memory in MB. Default equals to
  `Mole$max_memory`. (Installed default: `4000`.)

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

- `conv_tol_cpscf`:

  (Installed default: `1e-08`.)

- `converged`:

  (Installed default: `TRUE`.)

- `cycles`:

  (Installed default: `6`.)

- `damp`:

  (Installed default: `0`.)

- `diis_space_rollback`:

  (Installed default: `0`.)

- `disp`:

  (Installed default: `NULL`.)

- `e_tot`:

  Total energy in Hartree including the solvation energy, set by
  `$kernel()`; before that the `e_tot` of the SCF object passed in.
  \[Reconstructed based on pyscf source code, tested to work.\]

## PySCF documentation

Docstring of `pyscf.solvent.PCM` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Initialize PCM model.

    The solvent can be specified by its name, or through the attributes of the
    PCM object (see solvent$pcm$PCM).

    Examples:

    > mf <- solvent_PCM(scf_RHF(mol))
    > mf$kernel()
    > sol <- solvent_PCM(mol, "toluene")
    > mc <- solvent_PCM(mcpdft_CASCI(mf, 6L, 6L), sol)
    > mc$kernel()

## See also

[`pyscf.solvent`](https://akihav-utu.github.io/RPySCF/reference/pyscf.solvent.md)
for an overview of all `solvent` wrappers; `pyscf_import("solvent")$PCM`
for direct access to the Python object.
