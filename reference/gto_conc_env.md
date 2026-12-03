# Concatenate two Mole's integral parameters (`pyscf.gto.conc_env`)

Concatenate two Mole's integral parameters. This function can be used to
construct the environment for cross integrals like R interface to the
Python object `pyscf.gto.conc_env`.

## Usage

``` r
gto_conc_env(atm1, bas1, env1, atm2, bas2, env2)
```

## Arguments

- atm1:

  Integer matrix `_atm` (atom data for libcint) of the first molecule,
  `` mol1$`_atm` ``. \[Reconstructed based on pyscf source code, tested
  to work.\]

- bas1:

  Integer matrix `_bas` (shell data) of the first molecule,
  `` mol1$`_bas` ``. \[Reconstructed based on pyscf source code, tested
  to work.\]

- env1:

  Numeric vector `_env` (coordinates, exponents, coefficients) of the
  first molecule, `` mol1$`_env` ``. \[Reconstructed based on pyscf
  source code, tested to work.\]

- atm2:

  Integer matrix `_atm` of the second molecule, `` mol2$`_atm` ``.
  \[Reconstructed based on pyscf source code, tested to work.\]

- bas2:

  Integer matrix `_bas` of the second molecule, `` mol2$`_bas` ``.
  \[Reconstructed based on pyscf source code, tested to work.\]

- env2:

  Numeric vector `_env` of the second molecule, `` mol2$`_env` ``.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

Concatenated atm, bas, env

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.conc_env` (copyright the PySCF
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

Docstring of `pyscf.gto.conc_env` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Concatenate two Mole's integral parameters.  This function can be used
    to construct the environment for cross integrals like

    .. math::

        \langle \mu | \nu \rangle, \mu \in mol1, \nu \in mol2

    Returns:
        Concatenated atm, bas, env

    Examples:
        Compute the overlap between H2 molecule and O atom

    > mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto3g")
    > mol2 <- gto_M(atom = "O 0 0 0", basis = "sto3g")
    > res <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`,
    +     mol2$`_bas`, mol2$`_env`)
    > atm3 <- res[[1]]
    > bas3 <- res[[2]]
    > env3 <- res[[3]]
    > gto_getints("int1e_ovlp_sph", atm3, bas3, env3, 0:1, 2:4)
    [[ 0.04875181  0.44714688  0.          0.37820346  0.        ]
     [ 0.04875181  0.44714688  0.          0.          0.37820346]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$conc_env` for direct access to the
Python object.
