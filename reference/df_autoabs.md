# Create a Coulomb fitting basis set for the given orbital basis set (`pyscf.df.autoabs`)

Create a Coulomb fitting basis set for the given orbital basis set. R
interface to the Python object `pyscf.df.autoabs`.

## Usage

``` r
df_autoabs(mol)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.autoabs` (copyright the PySCF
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

Docstring of `pyscf.df.autoabs` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Create a Coulomb fitting basis set for the given orbital basis set.
    See also:
    R. Yang, A. P. Rendell, and M. J. Frisch
    Automatically generated Coulomb fitting basis sets: Design and accuracy for systems containing H to Kr
    J. Chem. Phys. 127, 074102 (2007)
    http://doi.org/10.1063/1.2752807

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$autoabs` for
direct access to the Python object.
