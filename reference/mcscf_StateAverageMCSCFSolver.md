# Marker (tag) class that defines no attributes or methods of its own (`pyscf.mcscf.StateAverageMCSCFSolver`)

Marker (tag) class that defines no attributes or methods of its own;
only a `$Gradients()` method is attached to it when PySCF's
state-averaged CASSCF gradient module (`pyscf.grad.sacasscf`) is loaded.
PySCF uses it to recognise state-averaged MCSCF objects (e.g. in
gradients and in
[`mcscf_newton`](https://akihav-utu.github.io/RPySCF/reference/mcscf_newton.md));
it is not used for calculations on its own. \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.mcscf.StateAverageMCSCFSolver`.

## Usage

``` r
mcscf_StateAverageMCSCFSolver(...)
```

## Arguments

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcscf.addons.StateAverageMCSCFSolver` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.StateAverageMCSCFSolver`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\]. Method
summaries not named in the note above the Methods list are taken from
the PySCF docstrings of the methods (copyright the PySCF developers,
Apache License 2.0).

Creates the Python object and then sets the attributes given in `...`,
the same as `pyscf_import("mcscf")$StateAverageMCSCFSolver()$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mcscf.addons.StateAverageMCSCFSolver`
object, called with `$` and the Python argument names. Their arguments
are converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`
reconstructed from the PySCF source code and tested to work.)

- `$Gradients(...)`:

  Creates a state-averaged CASSCF gradient object; its
  `$kernel(state = )` returns the gradient of the 0-based root `state`
  as a matrix with one row per atom (Hartree/Bohr).

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$StateAverageMCSCFSolver` for direct access to the
Python object.
