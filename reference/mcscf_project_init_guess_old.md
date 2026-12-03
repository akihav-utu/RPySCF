# Project the given initial guess to the current CASSCF problem (`pyscf.mcscf.project_init_guess_old`)

Project the given initial guess to the current CASSCF problem. The
projected initial guess has two parts. The core orbitals are directly
taken from the Hartree-Fock orbitals, and the active orbitals are
projected from the given initial guess. R interface to the Python object
`pyscf.mcscf.project_init_guess_old`.

## Usage

``` r
mcscf_project_init_guess_old(casscf, init_mo, prev_mol = NULL)
```

## Arguments

- casscf:

  an `CASSCF` or `CASCI` object

- init_mo:

  ndarray or list of ndarray. Initial guess orbitals which are not
  orth-normal for the current molecule. When the casscf is UHF-CASSCF,
  the init_mo needs to be a list of two ndarrays, for alpha and beta
  orbitals

- prev_mol:

  an instance of `Mole`. If given, the initial guess orbitals are
  associated to the geometry and basis of prev_mol. Otherwise, the
  orbitals are based of the geometry and basis of casscf\$mol. PySCF
  default: `NULL`.

## Value

New orthogonal initial guess orbitals with the core taken from
Hartree-Fock orbitals and projected active space from original initial
guess orbitals

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.project_init_guess_old`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.project_init_guess_old` (PySCF 2.15.0), with
the Python names and calls in it written in R. The examples are R code
using the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines
after them are the output printed by PySCF.


    Project the given initial guess to the current CASSCF problem.  The
    projected initial guess has two parts.  The core orbitals are directly
    taken from the Hartree-Fock orbitals, and the active orbitals are
    projected from the given initial guess.

    Args:
        casscf : an CASSCF or CASCI object

        init_mo : ndarray or list of ndarray
            Initial guess orbitals which are not orth-normal for the current
            molecule.  When the casscf is UHF-CASSCF, the init_mo needs to be
            a list of two ndarrays, for alpha and beta orbitals

    Kwargs:
        prev_mol : an instance of Mole
            If given, the initial guess orbitals are associated to the geometry
            and basis of prev_mol.  Otherwise, the orbitals are based of
            the geometry and basis of casscf$mol

    Returns:
        New orthogonal initial guess orbitals with the core taken from
        Hartree-Fock orbitals and projected active space from original initial
        guess orbitals

    Examples:

        > numpy <- reticulate::import("numpy")
        > library(RPySCF)
        > mol <- gto_Mole()
        > mol$build(atom = "H 0 0 0; F 0 0 0.8", basis = "ccpvdz", verbose = 0L)
        > mf <- scf_RHF(mol)
        > mf$scf()
        > mc <- mcscf_CASSCF(mf, 6L, 6L)
        > mo <- mcscf_sort_mo(mc, mf$mo_coeff, c(3L, 4L, 5L, 6L, 8L, 9L))
        > cat(sprintf("E(0.8) = %.12f", mc$kernel(mo)[[1]]), "\n", sep = "")
        > init_mo <- mc$mo_coeff
        > for (b in numpy$arange(1.0, 3.0, 0.2)) {
        +   mol$atom <- list(list("H", c(0L, 0L, 0L)), list("F", list(0L, 0L, b)))
        +   mol$build(0L, 0L)
        +   mf <- scf_RHF(mol)
        +   mf$scf()
        +   mc <- mcscf_CASSCF(mf, 6L, 6L)
        +   mo <- mcscf_project_init_guess(mc, init_mo)
        +   cat(sprintf("E(%2.1f) = %.12f", b, mc$kernel(mo)[[1]]), "\n", sep = "")
        +   init_mo <- mc$mo_coeff
        + }

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$project_init_guess_old` for direct access to the
Python object.
