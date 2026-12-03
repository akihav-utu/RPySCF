# Search the first basis/shell id (\*\*not\*\* the basis function id) which matches the... (`pyscf.gto.search_shell_id`)

Search the first basis/shell id (\*\*not\*\* the basis function id)
which matches the given atom-id and angular momentum R interface to the
Python object `pyscf.gto.search_shell_id`.

## Usage

``` r
gto_search_shell_id(mol, atm_id, l)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atm_id:

  int. atom id, 0-based

- l:

  int. angular momentum

## Value

basis id, 0-based. If not found, return NULL

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.search_shell_id` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `atm_id`, `l` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.search_shell_id` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Search the first basis/shell id (**not** the basis function id) which
    matches the given atom-id and angular momentum

    Args:
        atm_id : int
            atom id, 0-based
        l : int
            angular momentum

    Returns:
        basis id, 0-based.  If not found, return NULL

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
    > mol$search_shell_id(1L, 1L)  # Cl p shell
    4
    > mol$search_shell_id(1L, 2L)  # Cl d shell
    None

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$search_shell_id` for direct access
to the Python object.
