# Converts the 2-particle density matrix from the intermediate ordering of the FCI... (`pyscf.fci.reorder_rdm`)

Converts the 2-particle density matrix from the intermediate ordering of
the FCI density-matrix kernels to the standard 2-RDM: the transposed
1-RDM element `[s,p]` is subtracted from the elements `[p,k,k,s]`, and
the result is averaged over particle exchange. Returns a list of `rdm1`
(unchanged) and the reordered `rdm2`. \[Reconstructed based on pyscf
source code, tested to work.\] R interface to the Python object
`pyscf.fci.reorder_rdm`.

## Usage

``` r
fci_reorder_rdm(rdm1, rdm2, inplace = FALSE)
```

## Arguments

- rdm1:

  Matrix (norb x norb). One-particle density matrix. \[Reconstructed
  based on pyscf source code, tested to work.\]

- rdm2:

  Array (norb x norb x norb x norb). Two-particle density matrix in the
  non-reordered form (as produced by the FCI `make_rdm12` methods with
  `reorder = FALSE`). \[Reconstructed based on pyscf source code, tested
  to work.\]

- inplace:

  Logical. If `FALSE`, a copy of `rdm2` is reordered and the input is
  left unchanged. If `TRUE`, a numpy array given as `rdm2` is
  overwritten with intermediate values (it does not equal the returned
  `rdm2`); an R array is always converted to a new numpy array, so an R
  object is never changed. The returned value is the same in both cases.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.fci.reorder_rdm`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$reorder_rdm`
for direct access to the Python object.
