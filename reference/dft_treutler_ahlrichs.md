# Treutler-Ahlrichs \[JCP 102, 346 (1995); DOI:10.1063/1.469408\] (M4) radial grids (`pyscf.dft.treutler_ahlrichs`)

Treutler-Ahlrichs \[JCP 102, 346 (1995); DOI:10.1063/1.469408\] (M4)
radial grids R interface to the Python object
`pyscf.dft.treutler_ahlrichs`. The same Python object is also available
as `treutler` (R: `dft_treutler`).

## Usage

``` r
dft_treutler_ahlrichs(n, chg, ...)

dft_treutler(n, chg, ...)
```

## Arguments

- n:

  Integer. Number of radial grid points; they are returned in increasing
  order of the radius. \[Reconstructed based on pyscf source code,
  tested to work.\]

- chg:

  Integer. Nuclear charge of the atom; it selects the atom-specific
  scaling factor xi of Treutler and Ahlrichs (e.g. 0.8 for H, 0.9 for
  He, 1.8 for Li), by which all radii are scaled. If the module setting
  `ATOM_SPECIFIC_TREUTLER_GRIDS` of pyscf.dft.radi is switched off, xi =
  1 for every atom and `chg` has no effect. \[Reconstructed based on
  pyscf source code, tested to work.\]

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.treutler_ahlrichs` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `n` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.treutler_ahlrichs` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Treutler-Ahlrichs [JCP 102, 346 (1995); DOI:10.1063/1.469408] (M4) radial grids

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers;
`pyscf_import("dft")$treutler_ahlrichs` for direct access to the Python
object.
