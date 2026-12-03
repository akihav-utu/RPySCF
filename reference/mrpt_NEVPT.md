# Strongly contracted NEVPT2 (`pyscf.mrpt.NEVPT`)

Strongly contracted NEVPT2 R interface to the Python object
`pyscf.mrpt.NEVPT`.

## Usage

``` r
mrpt_NEVPT(mc, root = 0L, density_fit = TRUE, ...)
```

## Arguments

- mc:

  A converged CASCI or CASSCF object, e.g.
  `mcscf_CASSCF(mf, 4, 4)$run()`; its orbitals, CI vector and settings
  are copied into the NEVPT2 object. \[Taken from pyscf help prose\]

- root:

  int. To control which state to compute if multiple roots or
  state-average wfn were calculated in CASCI/CASSCF. PySCF default:
  `0L`.

- density_fit:

  Logical. Has an effect only when `mc` is a density-fitted CASSCF/CASCI
  object whose SCF object also uses density fitting (e.g. from
  [`mcscf_DFCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_DFCASSCF.md),
  or from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md)
  applied to a density-fitted SCF object): `TRUE` then builds the NEVPT2
  integrals from these 3-index integrals if PySCF finds enough memory,
  `FALSE` uses exact 4-index integrals. The memory check needs Linux or
  the Python package psutil; without it the exact integrals are always
  used. A density-fitted `mc` built on a non-DF SCF object makes
  `$kernel()` fail whatever the value. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `TRUE`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mrpt.nevpt2.NEVPT` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mrpt.NEVPT` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mc`, `root`, `density_fit` and then sets
the attributes given in `...`, the same as
`pyscf_import("mrpt")$NEVPT(mc, root, density_fit)$set(...)`. Whole
numbers given for `root` are sent as Python `int`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mrpt.nevpt2.NEVPT` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$canonicalize`,
`$dump_flags`, `$get_hcore`, `$get_veff`, `$h1e_for_cas` reconstructed
from the PySCF source code and tested to work.)

- `$canonicalize(mo_coeff = NULL, ci = NULL, eris = NULL, sort = FALSE, cas_natorb = FALSE, casdm1 = NULL, verbose = 3L)`:

  Calls `$canonicalize()` of the underlying CASCI/CASSCF object and
  returns a list of the canonicalized orbital coefficients, the CI
  vector and the orbital energies.

- `$compress_approx(maxM = 500L, nevptsolver = NULL, tol = 1e-07, stored_integral = FALSE)`:

  SC-NEVPT2 with compressed perturber

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts and
  similar) to the output log when `verbose` is 4 or higher; returns
  `NULL`.

- `$for_dmrg()`:

  Some preprocess for dmrg-nevpt

- `$get_hcore()`:

  Returns the one-electron core Hamiltonian (kinetic energy plus nuclear
  attraction) of the underlying mean-field object as a matrix in the AO
  basis.

- `$get_veff(mol = NULL, dm = NULL, hermi = 1L)`:

  Returns the J - K/2 matrix (AO basis) from `$get_veff()` of the
  underlying CASCI/CASSCF object (default density: the doubly occupied
  core orbitals).

- `$h1e_for_cas(mo_coeff = NULL, ncas = NULL, ncore = NULL)`:

  Returns a list of the effective one-electron Hamiltonian of the active
  space (ncas x ncas matrix) and the core energy, from `$h1e_for_cas()`
  of the underlying CASCI/CASSCF object.

- `$kernel()`:

  Kernel function is the main driver of a method

- `$load_ci(root = NULL)`:

  Hack me to load CI wfn from disk

- `$reset(mol = NULL)`:

  Clean up intermediates

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `root`:

  int. To control which state to compute if multiple roots or
  state-average wfn were calculated in CASCI/CASSCF. (Installed default:
  `0`.)

- `compressed_mps`:

  bool. compressed MPS perturber method for DMRG-SC-NEVPT2. (Installed
  default: `FALSE`.)

- `canonicalized`:

  (Installed default: `FALSE`.)

- `density_fit`:

  (Installed default: `TRUE`.)

- `e_cas`:

  Active-space (CAS) energy of the reference in Hartree, copied from
  `mc$e_cas`. \[Reconstructed based on pyscf source code, tested to
  work.\]

- `e_corr`:

  (Installed default: `NULL`.)

- `e_tot`:

  Total energy (Hartree) of the CASCI/CASSCF reference, copied from
  `mc$e_tot`. `$kernel()` does not change it; it returns the NEVPT2
  correlation energy (also stored as `e_corr`), so the NEVPT2 total
  energy is `e_tot + e_corr`. \[Reconstructed based on pyscf source
  code, tested to work.\]

- `extrasym`:

  (Installed default: `NULL`.)

- `frozen`:

  (Installed default: `NULL`.)

- `max_memory`:

  (Installed default: `4000`.)

- `mo_occ`:

  (Installed default: `NULL`.)

- `ncas`:

  (Installed default: `4`.)

- `ncore`:

  (Installed default: `3`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.mrpt.NEVPT` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Strongly contracted NEVPT2

    Attributes:
        root : int
            To control which state to compute if multiple roots or state-average
            wfn were calculated in CASCI/CASSCF
        compressed_mps : bool
            compressed MPS perturber method for DMRG-SC-NEVPT2

    Examples:

    > mf <- gto_M("N 0 0 0; N 0 0 1.4", basis = "6-31g")$apply(scf_RHF)$run()
    > mc <- mcscf_CASSCF(mf, 4L, 4L)$run()
    > mrpt_NEVPT(mc)$kernel()
    -0.14058324991532101

## See also

[`pyscf.mrpt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mrpt.md)
for an overview of all `mrpt` wrappers; `pyscf_import("mrpt")$NEVPT` for
direct access to the Python object.
