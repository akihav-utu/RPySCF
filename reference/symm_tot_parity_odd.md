# Tells whether the real spherical harmonic with angular momentum l and component m... (`pyscf.symm.tot_parity_odd`)

Tells whether the real spherical harmonic with angular momentum `l` and
component `m` changes sign under a D2h symmetry operation. Returns 1
(odd) or 0 (even). \[Reconstructed based on pyscf source code, tested to
work.\] R interface to the Python object `pyscf.symm.tot_parity_odd`.

## Usage

``` r
symm_tot_parity_odd(op, l, m)
```

## Arguments

- op:

  Character. Name of a D2h operation: `"E"`, `"C2x"`, `"C2y"`, `"C2z"`,
  `"i"`, `"sx"`, `"sy"` or `"sz"`. \[Reconstructed based on pyscf source
  code, tested to work.\]

- l:

  Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).
  \[Reconstructed based on pyscf source code, tested to work.\]

- m:

  Integer from -l to l selecting the real spherical GTO component:
  `l + m` is its 0-based position in PySCF's ordering of the 2l + 1
  components (for l = 1 the order is p_x, p_y, p_z, so m = -1 is p_x;
  for l = 2 m = -2 is d_xy and m = 0 is d_z2). \[Reconstructed based on
  pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.tot_parity_odd`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `l` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$tot_parity_odd` for direct access to the Python
object.
