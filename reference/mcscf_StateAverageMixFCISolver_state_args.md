# Container that marks an argument as having one entry per electronic state (e.g (`pyscf.mcscf.StateAverageMixFCISolver_state_args`)

Container that marks an argument as having one entry per electronic
state (e.g. CI vectors); used internally by
[`mcscf_StateAverageMixFCISolver`](https://akihav-utu.github.io/RPySCF/reference/mcscf_StateAverageMixFCISolver.md)
to hand each solver the entries of its states. Indexing returns the
entry, or `NULL` if the wrapped data is `NULL`. \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.mcscf.StateAverageMixFCISolver_state_args`.

## Usage

``` r
mcscf_StateAverageMixFCISolver_state_args(data, ...)
```

## Arguments

- data:

  A list with one entry per state, e.g. CI vectors, or `NULL`. A vector
  of length \> 1 also works, but a single value must be wrapped in
  [`list()`](https://rdrr.io/r/base/list.html). \[Reconstructed based on
  pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcscf.addons.StateAverageMixFCISolver_state_args` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.StateAverageMixFCISolver_state_args`; the description and
argument texts on this page were written for RPySCF from the PySCF
source code and are marked \[Reconstructed based on pyscf source code
...\]. Method summaries not named in the note above the Methods list are
taken from the PySCF docstrings of the methods (copyright the PySCF
developers, Apache License 2.0).

Creates the Python object from `data` and then sets the attributes given
in `...`, the same as
`pyscf_import("mcscf")$StateAverageMixFCISolver_state_args(data)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$StateAverageMixFCISolver_state_args` for direct
access to the Python object.
