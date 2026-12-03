# Labels for spherical GTO functions (`pyscf.gto.sph_labels`)

Labels for spherical GTO functions R interface to the Python object
`pyscf.gto.sph_labels`. The same Python object is also available as
`spheric_labels`, `spherical_labels` (R: `gto_spheric_labels`,
`gto_spherical_labels`).

## Usage

``` r
gto_sph_labels(mol, fmt = TRUE, base = 0L)

gto_spheric_labels(mol, fmt = TRUE, base = 0L)

gto_spherical_labels(mol, fmt = TRUE, base = 0L)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- fmt:

  str or bool. PySCF default: `TRUE`.

- base:

  Integer added to the 0-based atom index in each label: `0L` gives
  0-based atom numbers (as elsewhere in PySCF and RPySCF), `1L` gives
  1-based numbers. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `0L`.

## Value

List of \[(atom-id, symbol-str, nl-str, str-of-real-spherical-notation\]
or formatted strings based on the argument "fmt"

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.sph_labels` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `base` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.sph_labels` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Labels for spherical GTO functions

    Kwargs:
        fmt : str or bool
        if fmt is boolean, it controls whether to format the labels and the
        default format is "%d%3s %s%-4s".  if fmt is string, the string will
        be used as the print format.

    Returns:
        List of [(atom-id, symbol-str, nl-str, str-of-real-spherical-notation]
        or formatted strings based on the argument "fmt"

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
    > gto_sph_labels(mol)
    [(0, 'H', '1s', ''), (1, 'Cl', '1s', ''), (1, 'Cl', '2s', ''), (1, 'Cl', '3s', ''),
     (1, 'Cl', '2p', 'x'), (1, 'Cl', '2p', 'y'), (1, 'Cl', '2p', 'z'), (1, 'Cl', '3p', 'x'),
     (1, 'Cl', '3p', 'y'), (1, 'Cl', '3p', 'z')]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$sph_labels` for direct access to
the Python object.
