# Converts an existing CASCI/CASSCF object into an MC-PDFT object (`pyscf.mcpdft.get_mcpdft_child_class`)

Converts an existing CASCI/CASSCF object into an MC-PDFT object: builds
a new class derived from the MC-PDFT base class and the class of `mc`,
creates an instance with the given on-top functional and copies all
attributes of `mc` into it. Returns the MC-PDFT object. \[Reconstructed
based on pyscf source code, tested to work.\] R interface to the Python
object `pyscf.mcpdft.get_mcpdft_child_class`.

## Usage

``` r
mcpdft_get_mcpdft_child_class(mc, ot, ...)
```

## Arguments

- mc:

  A CASCI or CASSCF object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md));
  its SCF object, `ncas` and `nelecas` are used to create the MC-PDFT
  object and all its attributes are copied to it. \[Reconstructed based
  on pyscf source code, tested to work.\]

- ot:

  On-top pair-density functional: a character string consisting of the
  prefix `"t"` (translated) or `"ft"` (fully translated) and a Kohn-Sham
  functional name, e.g. `"tPBE"`, or an on-top functional object. A
  hybrid Kohn-Sham part can be built with
  [`mcpdft_hyb`](https://akihav-utu.github.io/RPySCF/reference/mcpdft_hyb.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcpdft.get_mcpdft_child_class`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcpdft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcpdft.md)
for an overview of all `mcpdft` wrappers;
`pyscf_import("mcpdft")$get_mcpdft_child_class` for direct access to the
Python object.
