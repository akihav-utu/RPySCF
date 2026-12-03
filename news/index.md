# Changelog

## RPySCF 0.1.0

![RPySCF 0.1.0: benzene electron density, HOMO and LUMO computed with
RPySCF
(RHF/6-31G)](https://raw.githubusercontent.com/akihav-utu/RPySCF/v0.1.0/man/figures/news-banner.png)

RPySCF 0.1.0: benzene electron density, HOMO and LUMO computed with
RPySCF (RHF/6-31G)

First public release.

### Motivation

R has a broad ecosystem for statistics, chemometrics and
cheminformatics, but neither CRAN nor Bioconductor has offered a package
for ab initio quantum chemical computation: building a molecule from
atoms and a basis set, solving the Hartree-Fock or Kohn-Sham equations,
and continuing to correlated methods such as MP2, coupled cluster or
CASSCF. Existing R packages read output files of external quantum
chemistry programs, but do not perform the calculations. RPySCF aims to
fill this gap. It makes ‘PySCF’ (Python-based Simulations of Chemistry
Framework; Sun et al. 2026, <doi:10.1063/5.0337441>) available from R,
so that electronic-structure calculations and their downstream analysis
can be done in the same R session.

### How RPySCF works

- ‘PySCF’ is imported through ‘reticulate’. The ‘PySCF’ modules keep
  their original names, so Python code such as `gto.M(atom = ...)` is
  written in R as `gto$M(atom = ...)`. The modules `pyscf`, `gto`, `scf`
  and `lib` are exported; other modules and submodules are loaded with
  [`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md)
  (for example `pyscf_import("dft")`, `pyscf_import("scf.hf")`).
- 432 R-style wrapper functions cover the top level of 29 ‘PySCF’
  modules: adc, agf2, ao2mo, cc, ci, df, dft, eph, fci, geomopt, grad,
  gto, gw, hessian, lo, mcpdft, mcscf, md, mp, mrpt, pbc, qmmm, scf,
  sgx, solvent, symm, tddft, tdscf and x2c. Wrapper names join the
  module and the ‘PySCF’ name with an underscore
  ([`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md),
  [`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md),
  [`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md),
  [`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)),
  and their arguments have the same names as in ‘PySCF’.
- The wrappers convert R numbers, vectors and matrices to the Python
  types that ‘PySCF’ expects (for example integer spin and charge, NumPy
  arrays). The same conversion applies to method calls and attribute
  assignments on ‘PySCF’ objects, such as
  `mf$mulliken_pop(verbose = 0)`.
- [`idx1()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md),
  [`idx0()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md),
  [`ao_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
  and
  [`shells_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
  convert between the 0-based indices of ‘PySCF’ and the 1-based indices
  of R.
- Molecules (`Mole`) and SCF objects have compact
  [`print()`](https://rdrr.io/r/base/print.html) methods.
- [`pyscf_M()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_M.md)
  wraps the top-level `pyscf.M()` dispatcher.
- `pyscf_wrapped_modules` documents the full list of wrapped objects,
  which is also installed as a table:
  `system.file("pyscf_wrappers.csv", package = "RPySCF")`.

### Documentation

- The help pages are based on the ‘PySCF’ documentation: their texts
  come from the ‘PySCF’ docstrings (copyright the ‘PySCF’ developers,
  Apache License 2.0), with Python names and calls written in R, and
  each page names its source docstring. Texts added by RPySCF are
  marked.
- Every wrapper is documented on an R help page built from the ‘PySCF’
  docstring: title, description, arguments with their default values,
  and a ‘Methods’ section that summarises the methods of the returned
  object. Where ‘PySCF’ has no docstring for a method, the summary was
  written from the ‘PySCF’ source code and checked with tests.
- Each module has an overview help page
  ([`?gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md),
  [`?scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md),
  [`?pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md),
  [`?pyscf.cc`](https://akihav-utu.github.io/RPySCF/reference/pyscf.cc.md),
  …);
  [`?RPySCF`](https://akihav-utu.github.io/RPySCF/reference/RPySCF-package.md)
  gives an entry point to all of them.
- The vignette “Translating PySCF Python code into R”
  ([`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md))
  shows how ‘PySCF’ examples are written in R: building molecules,
  integer arguments, results as arrays and indices, objects as
  references, log output, errors, other modules such as DFT and coupled
  cluster, and a complete restricted Hartree-Fock example whose R
  results are compared with the Python results.
- `citation("RPySCF")` gives the references for RPySCF and ‘PySCF’.

### Requirements

- Python with ‘PySCF’ and ‘NumPy’. When the package is loaded,
  ‘reticulate’ provides ‘PySCF’ 2.15.0 and ‘NumPy’ automatically if they
  are not already available.

### Development and use of AI

RPySCF was co-created with Claude Science, an AI research assistant by
Anthropic. The author set the goals, design rules and naming
conventions, reviewed the results and guided the debugging. Claude
Science wrote the wrapper generator, which reads the ‘PySCF’ API and
docstrings and writes the R wrapper functions and help pages, and it
wrote the type conversions, the vignette and the tests. It also wrote
the method summaries for ‘PySCF’ methods without docstrings from the
‘PySCF’ source, tested each against ‘PySCF’, and ran the package checks.

### Author

RPySCF is a hobby project of the author, Aki Havulinna. It is not
affiliated with or endorsed by the ‘PySCF’ developers.
