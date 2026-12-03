# Matrix u to rotate AO basis to a new orientation (`pyscf.gto.ao_rotation_matrix`)

Matrix u to rotate AO basis to a new orientation. R interface to the
Python object `pyscf.gto.ao_rotation_matrix`.

## Usage

``` r
gto_ao_rotation_matrix(mol, orientation)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- orientation:

  Numeric 3 x 3 rotation matrix. For the rotated molecule with atom
  coordinates `mol$atom_coords() %*% orientation`, the returned matrix
  `u` transforms AO-basis quantities of `mol`: orbital coefficients
  become `u %*% C` and the overlap matrix `u %*% S %*% t(u)`. (For
  coordinates `mol$atom_coords() %*% t(orientation)` use `t(u) %*% C`.)
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.ao_rotation_matrix` (copyright the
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

Docstring of `pyscf.gto.ao_rotation_matrix` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Matrix u to rotate AO basis to a new orientation.

    atom_new_coords = mol$atom_coords().dot(t(orientation))
    new_AO = u * mol$AO
    new_orbitals_coef = u %*% orbitals_coef

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$ao_rotation_matrix` for direct
access to the Python object.
