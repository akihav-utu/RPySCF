# Obsolete (`pyscf.mcscf.select_mo_by_irrep`)

Obsolete: in PySCF 2.15.0 this function always stops with an error
saying that it has been replaced by
[`mcscf_caslst_by_irrep`](https://akihav-utu.github.io/RPySCF/reference/mcscf_caslst_by_irrep.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.select_mo_by_irrep`.

## Usage

``` r
mcscf_select_mo_by_irrep(casscf, cas_occ_num, mo = NULL, base = 1L)
```

## Arguments

- casscf:

  A CASCI or CASSCF object. Not used: the function stops with an error
  before using any argument. \[Reconstructed based on pyscf source code,
  tested to work.\]

- cas_occ_num:

  Not used: the function stops with an error before using any argument;
  see
  [`mcscf_caslst_by_irrep`](https://akihav-utu.github.io/RPySCF/reference/mcscf_caslst_by_irrep.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- mo:

  Not used: the function stops with an error before using any argument.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- base:

  Not used: the function stops with an error before using any argument.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `1L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.select_mo_by_irrep`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `base` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$select_mo_by_irrep` for direct access to the
Python object.
