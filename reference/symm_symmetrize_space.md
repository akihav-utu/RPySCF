# Symmetrize the given orbital space (`pyscf.symm.symmetrize_space`)

Symmetrize the given orbital space. R interface to the Python object
`pyscf.symm.symmetrize_space`.

## Usage

``` r
symm_symmetrize_space(
  mol,
  mo,
  s = NULL,
  check = TRUE,
  tol = 1e-09,
  clean = FALSE
)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mo:

  2D float array. The orbital space to symmetrize

- s:

  2D float array. Overlap matrix. If not given, overlap is computed with
  the input mol. PySCF default: `NULL`.

- check:

  bool. Whether to check orthogonality of input orbitals and try to fix
  it. PySCF default: `TRUE`.

- tol:

  float. Orthogonality tolerance. PySCF default: `1e-09`.

- clean:

  bool. Whether to zero out symmetry forbidden orbital coefficients.
  PySCF default: `FALSE`.

## Value

2D orbital coefficients

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.symmetrize_space` (copyright the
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

Docstring of `pyscf.symm.symmetrize_space` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Symmetrize the given orbital space.

    This function is different to the symmetrize_orb:  In this function,
    the given orbitals are mixed to reveal the symmetry; symmetrize_orb
    projects out non-symmetric components for each orbital.

    Args:
        mol : an instance of Mole

        mo : 2D float array
            The orbital space to symmetrize

    Kwargs:
        s : 2D float array
            Overlap matrix.  If not given, overlap is computed with the input mol.
        check : bool
            Whether to check orthogonality of input orbitals and try to fix it
        tol : float
            Orthogonality tolerance
        clean : bool
            Whether to zero out symmetry forbidden orbital coefficients

    Returns:
        2D orbital coefficients

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "C  0  0  0; H  1  1  1; H -1 -1  1; H  1 -1 -1; H -1  1 -1", basis = "sto3g")
    > mf <- scf_RHF(mol)$run()
    > mol$build(0L, 0L, symmetry = "D2")
    > mo <- symm_symmetrize_space(mol, mf$mo_coeff)
    > print(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo))
    ['A', 'A', 'A', 'B1', 'B1', 'B2', 'B2', 'B3', 'B3']

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$symmetrize_space` for direct access to the Python
object.
