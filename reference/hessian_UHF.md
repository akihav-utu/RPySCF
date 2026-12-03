# Non-relativistic UHF hessian (`pyscf.hessian.UHF`)

Non-relativistic UHF hessian R interface to the Python object
`pyscf.hessian.UHF`.

## Usage

``` r
hessian_UHF(scf_method, ...)
```

## Arguments

- scf_method:

  The UHF object (e.g. from
  [`scf_UHF`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md))
  whose nuclear Hessian is computed; it becomes `$base` of the Hessian
  object. If it has not been run yet, `$kernel()` of the Hessian object
  runs the SCF first. \[Reconstructed based on pyscf source code, tested
  to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.hessian.uhf.Hessian` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.hessian.UHF` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `scf_method` and then sets the attributes
given in `...`, the same as
`pyscf_import("hessian")$UHF(scf_method)$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.hessian.uhf.Hessian` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$gen_hop`,
`$get_dispersion`, `$get_gcp`, `$hcore_generator`, `$hess_elec`,
`$hess_nuc`, `$make_h1`, `$partial_hess_elec`, `$solve_mo1`
reconstructed from the PySCF source code and tested to work; of
`$get_hcore` taken from the PySCF help prose of the function the method
calls.)

- `$gen_hop(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, verbose = NULL)`:

  Returns `list(h_op, hdiag)`: an R function giving the product of the
  full UHF Hessian with a displacement vector of length 3\*natm (pass a
  numpy array, e.g. `reticulate::np_array(x)`), and the diagonal of the
  partial Hessian.

- `$get_dispersion(disp = NULL, with_3body = NULL)`:

  Returns the dispersion-correction Hessian as an natm x natm x 3 x 3
  array, all zero when no dispersion is set (`$disp` of the SCF object);
  D3/D4 need the optional pyscf-dispersion package.

- `$get_gcp(gcp = NULL)`:

  Returns the geometrical counterpoise (gCP) Hessian correction as an
  natm x natm x 3 x 3 array, all zero when no gCP is requested; a gCP
  correction needs the optional pyscf-dispersion package.

- `$get_hcore(mol = NULL)`:

  Part of the second derivatives of core Hamiltonian

- `$hcore_generator(mol = NULL)`:

  Returns an R function of two 0-based atom indices giving the second
  derivative of the core Hamiltonian with respect to those atoms'
  coordinates, a 3 x 3 x nao x nao array.

- `$hess(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Kernel function is the main driver of a method

- `$hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo1 = NULL, mo_e1 = NULL, h1ao = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Computes the electronic part of the UHF Hessian, solving the
  coupled-perturbed equations unless `mo1`, `mo_e1` and `h1ao` are
  given, and returns it as an natm x natm x 3 x 3 array.

- `$hess_nuc(mol = NULL, atmlst = NULL)`:

  Returns the nuclear-repulsion contribution to the Hessian as an natm x
  natm x 3 x 3 array.

- `$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Kernel function is the main driver of a method

- `$make_h1(mo_coeff, mo_occ, chkfile = NULL, atmlst = NULL, verbose = NULL)`:

  Returns `list(alpha, beta)`, each a list with one entry per atom of
  first-order (nuclear-derivative) Fock matrices in the AO basis (3 x
  nao x nao arrays).

- `$partial_hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Returns the part of the UHF electronic Hessian without orbital
  response (one-electron and Coulomb/exchange second-derivative terms)
  as an natm x natm x 3 x 3 array.

- `$solve_mo1(mo_energy, mo_coeff, mo_occ, h1ao, fx = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Solves the UHF coupled-perturbed equations for the perturbations
  `h1ao` (from `$make_h1()`) and returns `list(mo1, mo_e1)`, each a list
  of alpha and beta responses with one 3 x ... array per atom.

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `level_shift`:

  (Installed default: `0`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_memory`:

  (Installed default: `4000`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.hessian.UHF` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Non-relativistic UHF hessian

## See also

[`pyscf.hessian`](https://akihav-utu.github.io/RPySCF/reference/pyscf.hessian.md)
for an overview of all `hessian` wrappers; `pyscf_import("hessian")$UHF`
for direct access to the Python object.
