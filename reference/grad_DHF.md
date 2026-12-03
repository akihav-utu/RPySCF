# Unrestricted Dirac-Hartree-Fock gradients (`pyscf.grad.DHF`)

Unrestricted Dirac-Hartree-Fock gradients R interface to the Python
object `pyscf.grad.DHF`.

## Usage

``` r
grad_DHF(scf_method, ...)
```

## Arguments

- scf_method:

  The Dirac-Hartree-Fock object (e.g. from
  [`scf_DHF`](https://akihav-utu.github.io/RPySCF/reference/scf_DHF.md))
  whose nuclear gradients are computed; it becomes `$base` of the
  gradient object, and if it has not been run yet, `$kernel()` runs it
  first. Only `scf_method$with_ssss = TRUE` (the full SSSS level of the
  small-component integrals) is supported; otherwise an error is raised.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.grad.dhf.Gradients` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.grad.DHF` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `scf_method` and then sets the attributes
given in `...`, the same as
`pyscf_import("grad")$DHF(scf_method)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.grad.dhf.Gradients` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_flags`,
`$get_hcore`, `$get_j`, `$get_k`, `$get_ovlp`, `$get_veff`, `$grad`,
`$grad_elec`, `$hcore_generator` reconstructed from the PySCF source
code and tested to work; of `$grad_nuc`, `$make_rdm1e` taken from the
PySCF help prose of the function the method calls.)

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

  Returns the derivative integrals of the four-component core
  Hamiltonian used for nuclear gradients as a complex 3 x n x n array
  (x, y, z; n = 2 \* `mol$nao_2c()`).

- `$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao
  array) for density matrix `dm`, by default the density of `$base`;
  fails on `grad_DHF` objects in PySCF 2.15.0.

- `$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  J = ((-nabla i) j\| kl) D_lk K = ((-nabla i) j\| kl) D_jk

- `$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)`:

  Returns the nuclear-derivative exchange matrices (a 3 x nao x nao
  array) for density matrix `dm`, by default the density of `$base`;
  fails on `grad_DHF` objects in PySCF 2.15.0.

- `$get_ovlp(mol = NULL)`:

  Returns the overlap derivative integrals of the four-component basis
  used for nuclear gradients as a complex 3 x n x n array (x, y, z; n =
  2 \* `mol$nao_2c()`).

- `$get_veff(mol, dm)`:

  Returns the nuclear-derivative integrals of the Dirac-Hartree-Fock
  Coulomb potential for density matrix `dm`, a complex 3 x n4c x n4c
  array (n4c = 2\*nao_2c) including the small-component terms set by
  `$level`.

- `$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Alias of `$kernel()`: computes the nuclear gradient, stores it in
  `$de` and returns it as an natm x 3 matrix.

- `$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Computes the electronic part of the Dirac-Hartree-Fock nuclear
  gradient (without nuclear repulsion) and returns it as an natm x 3
  matrix.

- `$grad_nuc(mol = NULL, atmlst = NULL)`:

  Derivatives of nuclear repulsion energy wrt nuclear coordinates

- `$hcore_generator(mol)`:

  Returns an R function of a 0-based atom index giving the derivative of
  the four-component core Hamiltonian with respect to that atom's
  coordinates, a complex 3 x n4c x n4c array.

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

## PySCF documentation

Docstring of `pyscf.grad.DHF` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Unrestricted Dirac-Hartree-Fock gradients

## See also

[`pyscf.grad`](https://akihav-utu.github.io/RPySCF/reference/pyscf.grad.md)
for an overview of all `grad` wrappers; `pyscf_import("grad")$DHF` for
direct access to the Python object.
