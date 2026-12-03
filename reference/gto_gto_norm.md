# Normalized factor for GTO radial part g=r^l e^{-\alpha r^2} (`pyscf.gto.gto_norm`)

Normalized factor for GTO radial part `g=r^l e^{-\alpha r^2}` R
interface to the Python object `pyscf.gto.gto_norm`.

## Usage

``` r
gto_gto_norm(l, expnt)
```

## Arguments

- l:

  int. angular momentum

- expnt:

  exponent `\alpha`

## Value

normalization factor

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.gto_norm` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `l` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.gto_norm` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Normalized factor for GTO radial part   g=r^l e^{-\alpha r^2}

    .. math::

        \frac{1}{\sqrt{\int g^2 r^2 dr}}
        = \sqrt{\frac{2^{2l+3} (l+1)! (2a)^{l+1.5}}{(2l+2)!\sqrt{\pi}}}

    Ref: H. B. Schlegel and M. J. Frisch, Int. J. Quant.  Chem., 54(1995), 83-87.

    Args:
        l (int):
            angular momentum
        expnt :
            exponent \alpha

    Returns:
        normalization factor

    Examples:

    > print(gto_gto_norm(0L, 1L))
    2.5264751109842591

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$gto_norm` for direct access to the
Python object.
