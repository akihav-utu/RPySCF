# Pick orbitals for CAS space (`pyscf.mcscf.sort_mo`)

Pick orbitals for CAS space R interface to the Python object
`pyscf.mcscf.sort_mo`.

## Usage

``` r
mcscf_sort_mo(casscf, mo_coeff, caslst, base = 1L)
```

## Arguments

- casscf:

  an `CASSCF` or `CASCI` object

- mo_coeff:

  ndarray or a list of ndarray. Orbitals for CASSCF initial guess. In
  the UHF-CASSCF, it's a list of two orbitals, for alpha and beta spin.

- caslst:

  list of int or nested list of int. A list of orbital indices to
  represent the CAS space. In the UHF-CASSCF, it's consist of two lists,
  for alpha and beta spin.

- base:

  int. 0-based (C-style) or 1-based (Fortran-style) caslst. PySCF
  default: `1L`.

## Value

An reoreded mo_coeff, which put the orbitals given by caslst in the CAS
space

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.sort_mo` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `base` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcscf.sort_mo` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Pick orbitals for CAS space

    Args:
        casscf : an CASSCF or CASCI object

        mo_coeff : ndarray or a list of ndarray
            Orbitals for CASSCF initial guess.  In the UHF-CASSCF, it's a list
            of two orbitals, for alpha and beta spin.
        caslst : list of int or nested list of int
            A list of orbital indices to represent the CAS space.  In the UHF-CASSCF,
            it's consist of two lists, for alpha and beta spin.

    Kwargs:
        base : int
            0-based (C-style) or 1-based (Fortran-style) caslst

    Returns:
        An reoreded mo_coeff, which put the orbitals given by caslst in the CAS space

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "ccpvdz", verbose = 0L)
    > mf <- scf_RHF(mol)
    > mf$scf()
    > mc <- mcscf_CASSCF(mf, 4L, 4L)
    > cas_list <- c(5L, 6L, 8L, 9L)  # pi orbitals
    > mo <- mc$sort_mo(cas_list)
    > mc$kernel(mo)[[1]]
    -109.007378939813691

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers; `pyscf_import("mcscf")$sort_mo`
for direct access to the Python object.
