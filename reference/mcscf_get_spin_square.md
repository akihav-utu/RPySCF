# Computes the expectation value of the total spin squared, \<S^2\>, from the active-space... (`pyscf.mcscf.get_spin_square`)

Computes the expectation value of the total spin squared, \<S^2\>, from
the active-space one- and two-particle density matrices (Eq. 49 of DOI
10.1021/acs.jctc.1c00589). Returns a number. \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.mcscf.get_spin_square`.

## Usage

``` r
mcscf_get_spin_square(casdm1, casdm2)
```

## Arguments

- casdm1:

  Matrix (ncas x ncas). Spin-traced one-particle density matrix of the
  active space, e.g. the first element returned by
  `mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)`. \[Reconstructed
  based on pyscf source code, tested to work.\]

- casdm2:

  Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density
  matrix of the active space, e.g. the second element returned by
  `mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)`. \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.get_spin_square`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$get_spin_square` for direct access to the Python
object.
