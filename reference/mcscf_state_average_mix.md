# State-average CASSCF over multiple FCI solvers (`pyscf.mcscf.state_average_mix`)

State-average CASSCF over multiple FCI solvers. R interface to the
Python object `pyscf.mcscf.state_average_mix`.

## Usage

``` r
mcscf_state_average_mix(casscf, fcisolvers, weights = NULL)
```

## Arguments

- casscf:

  A CASSCF or CASCI object. A new object averaging over the states of
  all solvers in `fcisolvers` is returned; `casscf` itself is not
  modified. \[Reconstructed based on pyscf source code, tested to
  work.\]

- fcisolvers:

  List of FCI solver objects (e.g. from
  [`fci_solver`](https://akihav-utu.github.io/RPySCF/reference/fci_solver.md)),
  for example with different `spin` or `wfnsym`; each contributes
  `nroots` states, in list order. The total number of states must equal
  `length(weights)`, otherwise an error is raised. \[Reconstructed based
  on pyscf source code, tested to work.\]

- weights:

  PySCF default: `c(0.5, 0.5)`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.state_average_mix` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.state_average_mix` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    State-average CASSCF over multiple FCI solvers.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$state_average_mix` for direct access to the
Python object.
