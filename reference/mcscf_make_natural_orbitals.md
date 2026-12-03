# Make natural orbitals from a general PySCF method object (`pyscf.mcscf.make_natural_orbitals`)

Make natural orbitals from a general PySCF method object. See Eqn. (1)
in Keller et al. \[DOI:10.1063/1.4922352\] for details. R interface to
the Python object `pyscf.mcscf.make_natural_orbitals`.

## Usage

``` r
mcscf_make_natural_orbitals(method_obj)
```

## Arguments

- method_obj:

  Any PySCF method that has the function `make_rdm1` with kwarg.
  `ao_repr`. This object can be a restricted OR unrestricted method.

## Value

noons : A 1-D array of the natural orbital occupations (NOONs).

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.make_natural_orbitals`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.make_natural_orbitals` (PySCF 2.15.0), with
the Python names and calls in it written in R.


    Make natural orbitals from a general PySCF method object.
    See Eqn. (1) in Keller et al. [DOI:10.1063/1.4922352] for details.


    Args:
        method_obj : Any PySCF method that has the function make_rdm1 with kwarg
            ao_repr. This object can be a restricted OR unrestricted method.

    Returns:
        noons : A 1-D array of the natural orbital occupations (NOONs).

        natorbs : A set of natural orbitals made from method_obj.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$make_natural_orbitals` for direct access to the
Python object.
