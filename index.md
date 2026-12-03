# RPySCF

R interface to [PySCF](https://pyscf.org) through
[reticulate](https://rstudio.github.io/reticulate/).

## Installation

RPySCF needs R (\>= 4.1) and an internet connection the first time it is
loaded. It is checked on macOS, Linux and Windows.

``` r

# 1. From GitHub, with remotes
install.packages("remotes")
remotes::install_github("akihav-utu/RPySCF")

# 2. From GitHub, with pak
install.packages("pak")
pak::pak("akihav-utu/RPySCF")

# 3. From a source tarball (e.g. RPySCF_0.1.0.tar.gz from a release)
install.packages("RPySCF_0.1.0.tar.gz", repos = NULL, type = "source")
```

Python is set up automatically: when the package is loaded, reticulate
provides a Python environment with PySCF 2.15.0 and NumPy (see
[Python](#python) below). To check:

``` r

library(RPySCF)
pyscf_available()        # TRUE once PySCF can be imported
```

These installs do not build the vignettes. The first-steps vignette is
on the [package
website](https://akihav-utu.github.io/RPySCF/articles/first-steps.html);
to install the vignettes locally, install the Quarto command-line tools
and use
`remotes::install_github("akihav-utu/RPySCF", build_vignettes = TRUE)`.

## Two ways to call PySCF

**1. The PySCF modules, with their original names.** The whole API is
available; Python’s `.` becomes R’s `$`.

``` r

library(RPySCF)
mol <- gto$M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g*", verbose = 0L)
mf <- scf$RHF(mol)
mf$kernel()
mf$mo_energy
dft <- pyscf_import("dft")          # any other submodule
```

With direct module-function calls (`gto$M`, `scf$RHF`, …), give integers
as `0L`, `1L`, … where PySCF expects an `int`. Methods and attributes of
the returned PySCF objects convert automatically: `mol$atom_symbol(0)`,
`mol$intor("int1e_r", comp = 3)` and `mf$max_cycle <- 100` all send
Python `int`s
([`?pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).
Switch this off with `options(RPySCF.convert_methods = FALSE)`.

**2. Generated wrappers with R help pages.** Every public function and
class at the top level of 29 PySCF modules has a wrapper (431 in total
for PySCF 2.15.0;
[`?pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
lists the modules). The R name is the Python path with `.` replaced by
`_`:

| R | Python |
|----|----|
| [`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md), [`gto_Mole()`](https://akihav-utu.github.io/RPySCF/reference/gto_Mole.md), [`gto_ao_labels()`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_labels.md), [`gto_intor_cross()`](https://akihav-utu.github.io/RPySCF/reference/gto_intor_cross.md), … | `pyscf.gto.M`, `.Mole`, `.ao_labels`, `.intor_cross`, … |
| [`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md), [`scf_UHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md), [`scf_density_fit()`](https://akihav-utu.github.io/RPySCF/reference/scf_density_fit.md), [`scf_newton()`](https://akihav-utu.github.io/RPySCF/reference/scf_newton.md), … | `pyscf.scf.RHF`, `.UHF`, `.density_fit`, `.newton`, … |
| [`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md), [`mp_MP2()`](https://akihav-utu.github.io/RPySCF/reference/mp_MP2.md), [`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md), [`ci_CISD()`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md), [`fci_FCI()`](https://akihav-utu.github.io/RPySCF/reference/fci_FCI.md) | `pyscf.dft.RKS`, `pyscf.mp.MP2`, `pyscf.cc.CCSD`, … |
| [`mcscf_CASSCF()`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md), [`tddft_TDA()`](https://akihav-utu.github.io/RPySCF/reference/tddft_TDA.md), [`grad_RHF()`](https://akihav-utu.github.io/RPySCF/reference/grad_RHF.md), [`lo_Boys()`](https://akihav-utu.github.io/RPySCF/reference/lo_Boys.md), [`solvent_ddCOSMO()`](https://akihav-utu.github.io/RPySCF/reference/solvent_ddCOSMO.md), … | `pyscf.mcscf.CASSCF`, `pyscf.tddft.TDA`, … |

Wrapped modules: gto, scf, adc, agf2, ao2mo, cc, ci, df, dft, eph, fci,
geomopt, grad, gw, hessian, lo, mcpdft, mcscf, md, mp, mrpt, pbc (top
level only), qmmm, sgx, solvent, symm, tddft, tdscf, x2c. Anything else,
such as submodules (`pyscf.scf.hf`) or `pyscf.lib`, is reached with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md).

Python aliases of the same object (e.g. `sph_labels`, `spheric_labels`,
`spherical_labels`) each get an R function and share one help page.
Methods of the returned objects are called with `$` (`mol$intor(...)`,
`mf$kernel()`) and are listed on the help page of the function that
creates the object. The full list of wrappers is in
`inst/pyscf_wrappers.csv`.

``` r

mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
mf  <- scf_UHF(mol, conv_tol = 1e-10, max_cycle = 100)   # attributes via ...
mf$kernel()
mf$spin_square()
?scf_UHF
```

The wrappers: \* pass only the arguments you supply, so PySCF’s own
defaults apply; \* send whole numbers as Python `int` where PySCF has an
`int` (from the Python default, the docstring type, or a list of known
integer arguments); \* send R matrices (also inside lists) as
C-contiguous NumPy arrays; \* set constructor attributes (`conv_tol`,
`max_cycle`, `init_guess`, …) from `...` and warn about misspelled ones.

Things that stay as in Python: index values are 0-based
(`search_ao_label`, `aoslice_by_atom`, `frozen = list(0)`, …); objects
are references (`mol$basis <- "cc-pvdz"` followed by `mol$build()`).
Four helpers convert indices explicitly
([`?pyscf_indices`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)):

``` r

idx1(mol$search_ao_label("O 2p"))   # 0-based PySCF values -> 1-based R indices
cc_CCSD(mf, frozen = idx0(1))       # 1-based R orbital 1 -> Python list [0]
ao <- ao_by_atom(mol)               # 1-based AO indices per atom: S[ao$O1, ao$O1]
shells_by_atom(mol)                 # 1-based shell indices per atom
```

Note that `frozen = 1` is a count in PySCF, and that `frozen = c(0)`
arrives as the scalar `0` (nothing frozen); write `idx0(1)` or `list(0)`
instead.

## Documentation

The help pages are based on the PySCF documentation: the title,
description, argument, method and attribute texts come from the PySCF
docstrings (copyright the PySCF developers, Apache License 2.0), with
Python names and calls written in R, and each page names its source
docstring and the PySCF version. RPySCF added the notes on calling PySCF
from R and, where PySCF has no docstring, texts written from the PySCF
source code; these are marked “\[Reconstructed based on pyscf source
code …\]” or “\[Taken from pyscf help prose\]”, and the reconstructed
method summaries are named above each Methods list. The original
documentation is at <https://pyscf.org>.

After installing a new version of RPySCF, restart R (RStudio: Session →
Restart R) before opening its help pages. A running session keeps the
help index of the previously installed version, and the help then fails
(“lazy-load database … is corrupt”; RStudio shows “Internal Server
Error”).

- [`?pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md):
  index of all wrapped modules, with links to their overview pages.
- [`?gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md),
  [`?scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md),
  [`?pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md),
  [`?pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md),
  …: one overview page per module, listing every wrapper with links,
  plus the module’s submodules and constants. `gto` and `scf` are
  grouped by topic (e.g. “Atomic orbitals: labels, counts and offsets”);
  the others list solver objects first and functions second.
- [`?gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md),
  [`?scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md),
  …: one page per wrapper. Each page has the arguments with their PySCF
  defaults, the methods and attributes of the returned object, and the
  original Python docstring.
- [`vignette("first-steps", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/first-steps.md),
  *First steps with RPySCF: Hartree-Fock and DFT for small molecules*: a
  short start in ten steps: build a molecule, run Hartree-Fock and DFT,
  read orbital energies, charges, the dipole moment and an energy curve
  into R, and compare them with reference values (about 10 s to run).
  This vignette is a Quarto document; building it needs the Quarto
  command-line tools.
- [`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md):
  how to translate PySCF Python code into R. It covers types, integers,
  0-based indices and the index helpers, arrays, references, log output,
  errors and other submodules, with Python and R chunks run side by
  side.

## Python

By default, reticulate provides a managed environment with `pyscf`
2.15.0 and `numpy` (they are declared with
[`reticulate::py_require()`](https://rstudio.github.io/reticulate/reference/py_require.html)).
PySCF is pinned to 2.15.0, the version the help pages are generated
from: PyPI has no macOS arm64 (Apple silicon) wheel of PySCF 2.15.1, so
an unpinned request tries to compile 2.15.1 from source and fails. To
use an existing installation (for example a newer PySCF from
conda-forge), set it before the first PySCF call:

``` r

Sys.setenv(RETICULATE_PYTHON = "/path/to/env/bin/python")
```

Scratch files: every SCF object writes a checkpoint file to PySCF’s
scratch directory, and PySCF deletes it only when Python shuts down,
which reticulate does not do. RPySCF therefore points the scratch
directory (`lib$param$TMPDIR`) to R’s session
[`tempdir()`](https://rdrr.io/r/base/tempfile.html), which R deletes at
exit. A directory set with the `PYSCF_TMPDIR` environment variable or a
PySCF configuration file is kept. `options(RPySCF.tmpdir = FALSE)`
(before the first PySCF call) keeps PySCF’s default, and
`options(RPySCF.tmpdir = "<dir>")` chooses another directory. Large
scratch files (e.g. for CCSD or CASSCF on big systems) therefore go to
the file system that holds R’s
[`tempdir()`](https://rdrr.io/r/base/tempfile.html).

## Development

Wrappers and their help pages are generated from the installed PySCF:

``` sh
python tools/generate_wrappers.py      # discovers the API, writes R/gto.R, R/scf.R, inst/pyscf_wrappers.csv
Rscript -e 'roxygen2::roxygenise()'    # man/*.Rd and NAMESPACE
R CMD build --user="Aki Havulinna" . && R CMD check --no-manual RPySCF_*.tar.gz
```

`--user` sets the name in the tarball’s `Packaged:` field; without it, R
records the local login name. A test in `tests/testthat/test-api.R`
checks that the installed help pages and vignette contain no absolute
local paths.

To wrap another module, add a file entry with
`"auto": {"module": "pyscf.<name>"}` to `tools/wrapper_spec.json`;
curated entries in `"wrappers"` override discovered ones.

## Citing

RPySCF is an interface to PySCF. Publications that use it should cite
PySCF, following <https://pyscf.org/about.html>. In R,
`citation("RPySCF")` prints the entries with full author lists and
BibTeX.

- Q. Sun, M. R. Hermes, X. Wu, H. Zhai, X. Zhang, A. M. Ahmed, J. J.
  Aucar, O. J. Backhouse, et al., T. C. Berkelbach, L. Gagliardi, S.
  Sharma, A. Yu. Sokolov, and G. K.-L. Chan, *The Python simulations of
  chemistry framework: 10 years of an open-source quantum chemistry
  project*, J. Chem. Phys. **165**, 102502 (2026).
  [doi:10.1063/5.0337441](https://doi.org/10.1063/5.0337441)

## Authors

Aki Havulinna <aki.havulinna@utu.fi> (maintainer, author).

Use of AI: RPySCF was co-created with Claude Science, an AI research
assistant by Anthropic. The author set the goals, design rules and
naming conventions, reviewed the results and guided the debugging.
