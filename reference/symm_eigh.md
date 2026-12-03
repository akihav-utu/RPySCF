# Solve eigenvalue problem based on the symmetry information for basis (`pyscf.symm.eigh`)

Solve eigenvalue problem based on the symmetry information for basis.
See also pyscf/lib/linalg_helper.py `eigh_by_blocks` R interface to the
Python object `pyscf.symm.eigh`.

## Usage

``` r
symm_eigh(h, orbsym)
```

## Arguments

- h:

  Symmetric (Hermitian) matrix in a symmetry-adapted basis, e.g. a Fock
  or core Hamiltonian matrix transformed with `mol$symm_orb`. \[Taken
  from pyscf help prose\]

- orbsym:

  Integer vector. Irrep ID of each orbital (as in
  [`symm_label_orb_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_label_orb_symm.md)
  with `mol$irrep_id`). \[Reconstructed based on pyscf source code,
  tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.eigh` (copyright the PySCF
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

Docstring of `pyscf.symm.eigh` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Solve eigenvalue problem based on the symmetry information for basis.
    See also pyscf/lib/linalg_helper.py eigh_by_blocks

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz", symmetry = TRUE)
    > c <- do.call(cbind, mol$symm_orb)
    > vnuc_so <- t(c) %*% mol$intor("int1e_nuc_sph") %*% c
    > orbsym <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, c)
    > symm_eigh(vnuc_so, orbsym)
    (array([-4.50766885, -1.80666351, -1.7808565 , -1.7808565 , -1.74189134,
            -0.98998583, -0.98998583, -0.40322226, -0.30242374, -0.07608981]),
     ...)

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers; `pyscf_import("symm")$eigh` for
direct access to the Python object.
