# Converts an irrep symbol of the linear-molecule groups "Dooh" or "Coov" (e.g (`pyscf.symm.linearmole_irrep_symb2id`)

Converts an irrep symbol of the linear-molecule groups `"Dooh"` or
`"Coov"` (e.g. `"E1x"`) to its integer irrep ID. An unknown group or
symbol raises an error. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object
`pyscf.symm.linearmole_irrep_symb2id`.

## Usage

``` r
symm_linearmole_irrep_symb2id(gpname, symb)
```

## Arguments

- gpname:

  Character. Point group symbol, e.g. `"D2h"`, `"C2v"`, `"Dooh"`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- symb:

  Character. Irrep symbol of the group `gpname`, e.g. `"A1g"` or
  `"E1ux"` for `"Dooh"` and `"E1x"` for `"Coov"`. \[Reconstructed based
  on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.linearmole_irrep_symb2id`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$linearmole_irrep_symb2id` for direct access to the
Python object.
