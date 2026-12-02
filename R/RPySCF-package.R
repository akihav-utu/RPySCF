#' RPySCF: R interface to PySCF
#'
#' Access to the PySCF quantum chemistry package from R.
#'
#' There are two ways to use it:
#'
#' 1. Generated wrapper functions named after the Python path, with `_` in
#'    place of `.`: [gto_M()], [scf_RHF()], [dft_RKS()], [cc_CCSD()],
#'    [mcscf_CASSCF()], ... for the top level of 29 PySCF modules. The full
#'    list is in [pyscf_wrapped_modules]. The wrappers have R help pages built
#'    from the PySCF docstrings, accept R numbers where PySCF wants an `int`,
#'    and send R matrices as C-contiguous NumPy arrays. Methods of the
#'    returned objects are called with `$` and convert their arguments too
#'    ([pyscf_conversion]).
#' 2. The PySCF modules themselves, with their original names
#'    ([pyscf_modules]): `gto$M(...)`, `scf$RHF(mol)$kernel()`. This covers the
#'    whole PySCF API, including the parts that have no wrapper; further
#'    submodules are loaded with [pyscf_import()].
#'
#' Documentation source: the help pages of the wrappers are based on the
#' PySCF docstrings (copyright the PySCF developers, Apache License 2.0),
#' with Python names and calls written in R. RPySCF added the notes on
#' calling from R and the texts marked
#' `[Reconstructed based on pyscf source code ...]` or
#' `[Taken from pyscf help prose]`; each page names its
#' source docstring. The original PySCF documentation is at
#' <https://pyscf.org>.
#'
#' Getting started: the vignette *First steps with RPySCF: Hartree-Fock and
#' DFT for small molecules* (`vignette("first-steps", package = "RPySCF")`)
#' builds a small molecule, runs Hartree-Fock and DFT calculations in ten
#' short steps and compares the results with reference values. The
#' vignette *Translating PySCF Python code into R*
#' (`vignette("translating-pyscf", package = "RPySCF")`) shows how PySCF's
#' Python examples translate into R.
#'
#' Index values (atoms, shells, AOs, orbitals) keep PySCF's 0-based
#' convention in both directions; [idx1()], [idx0()], [ao_by_atom()] and
#' [shells_by_atom()] convert them explicitly ([pyscf_indices]).
#'
#' Selecting Python: by default reticulate creates a managed environment
#' with `pyscf` 2.15.0 and `numpy`. PySCF is pinned to 2.15.0, the version
#' these help pages are generated from (PyPI has no Apple silicon wheel of
#' PySCF 2.15.1). To use an existing installation, for example a newer PySCF
#' from conda-forge, set `RETICULATE_PYTHON` (or call
#' [reticulate::use_python()]) before the first PySCF call.
#'
#' Scratch files: every PySCF SCF object creates a checkpoint file in PySCF's
#' scratch directory (`lib$param$TMPDIR`), and PySCF removes it only when
#' Python shuts down, which reticulate does not do when R exits. RPySCF
#' therefore sets the scratch directory to R's session [tempdir()] when PySCF
#' is first loaded, so that R deletes these files at exit. A directory set by
#' the user, through the `PYSCF_TMPDIR` environment variable or a PySCF
#' configuration file, is kept. `options(RPySCF.tmpdir = FALSE)` (before the
#' first PySCF call) keeps PySCF's default, and
#' `options(RPySCF.tmpdir = "<directory>")` selects another directory.
#' `lib$param$TMPDIR` can also be changed at any time; it applies to objects
#' created afterwards. Checkpoint files named by the user
#' (`mf$chkfile <- "water.chk"`) are not affected.
#'
#' Citing: RPySCF is an interface to PySCF, so publications using it should
#' cite PySCF (see `citation("RPySCF")` and <https://pyscf.org/about.html>).
#'
#' @references
#' Q. Sun, M. R. Hermes, X. Wu, H. Zhai, X. Zhang, A. M. Ahmed, J. J. Aucar,
#' O. J. Backhouse, et al., T. C. Berkelbach, L. Gagliardi, S. Sharma,
#' A. Yu. Sokolov, and G. K.-L. Chan, The Python simulations of chemistry
#' framework: 10 years of an open-source quantum chemistry project,
#' J. Chem. Phys. 165, 102502 (2026).
#' \href{https://doi.org/10.1063/5.0337441}{doi:10.1063/5.0337441}
#'
#' The full author list is in `citation("RPySCF")`.
#'
#' @seealso
#' [pyscf_wrapped_modules] (index of all wrapper functions, by PySCF
#' module), [gto] and [scf] (molecular structure and SCF methods),
#' [pyscf_modules], [pyscf_import()], [pyscf_conversion], [pyscf_indices].
#'
#' @author
#' **Maintainer and author**: Aki Havulinna \email{aki.havulinna@utu.fi}
#'
#' Use of AI: RPySCF was co-created with Claude Science, an AI research
#' assistant by Anthropic. The author set the goals, design rules and naming
#' conventions, reviewed the results and guided the debugging.
#'
#' @keywords internal
"_PACKAGE"
