# Mixin class for state-averaged CASCI/CASSCF objects (`pyscf.mcscf.StateAverageMCSCF`)

Mixin class for state-averaged CASCI/CASSCF objects: copies the
attributes of `my_mc`, sets the state-averaged FCI solver and provides
`$weights`, `$e_states`, `$e_average` and `$undo_state_average()`. It is
normally created by
[`mcscf_state_average`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average.md)
or
[`mcscf_state_average_mix`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_mix.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.StateAverageMCSCF`.

## Usage

``` r
mcscf_StateAverageMCSCF(my_mc, fcisolver, ...)
```

## Arguments

- my_mc:

  A CASCI or CASSCF object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md))
  whose attributes are copied into the new object. \[Reconstructed based
  on pyscf source code, tested to work.\]

- fcisolver:

  A state-averaged FCI solver (an object of class
  [`mcscf_StateAverageFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageFCISolver.md)
  or
  [`mcscf_StateAverageMixFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMixFCISolver.md))
  assigned to `$fcisolver`; `$weights` and `$e_states` are taken from
  it. \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcscf.addons.StateAverageMCSCF` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.StateAverageMCSCF`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\]. Method
summaries not named in the note above the Methods list are taken from
the PySCF docstrings of the methods (copyright the PySCF developers,
Apache License 2.0).

Creates the Python object from `my_mc`, `fcisolver` and then sets the
attributes given in `...`, the same as
`pyscf_import("mcscf")$StateAverageMCSCF(my_mc, fcisolver)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mcscf.addons.StateAverageMCSCF` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`, `$NACs`,
`$nac_method`, `$nuc_grad_method`, `$undo_state_average` reconstructed
from the PySCF source code and tested to work.)

- `$Gradients(state = NULL)`:

  Creates a state-averaged CASSCF gradient object; its
  `$kernel(state = )` returns the gradient of the 0-based root `state`
  as a matrix with one row per atom (Hartree/Bohr).

- `$NACs()`:

  Returns a non-adiabatic coupling object (`NonAdiabaticCouplings` of
  `pyscf.nac.sacasscf`) for a state-averaged CASSCF object; for
  state-averaged CASCI and other methods without NAC support it raises
  an error.

- `$nac_method()`:

  Returns a non-adiabatic coupling object (`NonAdiabaticCouplings` of
  `pyscf.nac.sacasscf`) for a state-averaged CASSCF object; for
  state-averaged CASCI and other methods without NAC support it raises
  an error.

- `$nuc_grad_method(state = NULL)`:

  Returns a state-averaged CASSCF gradient object; its
  `$kernel(state = )` returns the gradient of the 0-based root `state`
  as a matrix with one row per atom (Hartree/Bohr).

- `$undo_state_average()`:

  Returns a copy of the state-averaged object as an object of the
  original class (e.g.
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md))
  whose FCI solver is reverted with its `$undo_state_average()`; the
  object itself is unchanged.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$StateAverageMCSCF` for direct access to the
Python object.
