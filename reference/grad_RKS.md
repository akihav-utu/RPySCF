# Non-relativistic restricted Hartree-Fock gradients (`pyscf.grad.RKS`)

Non-relativistic restricted Hartree-Fock gradients R interface to the
Python object `pyscf.grad.RKS`.

## Usage

``` r
grad_RKS(mf, ...)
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

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.grad.rks.Gradients` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.grad.RKS` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf` and then sets the attributes given
in `...`, the same as `pyscf_import("grad")$RKS(mf)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.grad.rks.Gradients` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_flags`,
`$get_j`, `$get_k`, `$get_ovlp`, `$grad`, `$hcore_generator`
reconstructed from the PySCF source code and tested to work; of
`$get_hcore`, `$grad_nuc`, `$make_rdm1e` taken from the PySCF help prose
of the function the method calls.)

- `$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)`:

  Apply the MM charges in the QM gradients' method

- `$as_scanner()`:

  Generating a nuclear gradients scanner/solver (for geometry optimizer)

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$extra_force(atom_id, envs)`:

  Hook for extra contributions in analytical gradients

- `$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)`:

  gradient of DFTD3/DFTD4 dispersion correction

- `$get_gcp(gcp = NULL, verbose = NULL)`:

  gradient of the gCP/SRB correction

- `$get_hcore(mol = NULL)`:

  Part of the nuclear gradients of core Hamiltonian

- `$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao
  array) for density matrix `dm`, by default the density of `$base`;
  fails on
  [`grad_DHF`](https://akihav-utu.github.io/RPySCF/reference/grad_DHF.md)
  objects in PySCF 2.15.0.

- `$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  J = ((-nabla i) j\| kl) D_lk K = ((-nabla i) j\| kl) D_jk

- `$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  Returns the nuclear-derivative exchange matrices (a 3 x nao x nao
  array) for density matrix `dm`, by default the density of `$base`;
  fails on
  [`grad_DHF`](https://akihav-utu.github.io/RPySCF/reference/grad_DHF.md)
  objects in PySCF 2.15.0.

- `$get_ovlp(mol = NULL)`:

  Returns the overlap derivative integrals used for nuclear gradients,
  minus `mol$intor("int1e_ipovlp", comp = 3)`, as a 3 x nao x nao array
  (x, y, z).

- `$get_veff(mol = NULL, dm = NULL)`:

  First order derivative of DFT effective potential matrix (wrt electron
  coordinates)

- `$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Alias of `$kernel()`: computes the nuclear gradient, stores it in
  `$de` and returns it as an natm x 3 matrix.

- `$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Electronic part of RHF/RKS gradients

- `$grad_nuc(mol = NULL, atmlst = NULL)`:

  Derivatives of nuclear repulsion energy wrt nuclear coordinates

- `$hcore_generator(mol = NULL)`:

  Returns an R function of a 0-based atom index giving the derivative of
  the core Hamiltonian (including ECP or X2C terms) with respect to that
  atom's coordinates, a 3 x nao x nao array.

- `$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Kernel function is the main driver of a method

- `$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)`:

  Energy weighted density matrix

- `$optimizer(solver = "geometric")`:

  Geometry optimization solver

- `$reset(mol = NULL)`:

  Clean up intermediates

- `$symmetrize(de, atmlst = NULL)`:

  Symmetrize the gradients wrt the point group symmetry of the molecule

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `atmlst`:

  (Installed default: `NULL`.)

- `de`:

  (Installed default: `NULL`.)

- `grid_response`:

  (Installed default: `FALSE`.)

- `grids`:

  (Installed default: `NULL`.)

- `max_memory`:

  (Installed default: `4000`.)

- `nlcgrids`:

  (Installed default: `NULL`.)

- `unit`:

  (Installed default: `"au"`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.grad.RKS` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Non-relativistic restricted Hartree-Fock gradients

## See also

[`pyscf.grad`](https://akihav-utu.github.io/RPySCF/reference/pyscf.grad.md)
for an overview of all `grad` wrappers; `pyscf_import("grad")$RKS` for
direct access to the Python object.
