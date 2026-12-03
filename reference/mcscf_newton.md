# Second-order (Newton) solver for a CASSCF object (`pyscf.mcscf.newton`)

Returns a copy of a CASSCF object that uses the second-order (Newton)
CASSCF algorithm (calls `mc$newton()`); all attributes of `mc` are
copied, except that `max_cycle_micro` is set to 10, and a state-averaged
CASSCF stays state-averaged. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object `pyscf.mcscf.newton`.

## Usage

``` r
mcscf_newton(mc)
```

## Arguments

- mc:

  A CASSCF object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md)),
  possibly state-averaged; its attributes are copied into the returned
  second-order CASSCF object. \[Reconstructed based on pyscf source
  code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.newton`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers; `pyscf_import("mcscf")$newton`
for direct access to the Python object.
