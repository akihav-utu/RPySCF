# State average over the energy (`pyscf.mcscf.state_average`)

State average over the energy. The energy functional is E =
w1\<psi1\|H\|psi1\> + w2\<psi2\|H\|psi2\> + ... R interface to the
Python object `pyscf.mcscf.state_average`.

## Usage

``` r
mcscf_state_average(casscf, weights = NULL, wfnsym = NULL)
```

## Arguments

- casscf:

  A CASSCF or CASCI object. A new state-averaged object is returned and
  `casscf` itself is not modified
  ([`mcscf_state_average_`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_.md)
  modifies it in place). \[Taken from pyscf help prose\]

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
PySCF 2.15.0 docstrings of `pyscf.mcscf.state_average` (copyright the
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

Docstring of `pyscf.mcscf.state_average` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    State average over the energy.  The energy functional is
    E = w1<psi1|H|psi1> + w2<psi2|H|psi2> + ...

    Note we may need change the FCI solver to

    mc$fcisolver = fci_solver(mol, FALSE)

    before calling state_average_(mc), to mix the singlet and triplet states

    MRH, 04/08/2019: Instead of turning casscf$`_finalize` into an instance attribute
    that points to the previous casscf object, I'm going to make a whole new child class.
    This will have the added benefit of making state_average and state_average_
    actually behave differently for the first time (until now they *both* modified the
    casscf object inplace). I'm also going to assign the weights argument as a member
    of the mc child class because an accurate second-order CASSCF algorithm for state-averaged
    calculations requires that the gradient and Hessian be computed for CI vectors of each root
    individually and then multiplied by that root's weight. The second derivatives computed
    by newton_casscf.py need to be extended to state-averaged calculations in order to be
    used as intermediates for calculations of the gradient of a single root in the context
    of the SA-CASSCF method; see: Mol. Phys. 99, 103 (2001).

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$state_average` for direct access to the Python
object.
