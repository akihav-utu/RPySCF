# Given number of active orbitals for each irrep, construct the mo initial guess for CASSCF (`pyscf.mcscf.sort_mo_by_irrep`)

Given number of active orbitals for each irrep, construct the mo initial
guess for CASSCF R interface to the Python object
`pyscf.mcscf.sort_mo_by_irrep`.

## Usage

``` r
mcscf_sort_mo_by_irrep(
  casscf,
  mo_coeff,
  cas_irrep_nocc,
  cas_irrep_ncore = NULL,
  s = NULL
)
```

## Arguments

- casscf:

  an `CASSCF` or `CASCI` object

- mo_coeff:

  Orbital coefficient matrix (AOs in rows, e.g. `mf$mo_coeff`) of a
  molecule built with `symmetry = TRUE`; the irrep of each column is
  determined from the orbitals. Returns the same columns reordered as
  core, active (chosen by irrep), virtual. \[Reconstructed based on
  pyscf source code, tested to work.\]

- cas_irrep_nocc:

  list or dict. Number of active orbitals for each irrep. It can be a
  dict, eg {'A1': 2, 'B2': 4} to indicate the active space size based on
  irrep names, or {0: 2, 3: 4} for irrep Id, or a list \[2, 0, 0, 4\]
  (identical to {0: 2, 3: 4}) in which the list index is served as the
  irrep Id.

- cas_irrep_ncore:

  list or dict. Number of closed shells for each irrep. It can be a
  dict, eg {'A1': 6, 'B2': 4} to indicate the closed shells based on
  irrep names, or {0: 6, 3: 4} for irrep Id, or a list \[6, 0, 0, 4\]
  (identical to {0: 6, 3: 4}) in which the list index is served as the
  irrep Id. If cas_irrep_ncore is not given, the program will generate a
  guess based on the lowest `CASCI$ncore` orbitals. PySCF default:
  `NULL`.

- s:

  ndarray. overlap matrix. PySCF default: `NULL`.

## Value

sorted orbitals, ordered as \[c,..,c,a,..,a,v,..,v\]

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.sort_mo_by_irrep` (copyright the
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

Docstring of `pyscf.mcscf.sort_mo_by_irrep` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Given number of active orbitals for each irrep, construct the mo initial
    guess for CASSCF

    Args:
        casscf : an CASSCF or CASCI object

        cas_irrep_nocc : list or dict
            Number of active orbitals for each irrep.  It can be a dict, eg
            {'A1': 2, 'B2': 4} to indicate the active space size based on
            irrep names, or {0: 2, 3: 4} for irrep Id,  or a list [2, 0, 0, 4]
            (identical to {0: 2, 3: 4}) in which the list index is served as
            the irrep Id.

    Kwargs:
        cas_irrep_ncore : list or dict
            Number of closed shells for each irrep.  It can be a dict, eg
            {'A1': 6, 'B2': 4} to indicate the closed shells based on
            irrep names, or {0: 6, 3: 4} for irrep Id,  or a list [6, 0, 0, 4]
            (identical to {0: 6, 3: 4}) in which the list index is served as
            the irrep Id.  If cas_irrep_ncore is not given, the program
            will generate a guess based on the lowest CASCI$ncore
            orbitals.
        s : ndarray
            overlap matrix

    Returns:
        sorted orbitals, ordered as [c,..,c,a,..,a,v,..,v]

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "N 0 0 0; N 0 0 1", basis = "ccpvtz", symmetry = TRUE, verbose = 0L)
    > mf <- scf_RHF(mol)
    > mf$kernel()
    > mc <- mcscf_CASSCF(mf, 12L, 4L)
    > mo <- mc$sort_mo_by_irrep(list(E1gx = 4L, E1gy = 4L, E1ux = 2L, E1uy = 2L))
    > # Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, reticulate::py_dict(c(2L, 3L, 6L, 7L), c(4L, 4L, 2L, 2L)))
    > # Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, c(0L, 0L, 4L, 4L, 0L, 0L, 2L, 2L))
    > mc$kernel(mo)[[1]]
    -108.162863845084

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$sort_mo_by_irrep` for direct access to the Python
object.
