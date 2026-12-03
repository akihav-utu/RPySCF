# Core shells per angular momentum for a given number of core electrons (`pyscf.gto.core_configuration`)

Returns the number of core shells of s, p, d and f type (an integer
vector of length 4) that correspond to a given number of core electrons
replaced by an ECP. An error is raised if no core configuration is
tabulated for that number of electrons. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.gto.core_configuration`.

## Usage

``` r
gto_core_configuration(nelec_core, atom_symbol = NULL)
```

## Arguments

- nelec_core:

  Integer. Number of core electrons replaced by the ECP (e.g. 2, 10, 18,
  28, ...). \[Reconstructed based on pyscf source code, tested to
  work.\]

- atom_symbol:

  Character. Element symbol of the atom, e.g. `"Ce"`. For the
  lanthanides La to Yb and the actinides Ac to No (Lu and Lr are not
  included) it enables the f-in-core ECP core configurations (47-58 and
  79-90 core electrons, respectively). \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gto.core_configuration`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `nelec_core` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$core_configuration` for direct
access to the Python object.
