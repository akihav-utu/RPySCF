# Alpha and beta one-particle density matrices in AO representation (`pyscf.mcscf.make_rdm1s`)

Alpha and beta one-particle density matrices in AO representation R
interface to the Python object `pyscf.mcscf.make_rdm1s`.

## Usage

``` r
mcscf_make_rdm1s(casscf, mo_coeff = NULL, ci = NULL, ...)
```

## Arguments

- casscf:

  A CASSCF or CASCI object (spin-restricted or UHF-based) after a
  calculation; its alpha and beta one-particle density matrices in the
  AO basis are returned as a list of two matrices. \[Reconstructed based
  on pyscf source code, tested to work.\]

- mo_coeff:

  Orbital coefficients (a matrix, or for UHF-based objects a list of two
  matrices); `NULL` uses `casscf$mo_coeff`. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ci:

  Active-space CI vector; `NULL` uses `casscf$ci`. \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.make_rdm1s` (copyright the PySCF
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

Docstring of `pyscf.mcscf.make_rdm1s` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Alpha and beta one-particle density matrices in AO representation

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$make_rdm1s` for direct access to the Python
object.
