# Placeholder that is not implemented in PySCF 2.15.0 (`pyscf.symm.dump_symm_adapted_basis`)

Placeholder that is not implemented in PySCF 2.15.0: calling it always
raises a `PointGroupSymmetryError` ("TODO"). \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.symm.dump_symm_adapted_basis`.

## Usage

``` r
symm_dump_symm_adapted_basis(mol, so)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- so:

  Not used: the function always raises an error. \[Reconstructed based
  on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.dump_symm_adapted_basis`; the description and argument texts
on this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$dump_symm_adapted_basis` for direct access to the
Python object.
