# 1-electron integrals from two molecules like (`pyscf.gto.intor_cross`)

1-electron integrals from two molecules like R interface to the Python
object `pyscf.gto.intor_cross`.

## Usage

``` r
gto_intor_cross(intor, mol1, mol2, comp = NULL, grids = NULL)
```

## Arguments

- intor:

  str. Name of the 1-electron integral, such as int1e_ovlp_sph
  (spherical overlap), int1e_nuc_cart (cartesian nuclear attraction),
  int1e_ipovlp_spinor (spinor overlap gradients), etc. Ref to `getints`
  for the full list of available 1-electron integral names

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

- comp:

  int. Components of the integrals, e.g. int1e_ipovlp_sph has 3
  components. PySCF default: `NULL`.

- grids:

  ndarray. Coordinates of grids for the int1e_grids integrals. PySCF
  default: `NULL`.

## Value

ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending
on comp

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.intor_cross` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `comp` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.intor_cross` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    1-electron integrals from two molecules like

    .. math::

        \langle \mu | intor | \nu \rangle, \mu \in mol1, \nu \in mol2

    Args:
        intor : str
            Name of the 1-electron integral, such as int1e_ovlp_sph (spherical overlap),
            int1e_nuc_cart (cartesian nuclear attraction), int1e_ipovlp_spinor
            (spinor overlap gradients), etc.  Ref to getints for the
            full list of available 1-electron integral names
        mol1, mol2:
            Mole objects

    Kwargs:
        comp : int
            Components of the integrals, e.g. int1e_ipovlp_sph has 3 components
        grids : ndarray
            Coordinates of grids for the int1e_grids integrals

    Returns:
        ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending on comp

    Examples:
        Compute the overlap between H2 molecule and O atom

    > mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto3g")
    > mol2 <- gto_M(atom = "O 0 0 0", basis = "sto3g")
    > gto_intor_cross("int1e_ovlp_sph", mol1, mol2)
    [[ 0.04875181  0.44714688  0.          0.37820346  0.        ]
     [ 0.04875181  0.44714688  0.          0.          0.37820346]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$intor_cross` for direct access to
the Python object.
