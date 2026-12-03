# Label the symmetry of given orbitals (`pyscf.symm.label_orb_symm`)

Label the symmetry of given orbitals R interface to the Python object
`pyscf.symm.label_orb_symm`.

## Usage

``` r
symm_label_orb_symm(
  mol,
  irrep_name,
  symm_orb,
  mo,
  s = NULL,
  check = TRUE,
  tol = 1e-09
)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- irrep_name:

  list of str or int. A list of irrep ID or name, it can be either
  mol\$irrep_id or mol\$irrep_name. It can affect the return "label".

- symm_orb:

  list of 2d array. the symmetry adapted basis

- mo:

  2d array. the orbitals to label

- s:

  AO overlap matrix (`mol$nao_nr()` x `mol$nao_nr()`) used as the metric
  when projecting the orbitals on the symmetry-adapted basis. `NULL`
  computes the overlap of `mol`. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- check:

  Logical. If `TRUE`, an orbital whose weight in its dominant irrep is
  below `1 - 100 * tol` gives an error, and below `1 - tol` a warning.
  If `FALSE`, each orbital gets the label of its dominant irrep without
  a check. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `TRUE`.

- tol:

  Numeric tolerance for the check of symmetry purity (used when
  `check = TRUE`): error when the weight of the dominant irrep is below
  `1 - 100 * tol`, warning when below `1 - tol`. \[Reconstructed based
  on pyscf source code, tested to work.\]. PySCF default: `1e-09`.

## Value

list of symbols or integers to represent the irreps for the given
orbitals

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.label_orb_symm` (copyright the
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

Docstring of `pyscf.symm.label_orb_symm` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Label the symmetry of given orbitals

    irrep_name can be either the symbol or the ID of the irreducible
    representation.  If the ID is provided, it returns the numeric code
    associated with XOR operator, see symm$param$IRREP_ID_TABLE

    Args:
        mol : an instance of Mole

        irrep_name : list of str or int
            A list of irrep ID or name,  it can be either mol$irrep_id or
            mol$irrep_name.  It can affect the return "label".
        symm_orb : list of 2d array
            the symmetry adapted basis
        mo : 2d array
            the orbitals to label

    Returns:
        list of symbols or integers to represent the irreps for the given
        orbitals

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", verbose = 0L, symmetry = 1L)
    > mf <- scf_RHF(mol)
    > mf$kernel()
    > symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mf$mo_coeff)
    ['Ag', 'B1u', 'Ag', 'B1u', 'B2u', 'B3u', 'Ag', 'B2g', 'B3g', 'B1u']
    > symm_label_orb_symm(mol, mol$irrep_id, mol$symm_orb, mf$mo_coeff)
    [0, 5, 0, 5, 6, 7, 0, 2, 3, 5]

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$label_orb_symm` for direct access to the Python
object.
