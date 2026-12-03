# Creat an wrapper for the given scan_function, to make it work as a pyscf gradients scanner (`pyscf.geomopt.as_pyscf_method`)

Creat an wrapper for the given scan_function, to make it work as a pyscf
gradients scanner. The wrapper can be passed to `optimize`. R interface
to the Python object `pyscf.geomopt.as_pyscf_method`.

## Usage

``` r
geomopt_as_pyscf_method(mol, scan_function)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- scan_function:

  \[mol\] =\> (e_tot, grad)

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.geomopt.as_pyscf_method` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.geomopt.as_pyscf_method` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Creat an wrapper for the given scan_function, to make it work as a
    pyscf gradients scanner. The wrapper can be passed to optimize.

    Args:
        scan_function : [mol] => (e_tot, grad)

    Examples::
    > mol <- gto_M(atom = "H; H 1 1.2", basis = "ccpvdz")
    > scan_fn <- scf_RHF(mol)$nuc_grad_method()$as_scanner()
    > m <- geomopt_as_pyscf_method(mol, scan_fn)
    > pyscf_import("geomopt.berny_solver")$kernel(m)

## See also

[`pyscf.geomopt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.geomopt.md)
for an overview of all `geomopt` wrappers;
`pyscf_import("geomopt")$as_pyscf_method` for direct access to the
Python object.
