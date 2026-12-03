# Compare the two molecules whether they have the same structure (`pyscf.gto.same_mol`)

Compare the two molecules whether they have the same structure. R
interface to the Python object `pyscf.gto.same_mol`. The same Python
object is also available as `is_same_mol` (R: `gto_is_same_mol`).

## Usage

``` r
gto_same_mol(mol1, mol2, tol = 1e-05, cmp_basis = TRUE, ignore_chiral = FALSE)

gto_is_same_mol(
  mol1,
  mol2,
  tol = 1e-05,
  cmp_basis = TRUE,
  ignore_chiral = FALSE
)
```

## Arguments

- mol1:

  The first molecule: A PySCF `Mole` object (molecule with atoms and
  basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- mol2:

  The second molecule: A PySCF `Mole` object (molecule with atoms and
  basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- tol:

  float. In Bohr. PySCF default: `1e-05`.

- cmp_basis:

  bool. Whether to compare basis functions for the two molecules. PySCF
  default: `TRUE`.

- ignore_chiral:

  Logical. If `TRUE`, a molecule and its mirror image (enantiomers) are
  also reported as the same; if `FALSE` they are different.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.same_mol` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.same_mol` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Compare the two molecules whether they have the same structure.

    Kwargs:
        tol : float
            In Bohr
        cmp_basis : bool
            Whether to compare basis functions for the two molecules

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$same_mol` for direct access to the
Python object.
