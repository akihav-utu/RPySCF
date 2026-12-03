# Argument conversion for methods and attributes of PySCF objects

Methods of PySCF objects are called with `$` and their Python names, as
in Python: `mol$intor("int1e_ovlp")`, `mf$kernel()`. RPySCF converts the
arguments of these calls in the same way as the generated wrappers:

## Usage

``` r
# S3 method for class 'pyscf.lib.misc.StreamObject'
x$name

# S3 method for class 'pyscf.lib.misc.StreamObject'
x$name <- value

# S3 method for class 'pyscf_method'
print(x, ...)
```

## Arguments

- x:

  A PySCF object.

- name:

  Attribute or method name.

- value:

  Value to assign.

- ...:

  Ignored.

## Value

`$` returns the attribute value; for a method, an R function of class
`pyscf_method` that converts its arguments and calls the Python method.
`$<-` returns `x` (the Python object is modified in place).

## Details

- A whole number is sent as a Python `int` when the method expects one.
  That is the case when the parameter has an `int` default, its
  docstring declares the type `int`, or the parameter has no default (or
  the default `None`) and its name is a known integer argument (`l`,
  `atm_id`, `ncas`, `frozen`, ...). Without this, `mol$atom_symbol(0)`
  fails in Python with "list indices must be integers", because the R
  number `0` is a double.

- R matrices and arrays, also inside plain lists, are sent as
  C-contiguous NumPy arrays.

Attribute assignment converts too: `mf$max_cycle <- 100` stores the
Python `int` 100 when the attribute currently holds an `int`. Assigning
to a name that is not an attribute of the object gives a warning, which
catches typing errors such as `mf$conv_tl <- 1e-10`; the attribute is
still set, as in Python.

This applies to every object derived from the PySCF base class
`pyscf.lib.misc.StreamObject`, which includes `Mole`, all SCF and
Kohn-Sham objects and most PySCF solvers. Results are returned as
reticulate converts them; nothing changes in the Python objects
themselves.

Printing a method without calling it (`mol$intor`) shows its Python
signature, the first line of its docstring and the arguments that are
sent as `int`. The unconverted Python method is available with
`reticulate::py_get_attr(mol, "intor")`, for example for
[`reticulate::py_help()`](https://rstudio.github.io/reticulate/reference/py_help.html).

Set `options(RPySCF.convert_methods = FALSE)` to switch the conversion
off; `$` and `$<-` then behave exactly as plain reticulate.

## Indices

Array *positions* need no conversion: NumPy arrays arrive as R arrays
with the same layout, so Python's `C[0, 0]` is R's `C[1, 1]` and
`C[:, :5]` is `C[, 1:5]`. Index *values*, i.e. numbers that denote an
atom, shell, AO or orbital, are passed unchanged in both directions and
stay 0-based, as in PySCF: `mol$search_ao_label("O 2p")` returns
`2 3 4`, and `mol$atom_symbol(0)` is the first atom. They are not
shifted automatically, because a number cannot be identified as an index
or a count. For example, PySCF's `frozen = 1` freezes one orbital (a
count), while `frozen = [1]` freezes orbital number 1 (an index). PySCF
itself is not uniform either: `ao_labels()` uses `base = 0`, but
[`mcscf_sort_mo()`](https://akihav-utu.github.io/RPySCF/reference/mcscf_sort_mo.md)
uses `base = 1`.

The helpers in
[pyscf_indices](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
make the conversion explicit:
[`idx1()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
(PySCF index values to 1-based R indices),
[`idx0()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
(1-based R indices to a 0-based Python list),
[`ao_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
and
[`shells_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
(1-based AO and shell indices of each atom).

Two R-specific points for index lists such as `frozen`:

- A length-one R vector is a scalar in Python, so `frozen = c(0)` means
  "freeze 0 orbitals", not "freeze orbital 0". Use `frozen = idx0(1)`
  (the R orbital 1) or `frozen = list(0)`.

- Whole numbers inside plain R lists are sent as `int`, so `list(0)` and
  `list(0L)` both arrive as the Python list `[0]`.

A plain R vector of length \> 1 normally arrives in Python as a list.
For arguments and attributes that PySCF uses as 1-d NumPy arrays
(`mo_occ`, `mo_energy`, `ao_loc`, `orbsym`, `radii`, `atomic_radii`,
`rads`, `charges`, `energy`, `zeta`, `mass_table`, `hdiag`, `env`,
`env1`, `env2`, `pre_env`), RPySCF sends a numeric vector as a 1-d array
instead (`ao_loc` and `orbsym` as integer arrays), also the vectors in a
list such as `mo_occ = list(occ_alpha, occ_beta)`. So
`mo_occ = c(2, 2, 0)` works in wrapper calls, method calls and
`mf$mo_occ <- c(2, 2, 0)`.

## See also

[pyscf_modules](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md),
[`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)

## Examples

``` r
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g", verbose = 0)
mol$atom_symbol(0)                     # 0 is sent as int
#> [1] "O"
dim(mol$intor("int1e_r", comp = 3))    # comp = 3 is sent as int
#> [1]  3 13 13
mol$intor                              # signature and int arguments
#> <PySCF method> MoleBase.intor(intor, comp=None, hermi=0, aosym='s1', out=None, shls_slice=None, grids=None)
#>   Integral generator. 
#>   Sent as Python int (whole numbers): comp, hermi 
mf <- scf_RHF(mol)
mf$max_cycle <- 100                    # stored as Python int
mf$kernel()
#> [1] -75.98395
```
