# Overlap magnitudes measured by -log(overlap) between two shells (`pyscf.gto.get_overlap_cond`)

Overlap magnitudes measured by -log(overlap) between two shells R
interface to the Python object `pyscf.gto.get_overlap_cond`.

## Usage

``` r
gto_get_overlap_cond(mol, shls_slice = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- shls_slice:

  Integer vector `c(ish0, ish1, jsh0, jsh1)`: 0-based start and end
  (exclusive) shell indices of the bra and ket ranges; only that block
  of shell pairs is computed. Note that the block values are stored row
  by row at the start of the returned `mol$nbas` x `mol$nbas` matrix
  (the other entries are 0), not at their shell positions.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

## Value

2D mask array of shape (nbas,nbas)

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.get_overlap_cond` (copyright the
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

Docstring of `pyscf.gto.get_overlap_cond` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Overlap magnitudes measured by -log(overlap) between two shells

    Args:
        mol : an instance of Mole

    Returns:
        2D mask array of shape (nbas,nbas)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$get_overlap_cond` for direct access
to the Python object.
