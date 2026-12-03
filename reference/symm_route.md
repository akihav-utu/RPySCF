# Pick orbitals to form a determinant which has the right symmetry (`pyscf.symm.route`)

Pick orbitals to form a determinant which has the right symmetry. If
solution is not found, return list() R interface to the Python object
`pyscf.symm.route`.

## Usage

``` r
symm_route(target, nelec, orbsym)
```

## Arguments

- target:

  Integer irrep ID of the wanted determinant (product of the occupied
  orbitals' irreps). \[Reconstructed based on pyscf source code, tested
  to work.\]

- nelec:

  Integer. Number of orbitals (electrons) to pick. \[Reconstructed based
  on pyscf source code, tested to work.\]

- orbsym:

  Integer vector. Irrep ID of each orbital (as in
  [`symm_label_orb_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_label_orb_symm.md)
  with `mol$irrep_id`). \[Reconstructed based on pyscf source code,
  tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.route` (copyright the PySCF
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

Docstring of `pyscf.symm.route` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Pick orbitals to form a determinant which has the right symmetry.
    If solution is not found, return list()

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers; `pyscf_import("symm")$route` for
direct access to the Python object.
