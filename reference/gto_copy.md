# Deepcopy of the given Mole object (`pyscf.gto.copy`)

Deepcopy of the given `Mole` object R interface to the Python object
`pyscf.gto.copy`.

## Usage

``` r
gto_copy(mol, deep = TRUE)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- deep:

  Logical. `TRUE` copies the integral arrays (`_atm`, `_bas`, `_env`,
  `_ecpbas`) and the atom, basis, ECP and pseudopotential data, so the
  copy is independent of `mol`. `FALSE` returns a new Mole object that
  shares these data with `mol`. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `TRUE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.copy` (copyright the PySCF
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

Docstring of `pyscf.gto.copy` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Deepcopy of the given Mole object

    Some attributes are shared between the original and copied objects.
    Deepcopy is utilized here to ensure that operations on the copied object do
    not affect the original object.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$copy` for direct access to the
Python object.
