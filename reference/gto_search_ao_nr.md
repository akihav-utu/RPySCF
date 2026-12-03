# Search the first basis function id (\*\*not\*\* the shell id) which matches the given... (`pyscf.gto.search_ao_nr`)

Search the first basis function id (\*\*not\*\* the shell id) which
matches the given atom-id, angular momentum magnetic angular momentum,
principal shell. R interface to the Python object
`pyscf.gto.search_ao_nr`.

## Usage

``` r
gto_search_ao_nr(mol, atm_id, l, m, atmshell)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atm_id:

  int. atom id, 0-based

- l:

  int. angular momentum

- m:

  int. magnetic angular momentum

- atmshell:

  int. principal quantum number

## Value

basis function id, 0-based. If not found, return NULL

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.search_ao_nr` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `atm_id`, `l`, `m`, `atmshell` are sent as Python
`int`. R matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.search_ao_nr` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Search the first basis function id (**not** the shell id) which matches
    the given atom-id, angular momentum magnetic angular momentum, principal shell.

    Args:
        atm_id : int
            atom id, 0-based
        l : int
            angular momentum
        m : int
            magnetic angular momentum
        atmshell : int
            principal quantum number

    Returns:
        basis function id, 0-based.  If not found, return NULL

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
    > mol$search_ao_nr(1L, 1L, -1L, 3L)  # Cl 3px
    7

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$search_ao_nr` for direct access to
the Python object.
