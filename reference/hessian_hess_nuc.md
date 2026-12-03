# Nuclear-repulsion contribution to the Hessian (`pyscf.hessian.hess_nuc`)

Computes the second derivatives of the nuclear repulsion energy with
respect to the nuclear coordinates (Hartree/Bohr^2). Returns an array of
dimension natm x natm x 3 x 3 (atoms, atoms, x/y/z, x/y/z), restricted
to the atoms in `atmlst` if given. \[Reconstructed based on pyscf source
code, tested to work.\] R interface to the Python object
`pyscf.hessian.hess_nuc`.

## Usage

``` r
hessian_hess_nuc(mol, atmlst = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atmlst:

  Integer vector of atom indices (0-based), e.g. `c(0L, 2L)`; if given,
  only the blocks for these atoms are returned (a double vector such as
  `c(0, 2)` gives an error). For a single atom use `array(0L)` to keep
  the four dimensions. If NULL, all atoms are included. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.hessian.hess_nuc`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.hessian`](https://akihav-utu.github.io/RPySCF/reference/pyscf.hessian.md)
for an overview of all `hessian` wrappers;
`pyscf_import("hessian")$hess_nuc` for direct access to the Python
object.
