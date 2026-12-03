# Total number of electrons for the given molecule (`pyscf.gto.tot_electrons`)

Total number of electrons for the given molecule R interface to the
Python object `pyscf.gto.tot_electrons`.

## Usage

``` r
gto_tot_electrons(mol)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

## Value

electron number in integer

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.tot_electrons` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.tot_electrons` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Total number of electrons for the given molecule

    Returns:
        electron number in integer

    Examples:

    > mol <- gto_M(atom = "H 0 1 0; C 0 0 1", charge = 1L)
    > mol$tot_electrons()
    6

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$tot_electrons` for direct access to
the Python object.
