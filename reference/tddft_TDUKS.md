# For most methods, there are three stream functions to pipe computing stream: (`pyscf.tddft.TDUKS`)

For most methods, there are three stream functions to pipe computing
stream: R interface to the Python object `pyscf.tddft.TDUKS`.

## Usage

``` r
tddft_TDUKS(mf, frozen = NULL, ...)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and
  [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md)
  need a Hartree-Fock object (an error for a Kohn-Sham one; convert it
  with `mf$to_hf()`). \[Reconstructed based on pyscf source code, tested
  to work.\]

- frozen:

  Orbitals excluded from the excitation space: an integer `n` freezes
  the `n` lowest alpha and beta orbitals; a vector (length 2 or more) or
  list of 0-based indices freezes those orbitals for both spins; a list
  of two such index sets, e.g. `list(c(0L, 1L), c(0L, 1L))`, gives alpha
  and beta indices separately, but both must have the same length
  (otherwise `$kernel()` fails). A single number is always read as a
  count. `NULL` freezes none. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.tdscf.uks.TDDFT` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.tddft.TDUKS` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `frozen` and then sets the
attributes given in `...`, the same as
`pyscf_import("tddft")$TDUKS(mf, frozen)$set(...)`. Whole numbers given
for `frozen` are sent as Python `int`. Attributes that hold an `int` in
PySCF also receive whole numbers as `int`. R matrices are sent as
C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.tdscf.uks.TDDFT` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`,
`$analyze`, `$dump_flags`, `$get_init_guess`, `$get_precond`,
`$nuc_grad_method`, `$oscillator_strength`, `$set_frozen` reconstructed
from the PySCF source code and tested to work; of `$to_gpu` taken from
the PySCF help prose of the function the method calls.)

- `$DDCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)`:

  Add solvent model in TDDFT calculations

- `$DDPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)`:

  Add solvent model in TDDFT calculations

- `$Gradients()`:

  Creates the excited-state gradient object (an error for density-fitted
  SCF objects); its `$kernel(state = )` returns the gradient of excited
  state `state` (default 1, the lowest) as a matrix with one row per
  atom (Hartree/Bohr).

- `$PCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)`:

  Add solvent model in TDDFT calculations

- `$analyze(verbose = NULL)`:

  Prints the excitation energies (eV), wavelengths (nm) and oscillator
  strengths of the computed states and, at `verbose` 4 or higher, the
  main alpha and beta orbital excitations and transition dipole moments;
  returns the object.

- `$as_scanner()`:

  Generating a scanner/solver for TDA/TDHF/TDDFT PES

- `$ddCOSMO(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)`:

  Add solvent model in TDDFT calculations

- `$ddPCM(solvent_obj = NULL, dm = NULL, equilibrium_solvation = FALSE)`:

  Add solvent model in TDDFT calculations

- `$dipole_spectral_function(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)`:

  Dipole spectral function

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts and
  similar) to the output log when `verbose` is 4 or higher; returns
  `NULL`.

- `$gen_response(...)`:

  Generate linear response function to compute A\*x

- `$gen_vind(mf = NULL)`:

  Generate function to compute

- `$get_ab(mf = NULL, frozen = NULL)`:

  A and B matrices for TDDFT response function

- `$get_frozen_mask()`:

  Get boolean mask for the unrestricted reference orbitals

- `$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)`:

  Returns the initial-guess matrix for the TDHF/TDDFT eigenvectors, one
  row per trial vector (at least `nstates`): alpha and beta single
  excitations X in the first half of the columns and zeros (Y) in the
  second half; with `return_symmetry = TRUE` a list of the matrix and
  the irreps (`NULL` without symmetry).

- `$get_nto(state = 1L, threshold = 0.3, verbose = NULL)`:

  Natural transition orbital analysis

- `$get_precond(hdiag)`:

  Returns the Davidson preconditioner for the diagonal `hdiag`: a
  function of `(x, e)` returning `x / (hdiag - (e - $level_shift))`,
  with denominators below 1e-8 in magnitude set to 1e-8.

- `$kernel(x0 = NULL, nstates = NULL)`:

  TDHF diagonalization with non-Hermitian eigenvalue solver

- `$nuc_grad_method()`:

  Returns the excited-state gradient object, as `$Gradients()` does (an
  error for density-fitted SCF objects); its `$kernel(state = )` returns
  the gradient of excited state `state` (default 1, the lowest) as a
  matrix with one row per atom (Hartree/Bohr).

- `$oscillator_strength(e = NULL, xy = NULL, gauge = "length", order = 0L)`:

  Returns a numeric vector of the oscillator strengths of the excited
  states, in the length gauge (2/3 e \|\<0\|r\|n\>\|^2) or with
  `gauge = "velocity"` in the velocity gauge (`order` \> 0 adds
  multipole corrections).

- `$photoabsorption_cross_section(e = NULL, xy = NULL, gauge = "length", freqs = NULL, eta = 0.001)`:

  Photoabsorption cross section

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$set_frozen(method = "auto", window = c(-1000.0, 1000.0))`:

  Sets `frozen` in place and returns the object: `method = "auto"`
  freezes the chemical core orbitals (counted in spin orbitals for
  generalized methods), `method = "window"` the orbitals with energies
  (Hartree) outside `window`, as 0-based indices.

