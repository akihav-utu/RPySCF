# Unpack a dict which is packed by pack, to generate the input arguments for Mole object (`pyscf.gto.unpack`)

Unpack a dict which is packed by `pack`, to generate the input arguments
for `Mole` object. R interface to the Python object `pyscf.gto.unpack`.

## Usage

``` r
gto_unpack(moldic)
```

## Arguments

- moldic:

  A named list of `Mole` attributes, as produced by `mol$pack()`.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.unpack` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.unpack` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Unpack a dict which is packed by pack, to generate the input
    arguments for Mole object.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$unpack` for direct access to the
Python object.
