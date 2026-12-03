# Converts an integer irrep ID of the "SO3" group (atoms) to its symbol, e.g (`pyscf.symm.so3_irrep_id2symb`)

Converts an integer irrep ID of the `"SO3"` group (atoms) to its symbol,
e.g. 211 gives `"d-2"`. An unknown ID raises an error. \[Reconstructed
based on pyscf source code, tested to work.\] R interface to the Python
object `pyscf.symm.so3_irrep_id2symb`.

## Usage

``` r
symm_so3_irrep_id2symb(irrep_id)
```

## Arguments

- irrep_id:

  Integer irrep ID of the `"SO3"` group, e.g. 211. \[Reconstructed based
  on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.so3_irrep_id2symb`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$so3_irrep_id2symb` for direct access to the Python
object.
