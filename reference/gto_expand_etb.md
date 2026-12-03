# Generate the exponents of even tempered basis for Mole\$basis (`pyscf.gto.expand_etb`)

Generate the exponents of even tempered basis for `Mole$basis`. ..
math:: R interface to the Python object `pyscf.gto.expand_etb`.

## Usage

``` r
gto_expand_etb(l, n, alpha, beta)
```

## Arguments

- l:

  int. Angular momentum

- n:

  int. Number of GTOs

- alpha:

  Numeric. Smallest exponent (Bohr^-2) of the even-tempered series: the
  exponents are alpha \* beta^(i - 1) for i = 1, ..., n, returned from
  the largest to the smallest, each as an uncontracted shell.
  \[Reconstructed based on pyscf source code, tested to work.\]

- beta:

  Numeric. Ratio between successive exponents of the even-tempered
  series (exponents alpha \* beta^(i - 1), i = 1, ..., n); values
  greater than 1 give distinct, increasing exponents. \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

Formatted `Mole$basis`

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.expand_etb` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `l`, `n` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.expand_etb` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Generate the exponents of even tempered basis for Mole$basis.
    .. math::

        e = e^{-\alpha * \beta^{i-1}} for i = 1 .. n

    Args:
        l : int
            Angular momentum
        n : int
            Number of GTOs

    Returns:
        Formatted Mole$basis

    Examples:

    > gto_expand_etb(1L, 3L, 1.5, 2L)
    [[1, [6.0, 1]], [1, [3.0, 1]], [1, [1.5, 1]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$expand_etb` for direct access to
the Python object.
