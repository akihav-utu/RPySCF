# PySCF Python modules

These objects are the PySCF Python modules themselves, imported with
reticulate. Every attribute of the Python module is available with its
original name through `$`, so Python code translates line by line:

## Usage

``` r
pyscf

lib
```

## Format

Python module objects (class `python.builtin.module`).

## Details

|  |  |
|----|----|
| Python | R |
| `from pyscf import gto, scf` | [`library(RPySCF)`](https://github.com/akihav-utu/RPySCF) |
| `mol = gto.M(atom='H 0 0 0; H 0 0 0.74')` | `mol <- gto$M(atom = "H 0 0 0; H 0 0 0.74")` |
| `mf = scf.RHF(mol)` | `mf <- scf$RHF(mol)` |
| `e = mf.kernel()` | `e <- mf$kernel()` |
| `mf.mo_energy` | `mf$mo_energy` |

The modules are loaded lazily: Python starts only when a module is first
used. Results are converted to R automatically (NumPy arrays become R
matrices or arrays, tuples and lists become R lists).

Methods and attributes of the returned PySCF objects (`mol$intor(...)`,
`mf$max_cycle <- 100`) convert R numbers and matrices automatically; see
[pyscf_conversion](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md).
Module-level functions such as `gto$M` do not.

Calling the module functions directly passes R values to Python
unchanged. Note that an R number such as `1` is a double and becomes a
Python `float`; write `1L` where PySCF expects an `int` (`charge`,
`spin`, `verbose`, `max_cycle`, ...). The generated wrappers such as
[`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md) and
[`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
do this conversion for you.

PySCF uses 0-based indices (atoms, shells, orbitals); they are not
shifted when crossing into R (see
[pyscf_indices](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
for conversion helpers). PySCF objects are references: modifying
`mol$basis` changes the Python object in place, and `mol$build()` must
be called afterwards, exactly as in Python.

The modules [gto](https://akihav-utu.github.io/RPySCF/reference/gto.md)
and [scf](https://akihav-utu.github.io/RPySCF/reference/scf.md) have
their own overview pages
([`?gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md),
[`?scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md)) listing
all their wrapper functions by topic. Wrappers for 27 further PySCF
modules
([`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md),
[`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md),
...) are listed in
[pyscf_wrapped_modules](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md).
Submodules (for example `scf.hf`, `gto.basis`) and unwrapped modules
(for example `lib`) are loaded with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md).
`pyscf.df` is deliberately not exported as `df`, because that would mask
[`stats::df()`](https://rdrr.io/r/stats/Fdist.html). See
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md)
for a guide to translating PySCF Python code into R.

## See also

[gto](https://akihav-utu.github.io/RPySCF/reference/gto.md),
[scf](https://akihav-utu.github.io/RPySCF/reference/scf.md),
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md)

## Examples

``` r
mol <- gto$M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0L)
mf <- scf$RHF(mol)
mf$kernel()
#> [1] -1.116759
pyscf$`__version__`
#> [1] "2.15.0"
```
