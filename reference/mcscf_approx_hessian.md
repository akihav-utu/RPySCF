# Approximate the orbital hessian with density fitting integrals (`pyscf.mcscf.approx_hessian`)

Approximate the orbital hessian with density fitting integrals R
interface to the Python object `pyscf.mcscf.approx_hessian`.

## Usage

``` r
mcscf_approx_hessian(casscf, auxbasis = NULL, with_df = NULL)
```

## Arguments

- casscf:

  an CASSCF object

- auxbasis:

  str or basis dict. Same format to the input attribute mol\$basis. The
  default basis 'weigend+etb' means weigend-coulomb-fit basis for light
  elements and even-tempered basis for heavy elements. PySCF default:
  `NULL`.

- with_df:

  Density-fitting object (e.g. from
  [`df_DF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md))
  whose 3-index integrals are used for the approximate orbital Hessian.
  With `NULL`, the DF object of the SCF object of `casscf` is reused if
  it has one and its auxiliary basis matches `auxbasis`, otherwise a new
  one is built for `casscf$mol`. Not used when `casscf` is a CASCI
  object or already uses density fitting (the object is returned
  unchanged). \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

## Value

A CASSCF object with approximated JK contraction for orbital hessian

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.approx_hessian` (copyright the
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

Docstring of `pyscf.mcscf.approx_hessian` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Approximate the orbital hessian with density fitting integrals

    Note this function has no effects if the input casscf object is DF-CASSCF.
    It only modifies the orbital hessian of normal CASSCF object.

    Args:
        casscf : an CASSCF object

    Kwargs:
        auxbasis : str or basis dict
            Same format to the input attribute mol$basis.
            The default basis 'weigend+etb' means weigend-coulomb-fit basis
            for light elements and even-tempered basis for heavy elements.

    Returns:
        A CASSCF object with approximated JK contraction for orbital hessian

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "ccpvdz", verbose = 0L)
    > mf <- scf_RHF(mol)
    > mf$scf()
    > mc <- mcscf_approx_hessian(mcscf_CASSCF(mf, 4L, 4L))
    -100.06458716530391

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$approx_hessian` for direct access to the Python
object.
