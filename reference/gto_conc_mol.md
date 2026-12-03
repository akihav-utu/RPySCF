# Concatenate two Mole objects (`pyscf.gto.conc_mol`)

Concatenate two Mole objects. R interface to the Python object
`pyscf.gto.conc_mol`.

## Usage

``` r
gto_conc_mol(mol1, mol2)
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
PySCF 2.15.0 docstrings of `pyscf.gto.conc_mol` (copyright the PySCF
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

Docstring of `pyscf.gto.conc_mol` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Concatenate two Mole objects.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$conc_mol` for direct access to the
Python object.

## Examples

``` r
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
he <- gto_M(atom = "He 0 0 5", verbose = 0)
gto_conc_mol(h2, he)$natm
#> [1] 3
```
