# Tests whether two 3-vectors are parallel or antiparallel (`pyscf.symm.parallel_vectors`)

Tests whether two 3-vectors are parallel or antiparallel. Returns TRUE
also when either vector is zero within `tol`. \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.symm.parallel_vectors`.

## Usage

``` r
symm_parallel_vectors(v1, v2, tol = 1e-05)
```

## Arguments

- v1:

  Numeric vector of length 3. \[Reconstructed based on pyscf source
  code, tested to work.\]

- v2:

  Numeric vector of length 3. \[Reconstructed based on pyscf source
  code, tested to work.\]

- tol:

  Numeric. Tolerance below which all components of a vector count as
  zero. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `1e-05`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.parallel_vectors`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$parallel_vectors` for direct access to the Python
object.
