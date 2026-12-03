# Time-dependent DFT or Hartree-Fock (linear response) (`pyscf.tdscf.TDDFT`)

Creates a TDDFT excited-state object for a Kohn-Sham object (ROKS is
first converted to UKS; for a functional without hybrid exchange a
Casida TDDFT object), or a TDHF object
([`tdscf_TDHF`](https://akihav-utu.github.io/RPySCF/reference/tdscf_TDHF.md))
for a Hartree-Fock object. Run it with `$kernel()`; excitation energies
(Hartree) are in `$e`. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object `pyscf.tdscf.TDDFT`.
The same Python object is also available as `TD` (R: `tdscf_TD`).

## Usage

``` r
tdscf_TDDFT(mf, frozen = NULL, ...)

tdscf_TD(mf, frozen = NULL, ...)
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

  Frozen orbitals: an integer `n` freezes the `n` lowest orbitals; an
  integer vector gives the 0-based indices of the frozen orbitals (for
  an unrestricted reference also a list of two vectors, alpha and beta).
  `NULL` keeps all orbitals active. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.tdscf.rhf.TDHF` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.tdscf.TDDFT`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf`, `frozen` and then sets the
attributes given in `...`, the same as
`pyscf_import("tdscf")$TDDFT(mf, frozen)$set(...)`. Whole numbers given
for `frozen` are sent as Python `int`. Attributes that hold an `int` in
PySCF also receive whole numbers as `int`. R matrices are sent as
C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.tdscf.rhf.TDHF` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`,
`$analyze`, `$dump_flags`, `$get_precond`, `$nuc_grad_method`,
`$oscillator_strength`, `$set_frozen` reconstructed from the PySCF
source code and tested to work; of `$get_init_guess`, `$to_gpu` taken
from the PySCF help prose of the function the method calls.)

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

  Prints the singlet or triplet excitation energies (eV), wavelengths
  (nm) and oscillator strengths of the computed states and, at `verbose`
  4 or higher, the main orbital excitations and transition dipole
  moments; returns the object.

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

  Get boolean mask for the restricted reference orbitals

- `$get_init_guess(mf, nstates = NULL, wfnsym = NULL, return_symmetry = FALSE)`:

  Generate initial guess for TDA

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

- `conv_tol`:

  float. Abosolute accuracy for eigenvalues in Davidson diagonalization.
  Default is 1e-5. (Installed default: `1e-05`.)

- `nstates`:

  int. Number of TD states to be computed. Default is 3. (Installed
  default: `3`.)

- `chkfile`:

  Name of the HDF5 checkpoint file of this calculation. It starts as the
  file of the SCF object (`mf$chkfile`), so the results go into the same
  file as the SCF results; `NULL` writes nothing. `$kernel()` writes the
  excitation energies and vectors (`"tddft/e"` and `"tddft/xy"`).
  \[Reconstructed based on pyscf source code, tested to work.\]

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

- `positive_eig_threshold`:

  (Installed default: `0.001`.)

- `singlet`:

  (Installed default: `TRUE`.)

- `verbose`:

  (Installed default: `0`.)

- `wfnsym`:

  (Installed default: `NULL`.)

- `xy`:

  (Installed default: `NULL`.)

## See also

[`pyscf.tdscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tdscf.md)
for an overview of all `tdscf` wrappers; `pyscf_import("tdscf")$TDDFT`
for direct access to the Python object.
