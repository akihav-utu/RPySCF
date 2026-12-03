# Check whether two molecules use the same basis sets (`pyscf.gto.same_basis_set`)

Check whether two molecules use the same basis sets. The two molecules
can have different geometry. R interface to the Python object
`pyscf.gto.same_basis_set`.

## Usage

``` r
gto_same_basis_set(mol1, mol2)
```

## Arguments

- mol1:

  The first molecule: A PySCF `Mole` object (molecule with atoms and
  basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- mol2:

  The second molecule: A PySCF `Mole` object (molecule with atoms and
  basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.same_basis_set` (copyright the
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

Docstring of `pyscf.gto.same_basis_set` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Check whether two molecules use the same basis sets.
    The two molecules can have different geometry.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$same_basis_set` for direct access
to the Python object.
