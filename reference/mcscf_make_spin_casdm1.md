# Computes the one-particle spin density matrix of the active space from the spin-traced... (`pyscf.mcscf.make_spin_casdm1`)

Computes the one-particle spin density matrix of the active space from
the spin-traced active-space 1- and 2-RDMs (Eq. 3 of DOI
10.1002/qua.22320). Returns an ncas x ncas matrix. \[Reconstructed based
on pyscf source code, tested to work.\] R interface to the Python object
`pyscf.mcscf.make_spin_casdm1`.

## Usage

``` r
mcscf_make_spin_casdm1(casdm1, casdm2, spin = NULL, nelec = NULL)
```

## Arguments

- casdm1:

  Matrix (ncas x ncas). Spin-traced one-particle density matrix of the
  active space, as returned by the FCI solver's `$make_rdm12()`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- casdm2:

  Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density
  matrix of the active space, as returned by the FCI solver's
  `$make_rdm12()`. \[Reconstructed based on pyscf source code, tested to
  work.\]

- spin:

  Numeric. Total spin quantum number S of the state. If `NULL`, it is
  computed from \<S^2\>
  ([`mcscf_get_spin_square`](https://akihav-utu.github.io/RPySCF/reference/mcscf_get_spin_square.md))
  as sqrt(\<S^2\> + 1/4) - 1/2. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- nelec:

  Numeric. Total number of active electrons. If `NULL`, it is computed
  as the trace of `casdm1`. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.make_spin_casdm1`; the description and argument texts on
this page were written for RPySCF from the PySCF source code and are
marked \[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `spin` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$make_spin_casdm1` for direct access to the Python
object.
