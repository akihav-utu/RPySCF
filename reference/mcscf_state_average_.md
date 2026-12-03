# Inplace version of state_average (`pyscf.mcscf.state_average_`)

Inplace version of state_average R interface to the Python object
`pyscf.mcscf.state_average_`.

## Usage

``` r
mcscf_state_average_(casscf, weights = NULL, wfnsym = NULL)
```

## Arguments

- casscf:

  A CASSCF or CASCI object; it is changed in place into the
  state-averaged object, which is also returned
  ([`mcscf_state_average`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average.md)
  returns a new object instead). \[Reconstructed based on pyscf source
  code, tested to work.\]

- weights:

  PySCF default: `c(0.5, 0.5)`.

- wfnsym:

  Symmetry of the states to average (irrep name such as `"Ag"` or irrep
  ID), for a molecule with symmetry; it becomes `wfnsym` of the
  state-average FCI solver. `NULL` keeps the `wfnsym` of
  `casscf$fcisolver`. \[Reconstructed based on pyscf source code, tested
  to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.state_average_` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.state_average_` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Inplace version of state_average

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$state_average_` for direct access to the Python
object.
