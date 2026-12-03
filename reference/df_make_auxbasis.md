# Depending on the orbital basis, generating even-tempered Gaussians or the optimized... (`pyscf.df.make_auxbasis`)

Depending on the orbital basis, generating even-tempered Gaussians or
the optimized auxiliary basis defined in DEFAULT_AUXBASIS R interface to
the Python object `pyscf.df.make_auxbasis`.

## Usage

``` r
df_make_auxbasis(mol, xc = "HF", mp2fit = FALSE)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- xc:

  Character. Name of the exchange-correlation functional the auxiliary
  basis is meant for. For an orbital basis with a predefined fitting
  basis, a hybrid functional (and `"HF"`) selects the JK-fitting basis
  (e.g. `"cc-pvdz-jkfit"`); a pure functional selects a J-fitting basis
  from the Basis Set Exchange if the optional Python package
  basis_set_exchange is installed, otherwise even-tempered Gaussians are
  generated. Not used when `mp2fit` is `TRUE`. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `"HF"`.

- mp2fit:

  Logical. If `TRUE`, the auxiliary basis for fitting the integrals of
  correlated methods such as MP2 (e.g. `"cc-pvdz-ri"`) is selected
  instead of a J/JK-fitting basis; `xc` is then not used.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `FALSE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.make_auxbasis` (copyright the PySCF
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

Docstring of `pyscf.df.make_auxbasis` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Depending on the orbital basis, generating even-tempered Gaussians or
    the optimized auxiliary basis defined in DEFAULT_AUXBASIS

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$make_auxbasis`
for direct access to the Python object.
