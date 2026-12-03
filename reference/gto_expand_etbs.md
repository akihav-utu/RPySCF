# Generate even tempered basis (`pyscf.gto.expand_etbs`)

Generate even tempered basis. See also `expand_etb` R interface to the
Python object `pyscf.gto.expand_etbs`. The same Python object is also
available as `etbs` (R: `gto_etbs`).

## Usage

``` r
gto_expand_etbs(etbs)

gto_etbs(etbs)
```

## Arguments

- etbs:

  A list of even-tempered basis specifications, each
  `list(l, n, alpha, beta)`: angular momentum, number of functions (both
  integers, e.g. `list(0L, 2L, 1.5, 2)`), smallest exponent and ratio
  (exponents alpha \* beta^i, i = 0, ..., n - 1); see
  [`gto_expand_etb`](https://akihav-utu.github.io/RPySCF/reference/gto_expand_etb.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

Formatted `Mole$basis`

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.expand_etbs` (copyright the PySCF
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

Docstring of `pyscf.gto.expand_etbs` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Generate even tempered basis.  See also expand_etb

    Args:
        etbs = [(l, n, alpha, beta), (l, n, alpha, beta),...]

    Returns:
        Formatted Mole$basis

    Examples:

    > gto_expand_etbs(list(list(0L, 2L, 1.5, 2.0), list(1L, 2L, 1L, 2.0)))
    [[0, [6.0, 1]], [0, [3.0, 1]], [1, [1., 1]], [1, [2., 1]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$expand_etbs` for direct access to
the Python object.
