# For excited state (`pyscf.mcscf.state_specific_`)

For excited state R interface to the Python object
`pyscf.mcscf.state_specific_`. The same Python object is also available
as `state_specific` (R: `mcscf_state_specific`).

## Usage

``` r
mcscf_state_specific_(casscf, state = 1L, wfnsym = NULL)

mcscf_state_specific(casscf, state = 1L, wfnsym = NULL)
```

## Arguments

- casscf:

  A CASSCF or CASCI object, modified in place and returned: its
  `fcisolver` is replaced by a solver that targets root `state`
  (0-based). If its solver is state-averaged, the state averaging is
  undone instead. \[Reconstructed based on pyscf source code, tested to
  work.\]

- state:

  int. PySCF default: `1L`.

- wfnsym:

  Symmetry of the targeted state (irrep name such as `"Ag"` or irrep
  ID), for a molecule with symmetry; set as `wfnsym` of the new solver.
  `NULL` keeps the solver's `wfnsym`. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.state_specific_` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `state` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.state_specific_` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    For excited state

    Kwargs:
        state : int
        0 for ground state; 1 for first excited state.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$state_specific_` for direct access to the Python
object.
