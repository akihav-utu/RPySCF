# Convert the input Mole\$basis to the internal data format (`pyscf.gto.format_basis`)

Convert the input `Mole$basis` to the internal data format. R interface
to the Python object `pyscf.gto.format_basis`.

## Usage

``` r
gto_format_basis(basis_tab, sort_basis = TRUE)
```

## Arguments

- basis_tab:

  dict. Similar to `Mole$basis`, it \*\*cannot\*\* be a str

- sort_basis:

  Logical. If `TRUE`, the shells of each element are sorted by angular
  momentum (s shells first, then p, d, ...), as needed e.g. for basis
  decontraction; if `FALSE` they keep their input order. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `TRUE`.

## Value

Formatted `Mole$basis`

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.format_basis` (copyright the PySCF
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

Docstring of `pyscf.gto.format_basis` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Convert the input Mole$basis to the internal data format.

    ``{ atom: [(l, ((-exp, c_1, c_2, ..),
                    (-exp, c_1, c_2, ..))),
               (l, ((-exp, c_1, c_2, ..),
                    (-exp, c_1, c_2, ..)))], ... }``

    Args:
        basis_tab : dict
            Similar to Mole$basis, it **cannot** be a str

    Returns:
        Formatted Mole$basis

    Examples:

    > gto_format_basis(list(H = "sto-3g", `H^2` = "3-21g"))
    {'H': [[0,
        [3.4252509099999999, 0.15432897000000001],
        [0.62391373000000006, 0.53532813999999995],
        [0.16885539999999999, 0.44463454000000002]]],
     'H^2': [[0,
        [5.4471780000000001, 0.15628500000000001],
        [0.82454700000000003, 0.90469100000000002]],
        [0, [0.18319199999999999, 1.0]]]}

    > gto_format_basis(list(H = "gth-szv"))
    {'H': [[0,
        (8.3744350009, -0.0283380461),
        (1.8058681460, -0.1333810052),
        (0.4852528328, -0.3995676063),
        (0.1658236932, -0.5531027541)]]}

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$format_basis` for direct access to
the Python object.

## Examples

``` r
b <- gto_format_basis(list(H = "sto-3g"))
str(b$H)
#> List of 1
#>  $ :List of 4
#>   ..$ : int 0
#>   ..$ : num [1:2] 3.425 0.154
#>   ..$ : num [1:2] 0.624 0.535
#>   ..$ : num [1:2] 0.169 0.445
```
