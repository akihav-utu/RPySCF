# Check whether the declared symmetry (gpname) exists in the system (`pyscf.symm.check_symm`)

Check whether the declared symmetry (gpname) exists in the system R
interface to the Python object `pyscf.symm.check_symm`. The same Python
object is also available as `check_given_symm` (R:
`symm_check_given_symm`).

## Usage

``` r
symm_check_symm(gpname, atoms, basis = NULL)

symm_check_given_symm(gpname, atoms, basis = NULL)
```

## Arguments

- gpname:

  str. point group name

- atoms:

  list. \[\[symbol, \[x, y, z\]\], \[symbol, \[x, y, z\]\], ...\]

- basis:

  Named list mapping element symbols or atom labels to basis sets (e.g.
  `` mol$`_basis` ``). Used to decide which atoms are equivalent: atoms
  with different labels (such as `"H"` and `"H1"`) are equivalent only
  when `basis` gives them the same basis. The basis functions themselves
  are not checked. \[Taken from pyscf help prose\]. PySCF default:
  `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.check_symm` (copyright the PySCF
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

Docstring of `pyscf.symm.check_symm` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Check whether the declared symmetry (gpname) exists in the system

    If basis is specified, this function checks also the basis functions have
    the required symmetry.

    Args:
        gpname: str
            point group name
        atoms: list
            [[symbol, [x, y, z]], [symbol, [x, y, z]], ...]

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$check_symm` for direct access to the Python
object.
