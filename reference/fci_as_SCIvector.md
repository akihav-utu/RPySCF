# Attach the alpha and beta strings to selected CI coefficients (`pyscf.fci.as_SCIvector`)

Attach the alpha and beta strings to selected CI coefficients. R
interface to the Python object `pyscf.fci.as_SCIvector`.

## Usage

``` r
fci_as_SCIvector(civec, ci_strs)
```

## Arguments

- civec:

  2D array. Coefficients, of shape (len(ci_strs\[0\]),
  len(ci_strs\[1\])).

- ci_strs:

  tuple of two 1D integer arrays. Alpha and beta occupation strings, as
  produced by fci\$cistring\$make_strings.

## Value

An SCIvector view of civec.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.fci.as_SCIvector` (copyright the PySCF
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

Docstring of `pyscf.fci.as_SCIvector` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Attach the alpha and beta strings to selected CI coefficients.

    Args:
        civec : 2D array
            Coefficients, of shape (len(ci_strs[0]), len(ci_strs[1])).
        ci_strs : tuple of two 1D integer arrays
            Alpha and beta occupation strings, as produced by
            fci$cistring$make_strings.

    Returns:
        An SCIvector view of civec.

    Examples:

    > cistring <- pyscf_import("fci.cistring")
    > numpy <- reticulate::import("numpy")
    > strs <- list(cistring$make_strings(0:1, 1L), numpy$asarray(list(0L)))
    > civec <- fci_as_SCIvector(rbind(c(1.0), c(0.0)), strs)

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers;
`pyscf_import("fci")$as_SCIvector` for direct access to the Python
object.
