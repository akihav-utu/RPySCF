# lowdin orth for the metric t(c)\*s\*c and get x, then c\*x (`pyscf.lo.vec_lowdin`)

lowdin orth for the metric t(c)\*s\*c and get x, then c\*x R interface
to the Python object `pyscf.lo.vec_lowdin`.

## Usage

``` r
lo_vec_lowdin(c, s = 1L)
```

## Arguments

- c:

  Matrix whose columns are the vectors to orthonormalize. The result is
  c x with x = (t(c) s c)^(-1/2) (symmetric Lowdin orthogonalization in
  the metric `s`), so its columns are orthonormal in that metric and
  span the same space as the columns of `c`. \[Taken from pyscf help
  prose\]

- s:

  Metric (overlap) matrix in which the columns of `c` are
  orthonormalized, e.g. `mol$intor("int1e_ovlp")`; the number `1` means
  the identity metric (ordinary orthonormality). \[Taken from pyscf help
  prose\]. PySCF default: `1L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.vec_lowdin` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `s` are sent as Python `int`. R matrices are sent as
C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.lo.vec_lowdin` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    lowdin orth for the metric t(c)*s*c and get x, then c*x

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$vec_lowdin`
for direct access to the Python object.
