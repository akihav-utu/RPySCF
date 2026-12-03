# Write molecular geometry to a file of the required format (`pyscf.gto.tofile`)

Write molecular geometry to a file of the required format. R interface
to the Python object `pyscf.gto.tofile`.

## Usage

``` r
gto_tofile(mol, filename, format = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- filename:

  Character. Path of the file to write (overwritten if it exists). The
  geometry string (in Angstrom) plus a final newline is written and also
  returned; its extension selects the format when `format` is `NULL`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- format:

  Character: `"raw"` (one line `symbol x y z` per atom), `"xyz"` (XYZ
  format: atom count, title line, then the raw lines) or `"zmat"`
  (Z-matrix); coordinates in Angstrom. `NULL` takes the format from the
  file extension; an unsupported format or extension gives an error.
  \[Taken from pyscf help prose\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.tofile` (copyright the PySCF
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

Docstring of `pyscf.gto.tofile` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Write molecular geometry to a file of the required format.

    Supported output formats:
        | raw: Each line is  <symbol> <x> <y> <z>
        | xyz: XYZ cartesian coordinates format
        | zmat: Z-matrix format

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$tofile` for direct access to the
Python object.
