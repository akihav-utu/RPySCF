# Empty marker (tag) class with no attributes or methods (`pyscf.mcpdft.MultiStateMCPDFTSolver`)

Empty marker (tag) class with no attributes or methods. PySCF uses it to
recognise multi-state MC-PDFT objects (MS-PDFT and L-PDFT methods derive
from it); it is not used for calculations on its own. \[Reconstructed
based on pyscf source code, tested to work.\] R interface to the Python
object `pyscf.mcpdft.MultiStateMCPDFTSolver`.

## Usage

``` r
mcpdft_MultiStateMCPDFTSolver(...)
```

## Arguments

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcpdft.MultiStateMCPDFTSolver` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcpdft.MultiStateMCPDFTSolver`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\]. Method
summaries not named in the note above the Methods list are taken from
the PySCF docstrings of the methods (copyright the PySCF developers,
Apache License 2.0).

Creates the Python object and then sets the attributes given in `...`,
the same as `pyscf_import("mcpdft")$MultiStateMCPDFTSolver()$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcpdft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcpdft.md)
for an overview of all `mcpdft` wrappers;
`pyscf_import("mcpdft")$MultiStateMCPDFTSolver` for direct access to the
Python object.
