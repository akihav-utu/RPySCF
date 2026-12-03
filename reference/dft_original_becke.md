# Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033 (`pyscf.dft.original_becke`)

Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033 R interface to the
Python object `pyscf.dft.original_becke`.

## Usage

``` r
dft_original_becke(g)
```

## Arguments

- g:

  Not used: the function has an empty body and returns `NULL`. It serves
  as a marker: as `grids$becke_scheme` (the default of the DFT
  integration grids) it selects PySCF's compiled implementation of
  Becke's atomic partition, which computes the elliptical coordinate
  differences internally. \[Reconstructed based on pyscf source code,
  tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.original_becke` (copyright the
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

Docstring of `pyscf.dft.original_becke` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers;
`pyscf_import("dft")$original_becke` for direct access to the Python
object.
