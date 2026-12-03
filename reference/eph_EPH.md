# EPH for restricted Hartree Fock (`pyscf.eph.EPH`)

Creates an electron-phonon coupling object (based on the analytical
Hessian) for an RHF, UHF, RKS or UKS object (e.g. from
[`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md) or
[`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md));
ROHF and ROKS objects are not rejected but handled by the RHF version,
and other SCF types (e.g. GHF) give an error. `$kernel()` computes the
vibrational modes and returns a list of the electron-phonon matrix and
the frequencies. Further named arguments (`cutoff_frequency` in cm^-1,
`keep_imag_frequency`) are passed to the constructor. \[Reconstructed
based on pyscf source code, tested to work.\] R interface to the Python
object `pyscf.eph.EPH`.

## Usage

``` r
eph_EPH(mf, ...)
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

A `pyscf.eph.rhf.EPH` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.eph.EPH`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `mf` and then sets the attributes given
in `...`, the same as `pyscf_import("eph")$EPH(mf)$set(...)`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.eph.rhf.EPH` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$gen_hop`,
`$get_dispersion`, `$get_eph`, `$get_gcp`, `$get_mode`,
`$hcore_generator`, `$hess_elec`, `$hess_nuc`, `$kernel`, `$make_h1`,
`$vnuc_generator` reconstructed from the PySCF source code and tested to
work; of `$get_hcore`, `$solve_mo1` taken from the PySCF help prose of
the function the method calls.)

- `$gen_hop(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, verbose = NULL)`:

  Returns `list(h_op, hdiag)`: an R function giving the product of the
  full RHF Hessian with a displacement vector of length 3\*natm (pass a
  numpy array, e.g. `reticulate::np_array(x)`), and the diagonal of the
  partial Hessian.

- `$get_dispersion(disp = NULL, with_3body = NULL)`:

  Returns the dispersion-correction Hessian as an natm x natm x 3 x 3
  array, all zero when no dispersion is set (`$disp` of the SCF object);
  D3/D4 need the optional pyscf-dispersion package.

- `$get_eph(mo1, omega, vec, mo_rep)`:

  Returns the electron-phonon coupling matrices as an array (modes x AOs
  x AOs, or MOs if `mo_rep = TRUE`) from the orbital response `mo1` and
  the normal modes `omega`, `vec` of `$get_mode()`.

- `$get_gcp(gcp = NULL)`:

  Returns the geometrical counterpoise (gCP) Hessian correction as an
  natm x natm x 3 x 3 array, all zero when no gCP is requested; a gCP
  correction needs the optional pyscf-dispersion package.

- `$get_hcore(mol = NULL)`:

  Part of the second derivatives of core Hamiltonian

- `$get_mode(mol = NULL, de = NULL)`:

  Diagonalizes the mass-weighted Hessian `de` (default: `$de` stored by
  `$kernel()`; fails if neither exists) and returns a list of the
  frequencies above `$cutoff_frequency` (atomic units) and the
  normal-mode matrix (3 natm x modes).

- `$hcore_generator(mol = NULL)`:

  Returns an R function of two 0-based atom indices giving the second
  derivative of the core Hamiltonian with respect to those atoms'
  coordinates, a 3 x 3 x nao x nao array.

- `$hess(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)`:

  Kernel function is the main driver of a method

- `$hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo1 = NULL, mo_e1 = NULL, h1ao = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Computes the electronic part of the RHF Hessian, solving the
  coupled-perturbed equations unless `mo1`, `mo_e1` and `h1ao` are
  given, and returns it as an natm x natm x 3 x 3 array.

- `$hess_nuc(mol = NULL, atmlst = NULL)`:

  Returns the nuclear-repulsion contribution to the Hessian as an natm x
  natm x 3 x 3 array.

- `$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, mo_rep = FALSE)`:

  Computes the Hessian, the normal modes and the electron-phonon
  coupling, stores `$de`, `$omega`, `$vec` and `$eph`, and returns a
  list of the coupling array (modes x AOs x AOs, MOs if `mo_rep = TRUE`)
  and the mode frequencies.

- `$make_h1(mo_coeff, mo_occ, chkfile = NULL, atmlst = NULL, verbose = NULL)`:

  Returns a list with one entry per atom of the first-order
  (nuclear-derivative) Fock matrices in the AO basis, each a 3 x nao x
  nao array, for orbitals `mo_coeff` and occupations `mo_occ`.

- `$partial_hess_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Partial derivative

- `$solve_mo1(mo_energy, mo_coeff, mo_occ, h1ao, fx = NULL, atmlst = NULL, max_memory = 4000L, verbose = NULL)`:

  Solve the first order equation

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$vnuc_generator(mol)`:

  Returns a function that, for a 0-based atom index, gives the
  nuclear-coordinate derivative of that nucleus's attraction potential
  as an array (3 x AOs x AOs) for molecule `mol`.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `cutoff_frequency`:

  float or int. cutoff frequency in cm-1. Default is 80. (Installed
  default: `80`.)

- `keep_imag_frequency`:

  bool. Whether to keep imaginary frequencies in the output. Default is
  FALSE. (Installed default: `FALSE`.)

- `level_shift`:

  (Installed default: `0`.)

- `max_cycle`:

  (Installed default: `50`.)

- `max_memory`:

  (Installed default: `4000`.)

- `verbose`:

  (Installed default: `0`.)

## See also

[`pyscf.eph`](https://akihav-utu.github.io/RPySCF/reference/pyscf.eph.md)
for an overview of all `eph` wrappers; `pyscf_import("eph")$EPH` for
direct access to the Python object.
