# Detect whether the given molecule is chiral molecule or two molecules are chiral isomers (`pyscf.gto.chiral_mol`)

Detect whether the given molecule is chiral molecule or two molecules
are chiral isomers. R interface to the Python object
`pyscf.gto.chiral_mol`.

## Usage

``` r
gto_chiral_mol(mol1, mol2 = NULL)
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
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.chiral_mol` (copyright the PySCF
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

Docstring of `pyscf.gto.chiral_mol` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Detect whether the given molecule is chiral molecule or two molecules
    are chiral isomers.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$chiral_mol` for direct access to
the Python object.
