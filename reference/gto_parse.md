# Parse the basis text which is in NWChem format (`pyscf.gto.parse`)

Parse the basis text which is in NWChem format. Return an internal basis
format which can be assigned to attribute `Mole$basis` Empty lines, or
the lines started with \#, or the lines of "BASIS SET" and "END" will be
ignored are ignored. R interface to the Python object `pyscf.gto.parse`.

## Usage

``` r
gto_parse(string, symb = NULL, optimize = FALSE)
```

## Arguments

- string:

  A string in NWChem basis format. Empty links and the lines of

- symb:

  Character. Element symbol that selects one block of a basis text made
  of several blocks separated by lines `"END"` or `"#BASIS SET..."` (as
  in NWChem basis files): the block whose first line starts with this
  symbol is parsed, and an error is raised if there is none. Without
  such separators the whole text is one block. `NULL` parses all shells
  of the text as one basis. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- optimize:

  Optimize basis contraction. Convert the segment contracted. basis to
  the general contracted basis. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.parse` (copyright the PySCF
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

Docstring of `pyscf.gto.parse` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Parse the basis text which is in NWChem format. Return an internal
    basis format which can be assigned to attribute Mole$basis
    Empty lines, or the lines started with #, or the lines of "BASIS SET" and
    "END" will be ignored are ignored.

    Args:
        string : A string in NWChem basis format. Empty links and the lines of
        "BASIS SET" and "END" will be ignored

    Kwargs:
        optimize : Optimize basis contraction.  Convert the segment contracted
            basis to the general contracted basis.

    Examples:

    > mol <- gto_Mole()
    > mol$basis <- list(O = gto_parse("
    + #BASIS SET: (6s,3p) -> [2s,1p]
    + C    S
    +      71.6168370              0.15432897
    +      13.0450960              0.53532814
    +       3.5305122              0.44463454
    + C    SP
    +       2.9412494             -0.09996723             0.15591627
    +       0.6834831              0.39951283             0.60768372
    +       0.2222899              0.70011547             0.39195739
    + "))

    > gto_parse("
    + He    S
    +      13.6267000              0.1752300
    +       1.9993500              0.8934830
    +       0.3829930              0.0000000
    + He    S
    +      13.6267000              0.0000000
    +       1.9993500              0.0000000
    +       0.3829930              1.0000000
    + ", optimize = TRUE)
    [[0, [13.6267, 0.17523, 0.0], [1.99935, 0.893483, 0.0], [0.382993, 0.0, 1.0]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$parse` for direct access to the
Python object.
