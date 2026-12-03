# Map irreps to D2h or C2v (`pyscf.symm.linearmole_symm_descent`)

Map irreps to D2h or C2v R interface to the Python object
`pyscf.symm.linearmole_symm_descent`.

## Usage

``` r
symm_linearmole_symm_descent(gpname, irrep_id)
```

## Arguments

- gpname:

  Character. Point group of the linear molecule, `"Dooh"` or `"Coov"`.
  \[Taken from pyscf help prose\]

- irrep_id:

  Integer. One irrep ID in the linear group (a vector of IDs is not
  accepted); the result is the ID in D2h (for `"Dooh"`) or C2v (for
  `"Coov"`). \[Taken from pyscf help prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.linearmole_symm_descent`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.symm.linearmole_symm_descent` (PySCF 2.15.0), with
the Python names and calls in it written in R.


    Map irreps to D2h or C2v

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$linearmole_symm_descent` for direct access to the
Python object.
