# Translating PySCF Python code into R

RPySCF gives R access to [PySCF](https://pyscf.org) through
[reticulate](https://rstudio.github.io/reticulate/). PySCF examples and
documentation are written in Python. This vignette shows how to
translate them into R line by line.

The Python chunks below are run by the same Python session as the R
chunks, so the two sides can be compared directly.

``` r

library(RPySCF)
```

## Two ways to call PySCF

Python’s `.` becomes R’s `$`. The exported objects `gto` and `scf` are
the PySCF modules themselves, so the whole API is available under its
original names:

``` python
from pyscf import gto, scf
mol = gto.M(atom='O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587',
            basis='cc-pvdz', verbose=0)
e_py = scf.RHF(mol).kernel()
```

``` r

mol <- gto$M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "cc-pvdz", verbose = 0L)
e_r <- scf$RHF(mol)$kernel()
e_r - reticulate::py$e_py
#> [1] -1.136868e-13
```

Each public function and class of `pyscf.gto`, `pyscf.scf` and the other
wrapped PySCF modules
([`?pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md))
also has a generated **wrapper**. Its name is the Python path with `.`
replaced by `_`: `gto.M` becomes
[`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md), and
`scf.RHF` becomes
[`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md).
The wrappers have R help pages and convert R values to the types PySCF
expects (see [Integers](#integers)).
[`?gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) and
[`?scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) list all
wrappers by topic.

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "cc-pvdz", verbose = 0)
mf <- scf_RHF(mol, conv_tol = 1e-10)   # attributes can be set in the call
mf$kernel()
#> [1] -76.02677
mf
#> <PySCF scf.hf.RHF>
#>   converged after 9 cycles, e_tot = -76.0267656731 Eh
```

Methods of PySCF objects are always called with `$`, as in `mf$kernel()`
or `mol$intor("int1e_ovlp")`. They are listed on the help pages of the
functions that create the objects, such as
[`?gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md) and
[`?scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md).
Their arguments are converted in the same way as those of the wrappers
([`?pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Quick reference

| Python | R |
|----|----|
| `from pyscf import gto, scf` | [`library(RPySCF)`](https://github.com/akihav-utu/RPySCF) |
| `from pyscf import dft` | `dft <- pyscf_import("dft")` |
| `gto.M(atom=..., basis=...)` | `gto$M(atom = ..., basis = ...)` or `gto_M(...)` |
| `mf = scf.RHF(mol)` | `mf <- scf$RHF(mol)` or `scf_RHF(mol)` |
| `mf.conv_tol = 1e-10` | `mf$conv_tol <- 1e-10` |
| `mf.kernel()` | `mf$kernel()` |
| `mf.kernel(dm0=dm)` | `mf$kernel(dm0 = dm)` |
| `scf.RHF(mol).density_fit().run()` | `scf$RHF(mol)$density_fit()$run()` |
| `mf.mo_energy[:5]` | `mf$mo_energy[1:5]` |
| `C[:, :nocc]` | `C[, 1:nocc]` |
| `C[:, mf.mo_occ > 0]` | `C[, mf$mo_occ > 0]` |
| `C.T @ S @ C` | `t(C) %*% S %*% C` (or `crossprod(C, S %*% C)`) |
| `mo_a = mf.mo_coeff[0]` (UHF) | `mo_a <- mf$mo_coeff[1, , ]` |
| `ss, mult = mf.spin_square()` | `res <- mf$spin_square(); res[[1]]; res[[2]]` |
| `idx = mol.search_ao_label('O 2p')` | `idx <- mol$search_ao_label("O 2p")` (values 0-based); `idx1(idx)` for R |
| `frozen=[0, 1]` | `frozen = idx0(c(1, 2))` or `frozen = list(0, 1)` |
| `p0, p1 = mol.aoslice_by_atom()[0, 2:]` ; `S[p0:p1, p0:p1]` | `ao <- ao_by_atom(mol); S[ao[[1]], ao[[1]]]` |
| `None`, `True`, `False` | `NULL`, `TRUE`, `FALSE` |
| `1` (an `int`) | `1L` in module functions; `1` in wrappers and methods (converted) |
| `[a, b]` | `list(a, b)` |
| `(a, b)` | `reticulate::tuple(a, b)` |
| `{'O': 'cc-pvdz', 'H': 'sto-3g'}` | `list(O = "cc-pvdz", H = "sto-3g")` |
| `mol2 = mol.copy()` | `mol2 <- mol$copy()` |
| `pyscf.__version__` | [`pyscf_version()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_available.md) |

## Building molecules

`atom` can be a string, as in Python, or a list of (symbol, coordinates)
pairs. A Python list of lists becomes an R list of lists, and the
coordinates can be a plain numeric vector:

``` python
mol = gto.M(atom=[['O', (0, 0, 0)], ['H', (0, 0.757, 0.587)],
                  ['H', (0, -0.757, 0.587)]],
            basis={'O': 'cc-pvdz', 'H': 'sto-3g'}, verbose=0)
```

``` r

mol <- gto_M(atom = list(list("O", c(0, 0, 0)),
                         list("H", c(0, 0.757, 0.587)),
                         list("H", c(0, -0.757, 0.587))),
             basis = list(O = "cc-pvdz", H = "sto-3g"), verbose = 0)
mol$nao == reticulate::py$mol$nao
#> [1] TRUE
```

A named R list becomes a Python `dict`. That is how per-element basis
sets, ECPs and `nucmod` are given.

## Integers

An R number such as `1` is a double, and reticulate sends it to Python
as a `float`. PySCF often needs an `int`, for example for `spin`,
`charge`, `verbose`, `max_cycle`, or angular momenta and atom indices. A
float there may fail much later, with an error that does not mention the
argument:

``` r

oh <- "O 0 0 0; H 0 0 0.97"
res <- tryCatch(scf$UHF(gto$M(atom = oh, spin = 1, verbose = 0L))$kernel(),
                error = function(e) conditionMessage(e))
substr(res, 1, 70)
#> [1] "TypeError: slice indices must be integers or None or have an __index__"
```

With the module functions (`gto$M`, `scf$UHF`, …), write integers with
an `L` suffix. The wrappers convert whole numbers for you wherever PySCF
expects an `int`:

``` r

e1 <- scf$UHF(gto$M(atom = oh, spin = 1L, verbose = 0L))$kernel()
e2 <- scf_UHF(gto_M(atom = oh, spin = 1, verbose = 0))$kernel()
e1 - e2
#> [1] -2.842171e-14
```

**Methods and attributes of PySCF objects are converted as well** (see
[`?pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).
That covers `Mole`, all SCF objects and most other PySCF solvers. A
method argument becomes an `int` when the method expects one, and an
assigned attribute becomes an `int` when it currently holds one:

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g", verbose = 0)
mol$atom_symbol(0)                    # Python: mol.atom_symbol(0)
#> [1] "O"
dim(mol$intor("int1e_r", comp = 3))
#> [1]  3 13 13
mf <- scf_RHF(mol)
mf$max_cycle <- 100                   # stored as Python int
mf$max_cycle
#> [1] 100
```

Printing a method without calling it shows its Python signature and the
arguments that are sent as `int`:

``` r

mol$intor
#> <PySCF method> MoleBase.intor(intor, comp=None, hermi=0, aosym='s1', out=None, shls_slice=None, grids=None)
#>   Integral generator. 
#>   Sent as Python int (whole numbers): comp, hermi
```

Without the conversion, `mol$atom_symbol(0)` fails in Python, because
`0` arrives as `0.0`. The conversion can be switched off with
`options(RPySCF.convert_methods = FALSE)`.

## Results: arrays, lists and indices

NumPy arrays come back as R matrices or arrays with the same shape and
element order. A 1-D array comes back as a 1-D R array, which carries a
`dim` attribute; use [`as.vector()`](https://rdrr.io/r/base/vector.html)
where a plain vector is needed. Python tuples and lists come back as R
lists.

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol)
mf$kernel()
#> [1] -75.98395
C <- mf$mo_coeff          # nao x nmo matrix
S <- mf$get_ovlp()
dim(C)
#> [1] 13 13
max(abs(t(C) %*% S %*% C - diag(ncol(C))))   # orthonormal MOs
#> [1] 4.975858e-15
```

The same check in Python, run on the same data:

``` python
import numpy
mf = scf.RHF(gto.M(atom='O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587',
                   basis='6-31g', verbose=0)).run()
C, S = mf.mo_coeff, mf.get_ovlp()
dev = abs(C.T @ S @ C - numpy.eye(C.shape[1])).max()
```

**Index values stay 0-based.** Array *positions* are handled by R itself
(Python’s `C[0, 0]` is R’s `C[1, 1]`), but numbers that *denote* an
atom, shell, AO or orbital are passed unchanged in both directions and
keep Python’s 0-based convention. RPySCF does not shift them
automatically, because a number cannot be identified as an index or a
count. Four helpers make the conversion explicit (see
[`?pyscf_indices`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)):

| Helper | Direction | Example |
|----|----|----|
| `idx1(x)` | PySCF index values → 1-based R indices | `idx1(mol$search_ao_label("O 2p"))` |
| `idx0(i)` | 1-based R indices → 0-based Python list | `cc_CCSD(mf, frozen = idx0(1))` |
| `ao_by_atom(mol)` | 1-based AO indices of each atom | `S[ao$O1, ao$O1]` |
| `shells_by_atom(mol)` | 1-based shell indices of each atom | `shells_by_atom(mol)$H2` |

``` r

idx <- mol$search_ao_label("O 2p")   # 0-based AO indices, as in Python
idx
#> [1] 3 4 5
mol$ao_labels()[idx1(idx)]           # same as idx + 1
#> [1] "0 O 2px   " "0 O 2py   " "0 O 2pz   "
ao <- ao_by_atom(mol)                # replaces aoslice_by_atom() arithmetic
ao
#> $O1
#> [1] 1 2 3 4 5 6 7 8 9
#> 
#> $H2
#> [1] 10 11
#> 
#> $H3
#> [1] 12 13
S_O <- S[ao$O1, ao$O1]               # Python: S[sl[0,2]:sl[0,3], sl[0,2]:sl[0,3]]
dim(S_O)
#> [1] 9 9
shells_by_atom(mol)
#> $O1
#> [1] 1 2 3 4 5
#> 
#> $H2
#> [1] 6 7
#> 
#> $H3
#> [1] 8 9
```

`frozen` is a typical index argument where the R-to-Python translation
needs care. PySCF reads an integer as a *count* and a list as orbital
*indices*. A length-one R vector becomes a Python scalar, so `c(0)` is
the count 0:

| R call | Python receives | Meaning |
|----|----|----|
| `frozen = 1` | `frozen=1` | freeze the lowest orbital (a count) |
| `frozen = idx0(1)` | `frozen=[0]` | freeze R orbital 1 = PySCF orbital 0 |
| `frozen = idx0(c(1, 2))` | `frozen=[0, 1]` | freeze R orbitals 1 and 2 |
| `frozen = list(0)` | `frozen=[0]` | 0-based list written directly |
| `frozen = c(0)` | `frozen=0` | freezes nothing (pitfall) |

``` r

mf_cc <- scf_RHF(mol)
mf_cc$kernel()
#> [1] -75.98395
e_count <- cc_CCSD(mf_cc, frozen = 1)$kernel()[[1]]
e_list  <- cc_CCSD(mf_cc, frozen = idx0(1))$kernel()[[1]]
all.equal(e_count, e_list)   # the same orbital (O 1s) frozen both ways
#> [1] TRUE
```

PySCF’s own conventions also vary: `mol$ao_labels()` counts atoms from 0
by default (`base = 0`), whereas `mcscf.sort_mo()` and
`mcscf.caslst_by_irrep()` expect 1-based orbital numbers (`base = 1`),
so for those, R-style 1-based numbers can be passed directly. Check the
`base` argument on the help page when an index is involved.

Unrestricted methods return alpha and beta quantities stacked along the
first dimension. Python’s `mo_coeff[0]` is R’s `mo_coeff[1, , ]`:

``` r

uhf <- scf_UHF(gto_M(atom = oh, basis = "6-31g", spin = 1, verbose = 0))
uhf$kernel()
#> [1] -75.36317
dim(uhf$mo_coeff)         # 2 x nao x nmo
#> [1]  2 11 11
rowSums(uhf$mo_occ)       # alpha and beta electrons
#> [1] 5 4
uhf$spin_square()[[1]]    # <S^2>
#> [1] 0.7537741
```

## Passing R data back to PySCF

R matrices can be passed to PySCF methods directly:

``` r

dm <- mf$make_rdm1()
dm_r <- 2 * C[, 1:5] %*% t(C[, 1:5])      # the same density, built in R
mf$energy_tot(dm = dm_r) - mf$e_tot
#> [1] 0
```

R matrices are stored column by column, and some low-level PySCF
routines assume row-major (C-contiguous) arrays. The wrappers convert
matrix arguments, including matrices inside lists. When calling module
functions directly, convert explicitly if a routine complains:

``` r

dm_c <- reticulate::np_array(dm_r, order = "C")
mf$energy_tot(dm = dm_c) - mf$e_tot
#> [1] 0
```

## Objects are references

PySCF objects are mutable Python objects. Assigning one in R does not
copy it, and changing an attribute changes the object everywhere it is
used. After changing a `Mole`, call `$build()`, exactly as in Python.
Use `$copy()` when you need an independent object:

``` r

mol_a <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol_b <- mol_a            # same Python object
mol_c <- mol_a$copy()     # independent copy
mol_b$basis <- "cc-pvdz"
invisible(mol_b$build())
c(a = mol_a$nao, b = mol_b$nao, c = mol_c$nao)
#>  a  b  c 
#> 10 10  2
```

## Printing and log output

PySCF writes its log to standard output, with the amount controlled by
`verbose`: 0 is silent, the default 3 prints a short summary, and 4 or
more gives detail. PySCF binds its output stream when it is loaded, so
[`reticulate::py_capture_output()`](https://rstudio.github.io/reticulate/reference/py_capture_output.html)
does not catch the log. Use `verbose = 0`, or send the log to a file
with `output`:

``` r

log <- tempfile(fileext = ".log")
mf_log <- scf_RHF(gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 4,
                        output = log))
mf_log$kernel()
```

PySCF reports the name of the log file when it opens it. The log itself
ends with the converged energy:

``` r

tail(readLines(log), 2)
#> [1] "Extra cycle  E= -1.11675930739643  delta_E=    0  |g|= 4.41e-16  |ddm|=    0"
#> [2] "converged SCF energy = -1.11675930739643"
```

**Scratch and checkpoint files.** Each SCF object writes a checkpoint
file to PySCF’s scratch directory, `lib.param.TMPDIR`. In Python the
file is deleted when the interpreter exits; reticulate keeps Python
running until R ends and does not shut it down. RPySCF therefore sets
the scratch directory to R’s session
[`tempdir()`](https://rdrr.io/r/base/tempfile.html), which R removes at
exit, unless the directory was chosen with `PYSCF_TMPDIR` or a PySCF
configuration file:

``` r

mf <- scf_RHF(mol)
normalizePath(lib$param$TMPDIR) == normalizePath(tempdir())
#> [1] TRUE
dirname(mf$chkfile) == lib$param$TMPDIR
#> [1] TRUE
```

A checkpoint file that should be kept is named explicitly, as in Python
(`mf$chkfile <- "water.chk"`). `options(RPySCF.tmpdir = FALSE)`, set
before the first PySCF call, keeps PySCF’s default directory.

## Errors

Python exceptions become R errors. Their class vector contains the
Python exception classes, so they can be caught selectively:

``` r

res <- tryCatch(
  gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "no-such-basis", verbose = 0),
  pyscf.lib.exceptions.BasisNotFoundError = function(e) "basis not found")
res
#> [1] "basis not found"
```

[`reticulate::py_last_error()`](https://rstudio.github.io/reticulate/reference/py_last_error.html)
shows the full Python traceback of the most recent error.

## Other PySCF modules

The same naming rule applies to every wrapped module. Each public
function and class at the top level of a module has a wrapper called
`<module>_<Python name>`: `dft.RKS` becomes
[`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md),
`cc.CCSD` becomes
[`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
and `mcscf.CASSCF` becomes
[`mcscf_CASSCF()`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md).
Each module has an overview page,
e.g. [`?pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
or
[`?pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md),
and
[`?pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
lists all wrapped modules.

``` python
from pyscf import dft, cc
mol = gto.M(atom='O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587',
            basis='6-31g', verbose=0)
e_ks_py = dft.RKS(mol, xc='b3lyp').kernel()
mf = scf.RHF(mol).run()
e_cc_py = cc.CCSD(mf).kernel()[0]
```

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g", verbose = 0)
e_ks <- dft_RKS(mol, xc = "b3lyp")$kernel()
mf <- scf_RHF(mol)$run()
e_cc <- cc_CCSD(mf)$kernel()[[1]]
c(e_ks - reticulate::py$e_ks_py, e_cc - reticulate::py$e_cc_py)
#> [1]  4.263256e-14 -5.551115e-17
```

Anything not wrapped is loaded with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md).
That covers submodules such as `pyscf.scf.hf` and modules such as
`pyscf.lib` that are not wrapped.
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md)
accepts names with or without the `pyscf.` prefix, and methods of the
objects it returns are converted as usual:

``` r

hf <- pyscf_import("scf.hf")
dm <- hf$init_guess_by_minao(mol)
dim(dm)
#> [1] 13 13
```

`pyscf.df` should not be assigned to `df` in R, because that name masks
[`stats::df()`](https://rdrr.io/r/stats/Fdist.html). The wrappers are
called `df_<name>`, so there is no clash. For the module object use
another name, e.g. `pyscf_df <- pyscf_import("df")`.

## A complete example

A short Python script, computing RHF orbitals, Mulliken charges and the
dipole moment:

``` python
from pyscf import gto, scf
mol = gto.M(atom='O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587',
            basis='cc-pvdz', verbose=0)
mf = scf.RHF(mol)
mf.conv_tol = 1e-10
mf.kernel()
#> np.float64(-76.02676567311994)
homo = mf.mo_energy[mf.mo_occ > 0][-1]
pop, charges = mf.mulliken_pop(verbose=0)
dip = mf.dip_moment(verbose=0)
```

The same in R, line for line:

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "cc-pvdz", verbose = 0)
mf <- scf_RHF(mol)
mf$conv_tol <- 1e-10
mf$kernel()
#> [1] -76.02677
homo <- tail(mf$mo_energy[mf$mo_occ > 0], 1)
charges <- mf$mulliken_pop(verbose = 0)[[2]]
dip <- mf$dip_moment(verbose = 0)
```

Only two lines differ from Python, and only in syntax:

- Python’s `x[-1]` (last element) becomes `tail(x, 1)`.
- Tuple unpacking `pop, charges = ...` becomes `[[2]]`.

The attribute line can also go into the constructor call:
`mf <- scf_RHF(mol, conv_tol = 1e-10)`.

Both sides give the same numbers:

``` r

py <- reticulate::py
c(homo = homo - py$homo,
  charges = max(abs(charges - py$charges)),
  dipole = max(abs(dip - py$dip)))
#>         homo      charges       dipole 
#> 1.154632e-14 1.065814e-14 9.903189e-14
```

The results are ordinary R values. For example, the charges can be
labelled with the atom symbols in one line, because `mol$atom_symbol` is
an R function that converts its argument to an `int`:

``` r

names(charges) <- sapply(seq_len(mol$natm) - 1, mol$atom_symbol)  # 0-based ids
charges
#>          O          H          H 
#> -0.3060890  0.1530445  0.1530445
homo
#> [1] -0.4931326
dip       # Debye
#> [1] -7.242526e-16 -9.030097e-15  2.058445e+00
```

## Citing

RPySCF is an interface to PySCF, so publications that use it should cite
PySCF (<https://pyscf.org/about.html>). `citation("RPySCF")` lists the
references with full author lists and BibTeX entries:

``` r

print(citation("RPySCF"), style = "text")
#> Havulinna A (2026). _RPySCF: R Interface to the PySCF Quantum Chemistry
#> Package_. R package version 0.1.0,
#> <https://github.com/akihav-utu/RPySCF>.
#> 
#> Sun Q, Hermes M, Wu X, Zhai H, Zhang X, Ahmed A, Aucar J, Backhouse O,
#> Banerjee S, Bao P, Bogdanov N, Bystrom K, Chapoton F, Chen N,
#> Chernyshov I, Clifford H, Cohen-Janes S, Cui Z, Damour Y, Dattani N,
#> Dittmer L, Ehlert S, Eriksen J, Evangelista F, Ewing S, Farahvash A,
#> Focke K, Gao Y, Gasperich K, Gillispie N, Greiner J, Hennefarth M,
#> Hermann J, Hillenbrand C, Huhtasalo J, Ibrahim B, Jangid B, Javaremi A,
#> Jenkins A, Jin Y, King D, Kooi D, Kurian J, Larsson H, Lau B, Lee S,
#> Lehtola S, Li C, Li H, Li J, Li R, Li S, Lykhin A, Mahajan A, Mauger N,
#> del Mazo-Sevillano P, Moussa J, Nakano K, Neufeld V, Peng L, Pham H,
#> Pinski P, Pokhilko P, Pu Z, Qian Y, Quiton S, Schulze W, Scott T, Seal
#> A, Serna J, Smith J, Smyser K, Stahl T, Sun C, Sung K, Trushin E,
#> Upadhyay S, Vo E, Vogels T, Wang S, Wang T, Wang X, Wang X, Wang Y,
#> Williamson M, Yang J, Ye H, Yeh C, Yu H, Yu J, Yu V, Zhang C, Zhang D,
#> Zhang Y, Zhao Z, Zhou Z, Zhu A, Zhu T, Berkelbach T, Gagliardi L,
#> Sharma S, Sokolov A, Chan G (2026). "The Python simulations of
#> chemistry framework: 10 years of an open-source quantum chemistry
#> project." _The Journal of Chemical Physics_, *165*(10), 102502.
#> doi:10.1063/5.0337441 <https://doi.org/10.1063/5.0337441>.
```
