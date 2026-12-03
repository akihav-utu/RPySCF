# Dirac-Hartree-Fock (four-component relativistic Hartree-Fock) (`pyscf.scf.DHF`)

SCF base class. non-relativistic RHF. R interface to the Python object
`pyscf.scf.DHF`.

## Usage

``` r
scf_DHF(mol, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.scf.dhf.DHF` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.DHF` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `scf$DHF(mol)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.scf.dhf.DHF` object, called with `$` and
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

- `$scf(dm0 = NULL)`:

  SCF main driver

- `$make_rdm1(mo_coeff = NULL, mo_occ = NULL, ...)`:

  One-particle density matrix in AO representation

- `$get_hcore(mol = NULL)`:

  Returns the four-component Dirac core Hamiltonian (large- and
  small-component blocks) of `mol` (default: the molecule of the object)
  as a complex matrix of dimension 2 \* `mol$nao_2c()`.

- `$get_ovlp(mol = NULL)`:

  Returns the four-component overlap matrix of `mol` as a complex
  block-diagonal matrix of dimension 2 \* `mol$nao_2c()`: spinor overlap
  (large component) and kinetic metric divided by twice the squared
  speed of light (small component).

- `$get_jk(mol = NULL, dm = NULL, hermi = 1L, with_j = TRUE, with_k = TRUE, omega = NULL)`:

  Compute J, K matrices for all input density matrices

- `$get_j(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute J matrices for all input density matrices

- `$get_k(mol = NULL, dm = NULL, hermi = 1L, omega = NULL)`:

  Compute K matrices for all input density matrices

- `$get_veff(mol = NULL, dm = NULL, dm_last = NULL, vhf_last = NULL, hermi = 1L)`:

  Dirac-Coulomb

- `$get_fock(h1e = NULL, s1e = NULL, vhf = NULL, dm = NULL, cycle = -1L, diis = NULL, diis_start_cycle = NULL, level_shift_factor = NULL, damp_factor = NULL, fock_last = NULL)`:

  F = h^{core} + V^{HF}

- `$get_occ(mo_energy = NULL, mo_coeff = NULL)`:

  Label the occupancies for each orbital

- `$get_grad(mo_coeff, mo_occ, fock = NULL)`:

  RHF orbital gradients

- `$eig(h, s, overwrite = FALSE, x = NULL)`:

  Solver for generalized eigenvalue problem

- `$energy_elec(dm = NULL, h1e = NULL, vhf = NULL)`:

  Electronic part of Dirac-Hartree-Fock energy

- `$energy_tot(dm = NULL, h1e = NULL, vhf = NULL)`:

  Total Hartree-Fock energy, electronic part plus nuclear repulsion See
  `scf$hf$energy_elec` for the electron part

- `$energy_nuc()`:

  Returns the nuclear repulsion energy of the molecule in Hartree as a
  single number.

- `$mulliken_pop(mol = NULL, dm = NULL, s = NULL, verbose = 5L)`:

  Mulliken population analysis

- `$dip_moment(mol = NULL, dm = NULL, unit = "Debye", verbose = 3L, ...)`:

  Dipole moment calculation

- `$analyze(verbose = NULL)`:

  Analyze the given SCF object: print orbital energies, occupancies;
  print orbital coefficients; Mulliken population analysis; Diople
  moment

- `$stability(internal = NULL, external = NULL, verbose = NULL, return_status = FALSE, ...)`:

  DHF/DKS stability analysis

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
  `1e-08`.)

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

- `with_ssss`:

  bool or string, for Dirac-Hartree-Fock only. If FALSE, ignore small
  component integrals (SS\|SS). Default is TRUE. (Installed default:
  `TRUE`.)

- `with_gaunt`:

  bool, for Dirac-Hartree-Fock only. Default is FALSE. (Installed
  default: `FALSE`.)

- `with_breit`:

  bool, for Dirac-Hartree-Fock only. Gaunt + gauge term. Default is
  FALSE. (Installed default: `FALSE`.)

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

- `screening`:

  (Installed default: `TRUE`.)

- `ssss_approx`:

  (Installed default: `"Visscher"`.)

## PySCF documentation

Docstring of `pyscf.scf.DHF` (PySCF 2.15.0), with the Python names and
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

    Attributes for Dirac-Hartree-Fock
        with_ssss : bool or string, for Dirac-Hartree-Fock only
            If FALSE, ignore small component integrals (SS|SS).  Default is TRUE.
        with_gaunt : bool, for Dirac-Hartree-Fock only
            Default is FALSE.
        with_breit : bool, for Dirac-Hartree-Fock only
            Gaunt + gauge term.  Default is FALSE.

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", verbose = 0L)
    > mf <- scf_RHF(mol)
    > e0 <- mf$scf()
    > mf <- scf_DHF(mol)
    > e1 <- mf$scf()
    > cat(sprintf("Relativistic effects = %.12f", e1 - e0), "\n", sep = "")
    Relativistic effects = -0.000008854205

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$DHF` for direct access to the
Python object.
