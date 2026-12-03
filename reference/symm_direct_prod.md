# Computes the irreducible representation (irrep ID) of the direct product of every pair... (`pyscf.symm.direct_prod`)

Computes the irreducible representation (irrep ID) of the direct product
of every pair of irreps in `orbsym1` and `orbsym2`. Returns an integer
matrix of size length(orbsym1) x length(orbsym2). For the groups
`"SO3"`, `"Dooh"` and `"Coov"`, the product of two different degenerate
irreps (two E irreps, or two non-s irreps for `"SO3"`), which is not a
single irrep, is marked with -1; the product of an irrep with itself is
given as 0, the totally symmetric irrep. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.symm.direct_prod`.

## Usage

``` r
symm_direct_prod(orbsym1, orbsym2, groupname = "D2h")
```

## Arguments

- orbsym1:

  Integer 1-d array of irrep IDs (as from
  [`symm_irrep_name2id`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_name2id.md)),
  e.g. `as.array(c(0L, 3L))`; a plain R vector of length \> 1 is passed
  as a Python list and raises an error. \[Reconstructed based on pyscf
  source code, tested to work.\]

- orbsym2:

  Integer 1-d array of irrep IDs (as from
  [`symm_irrep_name2id`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_name2id.md)),
  e.g. `as.array(c(0L, 3L))`. A plain R vector of length \> 1 is passed
  as a Python list, which works only for D2h and its subgroups; for
  `"SO3"`, `"Dooh"` and `"Coov"` it raises an error. \[Reconstructed
  based on pyscf source code, tested to work.\]

- groupname:

  Character. Point group of the irrep IDs: `"SO3"`, `"Dooh"`, `"Coov"`,
  or any other value for D2h and its subgroups (the product is then the
  bitwise XOR of the IDs). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `"D2h"`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.direct_prod`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$direct_prod` for direct access to the Python
object.
