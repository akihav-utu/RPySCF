# Derivatives of nuclear repulsion energy wrt nuclear coordinates (`pyscf.grad.grad_nuc`)

Derivatives of nuclear repulsion energy wrt nuclear coordinates R
interface to the Python object `pyscf.grad.grad_nuc`.

## Usage

``` r
grad_grad_nuc(mol, atmlst = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atmlst:

  Integer vector of 0-based atom indices: only the rows of these atoms
  (in the given order) are returned. With `NULL` all atoms are returned.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.grad.grad_nuc` (copyright the PySCF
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

Docstring of `pyscf.grad.grad_nuc` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Derivatives of nuclear repulsion energy wrt nuclear coordinates

## See also

[`pyscf.grad`](https://akihav-utu.github.io/RPySCF/reference/pyscf.grad.md)
for an overview of all `grad` wrappers; `pyscf_import("grad")$grad_nuc`
for direct access to the Python object.
