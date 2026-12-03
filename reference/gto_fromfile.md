# Read molecular geometry from a file (in testing) (`pyscf.gto.fromfile`)

Read molecular geometry from a file (in testing) R interface to the
Python object `pyscf.gto.fromfile`.

## Usage

``` r
gto_fromfile(filename, format = NULL)
```

## Arguments

- filename:

  Character. Path of the geometry file to read. Its extension selects
  the format when `format` is `NULL`. The result is the geometry as a
  character string that can be used as `atom` in
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- format:

  Character: `"xyz"` (XYZ Cartesian coordinates: atom count, title line,
  then one line per atom), `"zmat"` (Z-matrix), `"sdf"`, or `"raw"`
  (each line `symbol x y z`). `NULL` guesses it from the file extension
  (`.xyz`, `.zmat`, `.sdf`); other extensions are read as `"raw"`.
  \[Taken from pyscf help prose\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.fromfile` (copyright the PySCF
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

Docstring of `pyscf.gto.fromfile` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Read molecular geometry from a file
    (in testing)

    Supported formats:
        | raw: Each line is  <symbol> <x> <y> <z>
        | xyz: XYZ cartesian coordinates format
        | zmat: Z-matrix format

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$fromfile` for direct access to the
Python object.
