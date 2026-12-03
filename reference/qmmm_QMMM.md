# Empty marker (mixin) class that PySCF uses to recognize QM/MM methods (`pyscf.qmmm.QMMM`)

Empty marker (mixin) class that PySCF uses to recognize QM/MM methods;
the object created has no functionality of its own. QM/MM methods are
created with
[`qmmm_mm_charge`](https://akihav-utu.github.io/RPySCF/reference/qmmm_add_mm_charges.md)
or
[`qmmm_qmmm_for_scf`](https://akihav-utu.github.io/RPySCF/reference/qmmm_qmmm_for_scf.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.qmmm.QMMM`.

## Usage

``` r
qmmm_QMMM(...)
```

## Arguments

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.qmmm.itrf.QMMM` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.qmmm.QMMM`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object and then sets the attributes given in `...`,
the same as `pyscf_import("qmmm")$QMMM()$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers; `pyscf_import("qmmm")$QMMM` for
direct access to the Python object.
