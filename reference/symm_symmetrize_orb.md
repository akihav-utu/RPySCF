# Symmetrize the given orbitals (`pyscf.symm.symmetrize_orb`)

Symmetrize the given orbitals. R interface to the Python object
`pyscf.symm.symmetrize_orb`.

## Usage

``` r
symm_symmetrize_orb(mol, mo, orbsym = NULL, s = NULL, check = FALSE)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mo:

  2D float array. The orbital space to symmetrize

- orbsym:

  integer list. Irrep id for each orbital. If not given, the irreps are
  guessed by calling `label_orb_symm`. PySCF default: `NULL`.

- s:

  2D float array. Overlap matrix. If given, use this overlap than the
  the overlap of the input mol. PySCF default: `NULL`.

- check:

  Logical, used only when `orbsym` is `NULL` (the irreps are then found
  with
  [`symm_label_orb_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_label_orb_symm.md)):
  `TRUE` gives an error if an orbital is far from symmetry-pure; `FALSE`
  assigns each orbital to its dominant irrep without checking.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `FALSE`.

## Value

2D orbital coefficients

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.symmetrize_orb` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.symm.symmetrize_orb` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Symmetrize the given orbitals.

    This function is different to the symmetrize_space:  In this
    function, each orbital is symmetrized by removing non-symmetric components.
    symmetrize_space symmetrizes the entire space by mixing different
    orbitals.

    Note this function might return non-orthogonal orbitals.
    Call symmetrize_space to find the symmetrized orbitals that are
    close to the given orbitals.

    Args:
        mo : 2D float array
            The orbital space to symmetrize

    Kwargs:
        orbsym : integer list
            Irrep id for each orbital.  If not given, the irreps are guessed
            by calling label_orb_symm.
        s : 2D float array
            Overlap matrix.  If given, use this overlap than the the overlap
            of the input mol.

    Returns:
        2D orbital coefficients

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "C  0  0  0; H  1  1  1; H -1 -1  1; H  1 -1 -1; H -1  1 -1", basis = "sto3g")
    > mf <- scf_RHF(mol)$run()
    > mol$build(0L, 0L, symmetry = "D2")
    > mo <- symm_symmetrize_orb(mol, mf$mo_coeff)
    > print(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo))
    ['A', 'A', 'B1', 'B2', 'B3', 'A', 'B1', 'B2', 'B3']

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$symmetrize_orb` for direct access to the Python
object.
