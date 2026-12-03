# Add the potential of MM particles to SCF (HF and DFT) method or CASCI method then... (`pyscf.qmmm.qmmm_for_scf`)

Add the potential of MM particles to SCF (HF and DFT) method or CASCI
method then generate the corresponding QM/MM method for the QM system. R
interface to the Python object `pyscf.qmmm.qmmm_for_scf`.

## Usage

``` r
qmmm_qmmm_for_scf(method, mm_mol)
```

## Arguments

- method:

  The QM method to which the potential of the MM particles is added: an
  SCF (HF or DFT) object or a CASCI/CASSCF object; the corresponding
  QM/MM object is returned. If `method` already is a QM/MM object, only
  its MM particles are replaced. Other objects raise an error. \[Taken
  from pyscf help prose\]

- mm_mol:

  MM Mole object

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.qmmm.qmmm_for_scf` (copyright the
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

Docstring of `pyscf.qmmm.qmmm_for_scf` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Add the potential of MM particles to SCF (HF and DFT) method or CASCI
    method then generate the corresponding QM/MM method for the QM system.

    Args:
        mm_mol : MM Mole object

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers;
`pyscf_import("qmmm")$qmmm_for_scf` for direct access to the Python
object.
