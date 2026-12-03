# Obsolete (`pyscf.symm.irrep_name`)

Obsolete: calling it always raises a `PointGroupSymmetryError`. Use
[`symm_irrep_id2name`](https://akihav-utu.github.io/RPySCF/reference/symm_irrep_id2name.md)
instead. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.irrep_name`.

## Usage

``` r
symm_irrep_name(pgname, irrep_id)
```

## Arguments

- pgname:

  Character. Point group symbol; not used, since the function always
  raises an error. \[Reconstructed based on pyscf source code, tested to
  work.\]

- irrep_id:

  Not used: the function always raises an error. \[Reconstructed based
  on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.irrep_name`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$irrep_name` for direct access to the Python
object.
