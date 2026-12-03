# Converts an integer irrep ID of the linear-molecule groups "Dooh" or "Coov" to its... (`pyscf.symm.linearmole_irrep_id2symb`)

Converts an integer irrep ID of the linear-molecule groups `"Dooh"` or
`"Coov"` to its symbol (e.g. `"A1g"`, `"E1ux"`). Returns a character
string; an unknown group or ID raises an error. \[Reconstructed based on
pyscf source code, tested to work.\] R interface to the Python object
`pyscf.symm.linearmole_irrep_id2symb`.

## Usage

``` r
symm_linearmole_irrep_id2symb(gpname, irrep_id)
```

## Arguments

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- irrep_id:

  Integer irrep ID of the group `gpname` (`"Dooh"` or `"Coov"`).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.linearmole_irrep_id2symb`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$linearmole_irrep_id2symb` for direct access to the
Python object.
