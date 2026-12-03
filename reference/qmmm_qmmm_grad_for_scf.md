# Add the potential of MM particles to SCF (HF and DFT) object and then generate the... (`pyscf.qmmm.qmmm_grad_for_scf`)

Add the potential of MM particles to SCF (HF and DFT) object and then
generate the corresponding QM/MM gradients method for the QM system. R
interface to the Python object `pyscf.qmmm.qmmm_grad_for_scf`.

## Usage

``` r
qmmm_qmmm_grad_for_scf(scf_grad)
```

## Arguments

- scf_grad:

  A gradients object, e.g. from
  [`grad_RHF`](https://akihav-utu.github.io/RPySCF/reference/grad_RHF.md)`(mf)`,
  of an SCF object `mf` that comes from
  [`qmmm_mm_charge`](https://akihav-utu.github.io/RPySCF/reference/qmmm_add_mm_charges.md)
  (an error otherwise). One that already includes the QM/MM terms, such
  as `mf$nuc_grad_method()`, is returned unchanged. \[Reconstructed
  based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.qmmm.qmmm_grad_for_scf` (copyright the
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

Docstring of `pyscf.qmmm.qmmm_grad_for_scf` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Add the potential of MM particles to SCF (HF and DFT) object and then
    generate the corresponding QM/MM gradients method for the QM system.

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers;
`pyscf_import("qmmm")$qmmm_grad_for_scf` for direct access to the Python
object.
