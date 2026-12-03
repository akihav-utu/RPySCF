# Generalized Hartree-Fock (`pyscf.scf.GHF`)

SCF base class. non-relativistic RHF. R interface to the Python object
`pyscf.scf.GHF`.

## Usage

``` r
scf_GHF(mol, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A generalized Hartree-Fock object (Python class `pyscf.scf.ghf.GHF`).

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.GHF` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `scf$GHF(mol)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.scf.ghf.GHF` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$get_occ`,
`$energy_nuc`, `$stability` reconstructed from the PySCF source code and
tested to work; of `$get_hcore`, `$get_ovlp`, `$density_fit` taken from
the PySCF help prose of the function the method calls.)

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

- `$get_jk(mol = NULL, dm = NULL, hermi = 0L, with_j = TRUE, with_k = TRUE, omega = NULL)`:

  Compute J, K matrices for all input density matrices

- `$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute J matrices for all input density matrices

- `$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute K matrices for all input density matrices

- `$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)`:

  Hartree-Fock potential matrix for the given density matrix

- `$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)`:

  F = h^{core} + V^{HF}

- `$get_occ(mo_energy = NULL, mo_coeff = NULL)`:

  Returns the occupation vector (1 for the `nelectron` lowest spin
  orbitals of `mo_energy`, 0 otherwise) and stores the HOMO-LUMO gap in
  `$scf_summary`.

- `$get_grad(mo_coeff, mo_occ, fock = NULL)`:

  RHF orbital gradients

- `$eig(h, s, overwrite = FALSE, x = NULL)`:

  Solver for generalized eigenvalue problem

- `$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)`:

  Electronic part of Hartree-Fock energy, for given core hamiltonian and
  HF potential

- `$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)`:

  Total Hartree-Fock energy, electronic part plus nuclear repulsion See
  `scf$hf$energy_elec` for the electron part

- `$energy_nuc()`:

  Returns the nuclear repulsion energy of the molecule in Hartree as a
  single number.

- `$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)`:

  Mulliken population analysis

- `$dip_moment(mol = NULL, dm = NULL, unit_symbol = "Debye", origin = NULL, verbose = 3L)`:

  Dipole moment calculation

- `$analyze(verbose = NULL, ...)`:

  Analyze the given SCF object: print orbital energies, occupancies;
  print orbital coefficients; Mulliken population analysis; Diople
  moment

- `$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)`:

  Runs the internal stability analysis of the GHF/GKS solution and
  returns the (possibly rotated) orbital coefficient matrix, or
  `list(mo, stable)` with `return_status = TRUE`; `internal` and
  `external` are ignored.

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

  Spin of the GHF wavefunction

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

- `mo_coeff`:

  (Installed default: `NULL`.)

- `mo_energy`:

  (Installed default: `NULL`.)

- `mo_occ`:

  (Installed default: `NULL`.)

- `with_soc`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.scf.GHF` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    SCF base class.   non-relativistic RHF.

    Attributes:
        verbose : int
            Print level.  Default value equals to Mole$verbose
        max_memory : float or int
            Allowed memory in MB.  Default equals to Mole$max_memory
        chkfile : str
            checkpoint file to save MOs, orbital energies etc.  Writing to
            chkfile can be disabled if this attribute is set to NULL or FALSE.
        conv_tol : float
            converge threshold.  Default is 1e-9
        conv_tol_grad : float
            gradients converge threshold.  Default is sqrt(conv_tol)
        max_cycle : int
            max number of iterations.  If max_cycle <= 0, SCF iteration will
            be skipped and the kernel function will compute only the total
            energy based on the initial guess. Default value is 50.
        init_guess : str
            initial guess method.  It can be one of 'minao', 'atom', 'huckel',
            'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.
            Default is 'minao'
        sap_basis : str or dict
            basis for SAP initial guess, either filename or path as str or
            internal format dictionary.
        DIIS : DIIS class
            The class to generate diis object.  It can be one of
            scf_CDIIS, scf_ADIIS, scf_EDIIS.
        diis : boolean or object of DIIS class defined in scf$diis.
            Default is the object associated to the attribute x$DIIS.
            Set it to NULL/FALSE to turn off DIIS.
            Note if this attribute is initialized as a DIIS object, the SCF driver
            will use this object in the iteration. The DIIS information (vector
            basis and error vector) will be held inside this object. When kernel
            function is called again, the old states (vector basis and error
            vector) will be reused.
        diis_space : int
            DIIS space size.  By default, 8 Fock matrices and errors vector are stored.
        diis_damp : float
            DIIS damping factor.  Default is 0.
        diis_start_cycle : int
            The step to start DIIS.  Default is 1.
        diis_file: 'str'
            File to store DIIS vectors and error vectors.
        level_shift : float or int
            Level shift (in AU) for virtual space.  Default is 0.
        direct_scf : bool
            Direct SCF is used by default.
        direct_scf_tol : float
            Direct SCF cutoff threshold.  Default is 1e-13.
        callback : function(envs_dict) => NULL
            callback function takes one dict as the argument which is
            generated by the builtin function locals, so that the
            callback function can access all local variables in the current
            environment.
        conv_check : bool
            An extra cycle to check convergence after SCF iterations.
        check_convergence : function(envs) => bool
            A hook for overloading convergence criteria in SCF iterations.

    Saved results:

        converged : bool
            Whether the SCF iteration converged
        e_tot : float
            Total HF energy (electronic energy plus nuclear repulsion)
        mo_energy :
            Orbital energies
        mo_occ
            Orbital occupancy
        mo_coeff
            Orbital coefficients
        cycles : int
            The number of iteration cycles performed

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1", basis = "cc-pvdz")
    > mf <- scf_HF(mol)
    > mf$verbose <- 0
    > mf$level_shift <- 0.4
    > mf$scf()
    -1.0811707843775884


    Attributes for GHF method
        GHF orbital coefficients are 2D array.  Let nao be the number of spatial
        AOs, mo_coeff[:nao] are the coefficients of AO with alpha spin;
        mo_coeff[nao:nao*2] are the coefficients of AO with beta spin.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$GHF` for direct access to the
Python object.

## Examples

``` r
mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
scf_GHF(mol)$kernel()
#> [1] -75.36317
```
