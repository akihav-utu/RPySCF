# Convert the string of the specified format to internal format (in testing) (`pyscf.gto.fromstring`)

Convert the string of the specified format to internal format (in
testing) R interface to the Python object `pyscf.gto.fromstring`.

## Usage

``` r
gto_fromstring(string, format = "xyz")
```

## Arguments

- string:

  Character string with the molecular geometry in the given `format`;
  for `"xyz"` the first line is the number of atoms, the second a title,
  then one line `symbol x y z` per atom. The result is a string usable
  as `atom` in
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Taken from pyscf help prose\]

- format:

  Character, case-insensitive: `"xyz"` (XYZ Cartesian coordinates),
  `"zmat"` (Z-matrix) or `"raw"` (lines `symbol x y z`; both returned
  unchanged), or `"sdf"` (atom block of an MDL molfile). Other values
  give an error. \[Taken from pyscf help prose\]. PySCF default:
  `"xyz"`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.fromstring` (copyright the PySCF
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

Docstring of `pyscf.gto.fromstring` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Convert the string of the specified format to internal format
    (in testing)

    Supported formats:
        | raw: Each line is  <symbol> <x> <y> <z>
        | xyz: XYZ cartesian coordinates format
        | zmat: Z-matrix format

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$fromstring` for direct access to
the Python object.
