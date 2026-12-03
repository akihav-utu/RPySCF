# Returns an FCI solver object chosen by symmetry and spin (`pyscf.fci.solver`)

Returns an FCI solver object chosen by symmetry and spin: a
point-group-symmetry solver (direct_spin1_symm, or direct_spin0_symm for
`singlet = TRUE`) if symmetry is used, otherwise direct_spin1 (or
direct_spin0). If `symm` is `NULL`, `mol$symmetry` decides (see also
[`fci_FCI`](https://akihav-utu.github.io/RPySCF/reference/fci_FCI.md)).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.fci.solver`.

## Usage

``` r
fci_solver(mol = NULL, singlet = FALSE, symm = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- singlet:

  Logical. If `TRUE`, return the spin-0 (singlet) solver, direct_spin0
  or direct_spin0_symm; otherwise the general direct_spin1 or
  direct_spin1_symm solver. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `FALSE`.

- symm:

  Logical. Whether to return a point-group-symmetry solver
  (direct_spin1_symm or direct_spin0_symm). `NULL` takes `mol$symmetry`
  when `mol` is given; with neither, a solver without symmetry is
  returned. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.fci.solver`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$solver` for
direct access to the Python object.
