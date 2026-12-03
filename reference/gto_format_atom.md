# Convert the input Mole\$atom to the internal data format (`pyscf.gto.format_atom`)

Convert the input `Mole$atom` to the internal data format. Including,
changing the nuclear charge to atom symbol, converting the coordinates
to AU, rotate and shift the molecule. If the `Mole$atom` is a string, it
takes ";" and "\n" for the mark to separate atoms; "," and arbitrary
length of blank space to separate the individual terms for an atom.
Blank line will be ignored. R interface to the Python object
`pyscf.gto.format_atom`.

## Usage

``` r
gto_format_atom(atoms, origin = 0L, axes = NULL, unit = "angstrom")
```

## Arguments

- atoms:

  list or str. the same to `Mole$atom`

- origin:

  ndarray. new axis origin. PySCF default: `0L`.

- axes:

  ndarray. (new_x, new_y, new_z), new coordinates. PySCF default:
  `NULL`.

- unit:

  str or number. If unit is one of strings (B, b, Bohr, bohr, AU, au),
  the coordinates of the input atoms are the atomic unit; If unit is one
  of strings (A, a, Angstrom, angstrom, Ang, ang), the coordinates are
  in the unit of angstrom; If a number is given, the number are
  considered as the Bohr value (in angstrom), which should be around
  0.53. Set unit=1 if wishing to preserve the unit of the coordinates.
  PySCF default: `"angstrom"`.

## Value

"atoms" in the internal format. The internal format is \| atom =
\[\[atom1, (x, y, z)\], \| \[atom2, (x, y, z)\], \| ... \| \[atomN, (x,
y, z)\]\]

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.format_atom` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `origin` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.format_atom` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Convert the input Mole$atom to the internal data format.
    Including, changing the nuclear charge to atom symbol, converting the
    coordinates to AU, rotate and shift the molecule.
    If the Mole$atom is a string, it takes ";" and "\n"
    for the mark to separate atoms;  "," and arbitrary length of blank space
    to separate the individual terms for an atom.  Blank line will be ignored.

    Args:
        atoms : list or str
            the same to Mole$atom

    Kwargs:
        origin : ndarray
            new axis origin.
        axes : ndarray
            (new_x, new_y, new_z), new coordinates
        unit : str or number
            If unit is one of strings (B, b, Bohr, bohr, AU, au), the coordinates
            of the input atoms are the atomic unit;  If unit is one of strings
            (A, a, Angstrom, angstrom, Ang, ang), the coordinates are in the
            unit of angstrom;  If a number is given, the number are considered
            as the Bohr value (in angstrom), which should be around 0.53.
            Set unit=1 if wishing to preserve the unit of the coordinates.

    Returns:
        "atoms" in the internal format. The internal format is
            | atom = [[atom1, (x, y, z)],
            |         [atom2, (x, y, z)],
            |         ...
            |         [atomN, (x, y, z)]]

    Examples:

    > gto_format_atom("9,0,0,0; h@1 0 0 1", origin = c(1L, 1L, 1L))
    [['F', [-1.0, -1.0, -1.0]], ['H@1', [-1.0, -1.0, 0.0]]]
    > gto_format_atom(list("9,0,0,0", list(1L, c(0L, 0L, 1L))), origin = c(1L, 1L, 1L))
    [['F', [-1.0, -1.0, -1.0]], ['H', [-1, -1, 0]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$format_atom` for direct access to
the Python object.

## Examples

``` r
gto_format_atom("O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", unit = "angstrom")
#> [[1]]
#> [[1]][[1]]
#> [1] "O"
#> 
#> [[1]][[2]]
#> [1] 0 0 0
#> 
#> 
#> [[2]]
#> [[2]][[1]]
#> [1] "H"
#> 
#> [[2]][[2]]
#> [1] 0.000000 1.430523 1.109269
#> 
#> 
#> [[3]]
#> [[3]][[1]]
#> [1] "H"
#> 
#> [[3]][[2]]
#> [1]  0.000000 -1.430523  1.109269
#> 
#> 
```
