# Computes the charge-weighted Cartesian moment tensor of a set of points (`pyscf.symm.casimir_tensors`)

Computes the charge-weighted Cartesian moment tensor of a set of points:
for `order` 1 the vector sum of q_i r_i, for order 2 the 3 x 3 matrix
sum of q_i r_i r_i, and for order 3 the 3 x 3 x 3 array. Other orders
raise an error. \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.symm.casimir_tensors`.

## Usage

``` r
symm_casimir_tensors(r, q, order = 1L)
```

## Arguments

- r:

  Numeric matrix of coordinates, one row (x, y, z) per point (atom).
  \[Reconstructed based on pyscf source code, tested to work.\]

- q:

  Numeric 1-d array of weights (charges), one per row of `r`, e.g.
  `as.array(c(1, 2, 1))`; a plain R vector of length \> 1 is passed as a
  Python list and raises an error. \[Reconstructed based on pyscf source
  code, tested to work.\]

- order:

  Integer 1, 2 or 3. Rank of the returned tensor; any other value raises
  an error. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `1L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.casimir_tensors`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `order` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$casimir_tensors` for direct access to the Python
object.
