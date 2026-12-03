# One-particle density matrix in AO representation (`pyscf.mcscf.make_rdm1`)

One-particle density matrix in AO representation R interface to the
Python object `pyscf.mcscf.make_rdm1`.

## Usage

``` r
mcscf_make_rdm1(casscf, mo_coeff = NULL, ci = NULL, ...)
```

## Arguments

- casscf:

  an `CASSCF` or `CASCI` object

- mo_coeff:

  ndarray. Orbital coefficients. If not given, take casscf\$mo_coeff.
  PySCF default: `NULL`.

- ci:

  ndarray. CAS space FCI coefficients. If not given, take casscf\$ci.
  PySCF default: `NULL`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.make_rdm1` (copyright the PySCF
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

Docstring of `pyscf.mcscf.make_rdm1` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    One-particle density matrix in AO representation

    Args:
        casscf : an CASSCF or CASCI object

    Kwargs:
        ci : ndarray
            CAS space FCI coefficients. If not given, take casscf$ci.
        mo_coeff : ndarray
            Orbital coefficients. If not given, take casscf$mo_coeff.

    Examples:

    > scipy <- reticulate::import("scipy")
    > library(RPySCF)
    > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "sto-3g", verbose = 0L)
    > mf <- scf_RHF(mol)
    > res <- mf$scf()
    > mc <- mcscf_CASSCF(mf, 6L, 6L)
    > res <- mc$kernel()
    > natocc <- scipy$linalg$eigh(mcscf_make_rdm1(mc), mf$get_ovlp(), type = 2L)[[1]]
    > print(natocc)
    [ 0.0121563   0.0494735   0.0494735   1.95040395  1.95040395  1.98808879
      2.          2.          2.          2.        ]

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$make_rdm1` for direct access to the Python
object.
