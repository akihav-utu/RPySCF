# Converts an irrep symbol of the "SO3" group (atoms), such as "d-2" or "p+0", to its... (`pyscf.symm.so3_irrep_symb2id`)

Converts an irrep symbol of the `"SO3"` group (atoms), such as `"d-2"`
or `"p+0"`, to its integer irrep ID. The symbol is not case sensitive;
an unknown symbol raises an error. \[Reconstructed based on pyscf source
code, tested to work.\] R interface to the Python object
`pyscf.symm.so3_irrep_symb2id`.

## Usage

``` r
symm_so3_irrep_symb2id(symb)
```

## Arguments

- symb:

  Character. Irrep symbol of the `"SO3"` group: an angular momentum
  letter followed by the signed m value, e.g. `"d-2"` or `"p+0"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.so3_irrep_symb2id`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$so3_irrep_symb2id` for direct access to the Python
object.
