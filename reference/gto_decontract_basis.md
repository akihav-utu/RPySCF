# Decontract the basis of a Mole or a Cell (`pyscf.gto.decontract_basis`)

Decontract the basis of a Mole or a Cell. Returns a Mole (Cell) object
with the uncontracted basis environment and a list of coefficients that
transform the uncontracted basis to the original basis. Each element in
the coefficients list corresponds to one shell of the original Mole
(Cell). R interface to the Python object `pyscf.gto.decontract_basis`.

## Usage

``` r
gto_decontract_basis(mol, atoms = NULL, to_cart = FALSE, aggregate = FALSE)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atoms:

  list or str. Atoms on which the basis to be decontracted. By default,
  all basis are decontracted. PySCF default: `NULL`.

- to_cart:

  bool. Decontract basis and transfer to Cartesian basis. PySCF default:
  `FALSE`.

- aggregate:

  bool. Whether to aggregate the transformation coefficients into a
  giant transformation matrix. PySCF default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.decontract_basis` (copyright the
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

Docstring of `pyscf.gto.decontract_basis` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Decontract the basis of a Mole or a Cell.  Returns a Mole (Cell) object
    with the uncontracted basis environment and a list of coefficients that
    transform the uncontracted basis to the original basis. Each element in
    the coefficients list corresponds to one shell of the original Mole (Cell).

    Kwargs:
        atoms: list or str
            Atoms on which the basis to be decontracted. By default, all basis
            are decontracted
        to_cart: bool
            Decontract basis and transfer to Cartesian basis
        aggregate: bool
            Whether to aggregate the transformation coefficients into a giant
            transformation matrix

    Examples:

    > mol <- gto_M(atom = "Ne", basis = "ccpvdz")
    > res <- mol$decontract_basis()
    > pmol <- res[[1]]
    > ctr_coeff <- res[[2]]
    > c <- as.matrix(Matrix::bdiag(ctr_coeff))
    > s <- t(c) %*% pmol$intor("int1e_ovlp") %*% c
    > max(abs(s - mol$intor("int1e_ovlp")))
    0.0

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$decontract_basis` for direct access
to the Python object.