- `$to_gpu()`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$transition_dipole(xy = NULL)`:

  Transition dipole moments in the length gauge

- `$transition_magnetic_dipole(xy = NULL)`:

  Transition magnetic dipole moments (imaginary part only)

- `$transition_magnetic_quadrupole(xy = NULL)`:

  Transition magnetic quadrupole moments (imaginary part only)

- `$transition_octupole(xy = NULL)`:

  Transition octupole moments in the length gauge

- `$transition_quadrupole(xy = NULL)`:

  Transition quadrupole moments in the length gauge

- `$transition_velocity_dipole(xy = NULL)`:

  Transition dipole moments in the velocity gauge (imaginary part only)

- `$transition_velocity_octupole(xy = NULL)`:

  Transition octupole moments in the velocity gauge (imaginary part
  only)

- `$transition_velocity_quadrupole(xy = NULL)`:

  Transition quadrupole moments in the velocity gauge (imaginary part
  only)

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `chkfile`:

  Name of the HDF5 checkpoint file of this calculation. It starts as the
  file of the SCF object (`mf$chkfile`), so the results go into the same
  file as the SCF results; `NULL` writes nothing. `$kernel()` writes the
  excitation energies and vectors (`"tddft/e"` and `"tddft/xy"`).
  \[Reconstructed based on pyscf source code, tested to work.\]

- `conv_tol`:

  (Installed default: `1e-05`.)

- `converged`:

  (Installed default: `NULL`.)

- `deg_eia_thresh`:

  (Installed default: `0.001`.)

- `e`:

  (Installed default: `NULL`.)

- `exclude_nlc`:

  (Installed default: `TRUE`.)

- `frozen`:

  (Installed default: `NULL`.)

- `level_shift`:

  (Installed default: `0`.)

- `lindep`:

  (Installed default: `1e-12`.)

- `max_cycle`:

  (Installed default: `100`.)

- `max_memory`:

  (Installed default: `4000`.)

- `nstates`:

  (Installed default: `3`.)

- `positive_eig_threshold`:

  (Installed default: `0.001`.)

- `singlet`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

- `wfnsym`:

  (Installed default: `NULL`.)

- `xy`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.tddft.TDUKS` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    For most methods, there are three stream functions to pipe computing stream:

    1 .set_ function to update object attributes, eg
    mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
    mf = scf_RHF(mol); mf$conv_tol=1e-5

    2 .run function to execute the kernel function (the function arguments
    are passed to kernel function).  If keyword arguments is given, it will first
    call .set function to update object attributes then execute the kernel
    function.  Eg
    mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
    mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)

    3 .apply function to apply the given function/class to the current object
    (function arguments and keyword arguments are passed to the given function).
    Eg
    mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
    mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)

## See also

[`pyscf.tddft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tddft.md)
for an overview of all `tddft` wrappers; `pyscf_import("tddft")$TDUKS`
for direct access to the Python object.
