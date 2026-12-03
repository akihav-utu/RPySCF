# Deprecated (`pyscf.mrpt.sc_nevpt`)

Deprecated: computes the strongly contracted NEVPT2 correlation energy
(Hartree) of a CASCI/CASSCF object by running
[`mrpt_NEVPT`](https://akihav-utu.github.io/RPySCF/reference/mrpt_NEVPT.md)`(mc)$kernel()`,
and returns it. A deprecation warning is issued. \[Reconstructed based
on pyscf source code, tested to work.\] R interface to the Python object
`pyscf.mrpt.sc_nevpt`. The same Python object is also available as
`NEVPT2` (R: `mrpt_NEVPT2`).

## Usage

``` r
mrpt_sc_nevpt(mc, ci = NULL, verbose = NULL)

mrpt_NEVPT2(mc, ci = NULL, verbose = NULL)
```

## Arguments

- mc:

  A converged CASCI or CASSCF object, e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- ci:

  Ignored (only triggers a warning); for excited states use
  [`mrpt_NEVPT`](https://akihav-utu.github.io/RPySCF/reference/mrpt_NEVPT.md)
  with its `root` argument. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- verbose:

  Not used: the function does not pass it on; the NEVPT2 calculation
  uses the verbosity of `mc`. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mrpt.sc_nevpt`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `verbose` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mrpt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mrpt.md)
for an overview of all `mrpt` wrappers; `pyscf_import("mrpt")$sc_nevpt`
for direct access to the Python object.
