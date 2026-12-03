# Mixin class for post-SCF methods (e.g (`pyscf.qmmm.QMMMPostSCF`)

Mixin class for post-SCF methods (e.g.
[`mcscf_CASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASCI.md))
with MM charges. The constructor copies the attributes of `method`, adds
the MM charges to `method$_scf`, runs that SCF and takes its `mo_coeff`
and `mo_energy`. It is normally combined with the method class by
[`qmmm_qmmm_for_scf`](https://akihav-utu.github.io/RPySCF/reference/qmmm_qmmm_for_scf.md)
rather than called directly. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object
`pyscf.qmmm.QMMMPostSCF`.

## Usage

``` r
qmmm_QMMMPostSCF(method, mm_mol = NULL, ...)
```

## Arguments

- method:

  Post-SCF object (e.g. CASCI) with an `$_scf` attribute; its attributes
  are copied. \[Reconstructed based on pyscf source code, tested to
  work.\]

- mm_mol:

  MM molecule with the positions and charges of the MM particles (e.g.
  from
  [`qmmm_create_mm_mol`](https://akihav-utu.github.io/RPySCF/reference/qmmm_create_mm_mol.md)).
  Required in practice: with `NULL` an empty
  [`gto_Mole`](https://akihav-utu.github.io/RPySCF/reference/gto_Mole.md)
  is used, which lacks the MM charge settings, and the SCF run in the
  constructor gives an error. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.qmmm.itrf.QMMMPostSCF` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.qmmm.QMMMPostSCF`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `method`, `mm_mol` and then sets the
attributes given in `...`, the same as
`pyscf_import("qmmm")$QMMMPostSCF(method, mm_mol)$set(...)`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.qmmm.itrf.QMMMPostSCF` object, called
with `$` and the Python argument names. Their arguments are converted
like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$undo_qmmm`
reconstructed from the PySCF source code and tested to work; of
`$to_gpu` taken from the PySCF help prose of the function the method
calls.)

- `$to_gpu()`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$undo_qmmm()`:

  Returns a view of the post-SCF object without the QM/MM layer, whose
  `$_scf` is also replaced by its `$undo_qmmm()`; the original object is
  not changed.

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers;
`pyscf_import("qmmm")$QMMMPostSCF` for direct access to the Python
object.
