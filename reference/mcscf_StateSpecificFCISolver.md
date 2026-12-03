# Mixin class that turns an FCI solver into a state-specific solver (`pyscf.mcscf.StateSpecificFCISolver`)

Mixin class that turns an FCI solver into a state-specific solver:
`$kernel()` solves for `state + 1` roots and returns the energy and CI
vector of root `state` only. It is normally combined with an FCI solver
class by
[`mcscf_state_specific_`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_specific_.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.StateSpecificFCISolver`.

## Usage

``` r
mcscf_StateSpecificFCISolver(fcibase, state, wfnsym, ...)
```

## Arguments

- fcibase:

  An FCI solver object, e.g. `mc$fcisolver` of a CASCI/CASSCF object or
  one from
  [`fci_solver`](https://akihav-utu.github.io/RPySCF/reference/fci_solver.md);
  its attributes are copied into the new object. \[Reconstructed based
  on pyscf source code, tested to work.\]

- state:

  Integer. 0-based index of the target root (0 = ground state); the
  solver computes `state + 1` roots. \[Taken from pyscf help prose\]

- wfnsym:

  Target wave-function symmetry (irrep name or integer irrep ID)
  assigned to `$wfnsym`; `NULL` keeps the value of `fcibase`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcscf.addons.StateSpecificFCISolver` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.StateSpecificFCISolver`; the description and argument texts
on this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\]. Method
summaries not named in the note above the Methods list are taken from
the PySCF docstrings of the methods (copyright the PySCF developers,
Apache License 2.0).

Creates the Python object from `fcibase`, `state`, `wfnsym` and then
sets the attributes given in `...`, the same as
`pyscf_import("mcscf")$StateSpecificFCISolver(fcibase, state, wfnsym)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mcscf.addons.StateSpecificFCISolver`
object, called with `$` and the Python argument names. Their arguments
are converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$approx_kernel`,
`$kernel`, `$undo_state_specific` reconstructed from the PySCF source
code and tested to work.)

- `$approx_kernel(h1, h2, norb, nelec, ci0 = NULL, ...)`:

  Solves the CI problem approximately for `nroots` roots (starting from
  the CI vectors kept from the previous call) and returns a list of the
  energy and CI vector of the target state `state` (0-based).

- `$kernel(h1, h2, norb, nelec, ci0 = NULL, ...)`:

  Solves the CI problem for `nroots` roots (starting from the CI vectors
  kept in `$_civec`, which it updates) and returns a list of the energy
  and CI vector of the target state `state` (0-based).

- `$undo_state_specific()`:

  Returns a copy of the solver as an object of the original FCI solver
  class, without the stored CI vectors `_civec`; the solver itself is
  unchanged.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$StateSpecificFCISolver` for direct access to the
Python object.
