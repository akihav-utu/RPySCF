# Find the index of the AO basis function based on the given ao_label (`pyscf.gto.search_ao_label`)

Find the index of the AO basis function based on the given ao_label R
interface to the Python object `pyscf.gto.search_ao_label`.

## Usage

``` r
gto_search_ao_label(mol, label)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- label:

  AO label pattern: a character string (regular expression matched
  against the formatted labels of
  [`gto_ao_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_labels.md),
  e.g. `"O 2p"` or `"H.*s"`), a character vector of such patterns (an AO
  matching any of them is selected), or an R function that takes a label
  and returns `TRUE`/`FALSE`. The result holds the 0-based indices of
  the matching AOs. \[Reconstructed based on pyscf source code, tested
  to work.\]

## Value

A list of index for the AOs that matches the given ao_label RE pattern

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.search_ao_label` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.search_ao_label` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Find the index of the AO basis function based on the given ao_label

    Args:
        ao_label : string or a list of strings
            The regular expression pattern to match the orbital labels
            returned by mol$ao_labels()

    Returns:
        A list of index for the AOs that matches the given ao_label RE pattern

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "ccpvtz")
    > mol$search_ao_label("Cl.*p")
    [19 20 21 22 23 24 25 26 27 28 29 30]
    > mol$search_ao_label("Cl 2p")
    [19 20 21]
    > mol$search_ao_label(c("Cl.*d", "Cl 4p"))
    [25 26 27 31 32 33 34 35 36 37 38 39 40]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$search_ao_label` for direct access
to the Python object.
