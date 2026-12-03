# Find the list of MO of that thransform like particular irrep (`pyscf.symm.find_symmetric_mo`)

Find the list of MO of that thransform like particular irrep R interface
to the Python object `pyscf.symm.find_symmetric_mo`.

## Usage

``` r
symm_find_symmetric_mo(moso, ovlpso, thr = 1e-08)
```

## Arguments

- moso:

  2D float array. Overlap matrix of symmetry-adapted AO and MO, it can
  be obtained by reduce(numpy\$dot, (Conj(t(csym)), s, mo)), where csym
  taken from mol\$symm_orb, and s is the AO overlap matrix

- ovlpso:

  2D float array. Overlap matrix between symmetry-adapted AO, it can be
  obtained by reduce(numpy\$dot, (Conj(t(csym)), s, csym))

- thr:

  float. Threshold to consider MO symmetry-adapted. PySCF default:
  `1e-08`.

## Value

1D bool array to select symmetry adapted MO

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.symm.find_symmetric_mo` (copyright the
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

Docstring of `pyscf.symm.find_symmetric_mo` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Find the list of MO of that thransform like particular irrep

    Args:
        moso : 2D float array
            Overlap matrix of symmetry-adapted AO and MO, it can be obtained
            by reduce(numpy$dot, (Conj(t(csym)), s, mo)), where csym taken from
            mol$symm_orb, and s is the AO overlap matrix
        ovlpso : 2D float array
            Overlap matrix between symmetry-adapted AO, it can be obtained
            by reduce(numpy$dot, (Conj(t(csym)), s, csym))

    Kwargs:
        thr : float
            Threshold to consider MO symmetry-adapted

    Returns:
        1D bool array to select symmetry adapted MO

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers;
`pyscf_import("symm")$find_symmetric_mo` for direct access to the Python
object.
