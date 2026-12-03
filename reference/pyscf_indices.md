# Convert between PySCF's 0-based and R's 1-based indices

PySCF counts atoms, shells, atomic orbitals (AOs) and molecular orbitals
from 0; R counts from 1. RPySCF passes index *values* between the two
unchanged, because a number cannot be identified as an index or a count
(in PySCF, `frozen = 1` freezes one orbital, while `frozen = [1]`
freezes orbital number 1). These helpers make the conversion explicit
where it is wanted:

## Usage

``` r
idx1(x)

idx0(x)

ao_by_atom(mol, spinor = FALSE)

shells_by_atom(mol)
```

## Arguments

- x:

  For `idx1()`: 0-based index values (a number, vector, matrix, NumPy
  array or a list of these). For `idx0()`: 1-based R indices (a vector,
  or a list of vectors for nested lists such as the alpha and beta parts
  of `frozen` in unrestricted methods).

- mol:

  A built PySCF `Mole` (or periodic `Cell`) object.

- spinor:

  Logical; for relativistic two-component (spinor) AOs use
  `mol$aoslice_2c_by_atom()` instead of the default AO layout of `mol`
  (spherical or Cartesian, following `mol$cart`).

## Value

`idx1()`: an integer vector, matrix or list with the same shape as `x`.
`idx0()`: a Python list of Python ints (nested for list input).
`ao_by_atom()`, `shells_by_atom()`: a named list with one integer vector
per atom (names like `"O1"`, `"H2"`, from the atom symbol and its
1-based number).

## Details

- `idx1()` turns 0-based PySCF index values into 1-based R indices, e.g.
  the result of `mol$search_ao_label()`.

- `idx0()` turns 1-based R indices into a 0-based Python *list* of
  integers, to pass to PySCF (e.g. `frozen = idx0(1)`). The result is
  always a list, even for one index; a plain R `c(0)` would reach Python
  as the number 0 (a count), not as the list `[0]`.

- `ao_by_atom()` gives the AOs of each atom as 1-based index vectors,
  from `mol$aoslice_by_atom()` (whose columns are half-open 0-based
  ranges).

- `shells_by_atom()` gives the shells of each atom in the same way.

Array *positions* need no conversion: a NumPy array arrives in R with
the same layout, and Python's `C[0, 0]` is R's `C[1, 1]`. Some PySCF
functions choose their convention through a `base` argument, with
different defaults: `ao_labels(base = 0)`, but
`mcscf_sort_mo(..., base = 1)`. Read the help page of the PySCF function
when in doubt.

## See also

[pyscf_conversion](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)
for the conversion of arguments and results, and
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).

## Examples

``` r
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "sto-3g", verbose = 0)
S <- mol$intor("int1e_ovlp")
mol$search_ao_label("O 2p")              # 0-based: 2 3 4
#> [1] 2 3 4
p <- idx1(mol$search_ao_label("O 2p"))   # 1-based: 3 4 5
S[p, p]
#>      [,1] [,2] [,3]
#> [1,]    1    0    0
#> [2,]    0    1    0
#> [3,]    0    0    1
ao <- ao_by_atom(mol)                    # list(O1 = 1:5, H2 = 6, H3 = 7)
S[ao$O1, ao$H2]
#> [1] 0.05388499 0.47433177 0.00000000 0.31072669 0.24094659
shells_by_atom(mol)
#> $O1
#> [1] 1 2 3
#> 
#> $H2
#> [1] 4
#> 
#> $H3
#> [1] 5
#> 
mf <- scf_RHF(mol)
mf$kernel()
#> [1] -74.96306
cc_CCSD(mf, frozen = idx0(1))$kernel()[[1]]   # freeze the O 1s orbital
#> [1] -0.04938919
```
