# For the given SCF object, update the J, K matrix constructor with corresponding SGX or... (`pyscf.sgx.sgx_fit`)

For the given SCF object, update the J, K matrix constructor with
corresponding SGX or density fitting integrals. R interface to the
Python object `pyscf.sgx.sgx_fit`.

## Usage

``` r
sgx_sgx_fit(mf, auxbasis = NULL, with_df = NULL, pjs = FALSE)
```

## Arguments

- mf:

  an SCF object

- auxbasis:

  str or basis dict. Same format to the input attribute mol\$basis. If
  auxbasis is NULL, optimal auxiliary basis based on AO basis (if
  possible) or even-tempered Gaussian basis will be used. PySCF default:
  `NULL`.

- with_df:

  SGX. Existing SGX object for the system. PySCF default: `NULL`.

- pjs:

  bool. If TRUE, the SGX object is set up to screen negligible integrals
  using the density matrix (i.e. P-junction screening), and density
  fitting is used for the J-matrix. If FALSE, no P-junction screening is
  performed, and SGX is used for the J-matrix. Screening settings can
  also be adjusted after initialization. See dfj, optk, sgx_tol_energy,
  and sgx_tol_potential for details. PySCF default: `FALSE`.

## Value

An SCF object with a modified J, K matrix constructor which uses density
fitting and seminumerical integrals to compute J and K

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.sgx.sgx_fit` (copyright the PySCF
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

Docstring of `pyscf.sgx.sgx_fit` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    For the given SCF object, update the J, K matrix constructor with
    corresponding SGX or density fitting integrals.

    Args:
        mf : an SCF object

    Kwargs:
        auxbasis : str or basis dict
            Same format to the input attribute mol$basis.  If auxbasis is
            NULL, optimal auxiliary basis based on AO basis (if possible) or
            even-tempered Gaussian basis will be used.
        with_df : SGX
            Existing SGX object for the system.
        pjs : bool
            If TRUE, the SGX object is set up to screen negligible integrals
            using the density matrix (i.e. P-junction screening), and density
            fitting is used for the J-matrix. If FALSE, no P-junction
            screening is performed, and SGX is used for the J-matrix.
            Screening settings can also be adjusted after initialization.
            See dfj, optk, sgx_tol_energy, and sgx_tol_potential for details.

    Returns:
        An SCF object with a modified J, K matrix constructor which uses density
        fitting and seminumerical integrals to compute J and K

    Examples:

    > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "ccpvdz", verbose = 0L)
    > mf <- sgx_sgx_fit(scf_RHF(mol))
    > mf$scf()
    -100.00978770917165

    > mol$symmetry <- 1
    > mol$build(0L, 0L)
    > mf <- sgx_sgx_fit(scf_UHF(mol))
    > mf$scf()
    -100.00978770951018

## See also

[`pyscf.sgx`](https://akihav-utu.github.io/RPySCF/reference/pyscf.sgx.md)
for an overview of all `sgx` wrappers; `pyscf_import("sgx")$sgx_fit` for
direct access to the Python object.
