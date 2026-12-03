# Computes the spin-traced one- and two-particle density matrices of a spin-restricted... (`pyscf.mcscf.make_rdm12`)

Computes the spin-traced one- and two-particle density matrices of a
spin-restricted CASCI/CASSCF wave function, including the doubly
occupied core orbitals, transformed to the AO basis. Returns a list of
the 1-RDM (nao x nao matrix) and the 2-RDM (nao x nao x nao x nao
array). \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.make_rdm12`.

## Usage

``` r
mcscf_make_rdm12(casscf, mo_coeff = NULL, ci = NULL)
```

## Arguments

- casscf:

  A spin-restricted CASCI or CASSCF object (e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md));
  its `fcisolver`, `ncas`, `nelecas` and `ncore` are used.
  \[Reconstructed based on pyscf source code, tested to work.\]

- mo_coeff:

  Matrix (nao x nmo) of spin-restricted MO coefficients used to
  transform the density matrices to the AO basis; `NULL` uses
  `casscf$mo_coeff`. UHF-type (alpha/beta) coefficients are not allowed.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ci:

  CI vector of the active space passed to the FCI solver's
  `$make_rdm12()`; `NULL` uses `casscf$ci`. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.make_rdm12`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$make_rdm12` for direct access to the Python
object.
