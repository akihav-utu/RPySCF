# Mixin class with the QM/MM nuclear-gradient methods (MM charges in the... (`pyscf.qmmm.QMMMGrad`)

Mixin class with the QM/MM nuclear-gradient methods (MM charges in the
core-Hamiltonian gradient; `$grad_hcore_mm()` for gradients with respect
to MM atoms). The constructor only copies the attributes of `scf_grad`;
working QM/MM gradient objects are created with
[`qmmm_qmmm_grad_for_scf`](https://akihav-utu.github.io/RPySCF/reference/qmmm_qmmm_grad_for_scf.md)
or
[`qmmm_mm_charge_grad`](https://akihav-utu.github.io/RPySCF/reference/qmmm_add_mm_charges_grad.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.qmmm.QMMMGrad`.

## Usage

``` r
qmmm_QMMMGrad(scf_grad, ...)
```

## Arguments

- scf_grad:

  Nuclear gradient object of an SCF method whose attributes are copied;
  the class methods expect its `$base` to be a QM/MM SCF object (holding
  `mm_mol`). \[Reconstructed based on pyscf source code, tested to
  work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.qmmm.itrf.QMMMGrad` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.qmmm.QMMMGrad`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `scf_grad` and then sets the attributes
given in `...`, the same as
`pyscf_import("qmmm")$QMMMGrad(scf_grad)$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.qmmm.itrf.QMMMGrad` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_flags`
reconstructed from the PySCF source code and tested to work; of
`$to_gpu` taken from the PySCF help prose of the function the method
calls.)

- `$contract_hcore_mm(dm, mol = NULL)`:

  Nuclear gradients of the electronic energy with respect to MM atoms:

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$get_hcore(mol = NULL)`:

  (QM 1e grad) + \<-d/dX i\|q_mm/r_mm\|j\>

- `$grad_hcore_mm(dm, mol = NULL)`:

  Nuclear gradients of the electronic energy with respect to MM atoms:

- `$grad_nuc(mol = NULL, atmlst = NULL)`:

  Nuclear gradients of the QM-MM nuclear energy wrt QM atoms

- `$grad_nuc_mm(mol = NULL)`:

  Nuclear gradients of the QM-MM nuclear energy (in the form of point
  charge Coulomb interactions) with respect to MM atoms

- `$to_gpu()`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `atmlst`:

  (Installed default: `NULL`.)

- `de`:

  (Installed default: `NULL`.)

- `max_memory`:

  (Installed default: `4000`.)

- `unit`:

  (Installed default: `"au"`.)

- `verbose`:

  (Installed default: `0`.)

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers; `pyscf_import("qmmm")$QMMMGrad`
for direct access to the Python object.
