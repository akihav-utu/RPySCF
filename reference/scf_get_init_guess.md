# Generate density matrix for initial guess (`pyscf.scf.get_init_guess`)

Generate density matrix for initial guess R interface to the Python
object `pyscf.scf.get_init_guess`.

## Usage

``` r
scf_get_init_guess(mol, key = "minao", ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- key:

  str. One of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e',
  'sap', 'chkfile'. PySCF default: `"minao"`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.get_init_guess` (copyright the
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

Docstring of `pyscf.scf.get_init_guess` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Generate density matrix for initial guess

    Kwargs:
        key : str
            One of 'minao', 'atom', 'huckel', 'mod_huckel', 'hcore', '1e', 'sap', 'chkfile'.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$get_init_guess` for direct access
to the Python object.
