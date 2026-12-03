# An 2D np array for selected CI coefficients (`pyscf.fci.SCIvector`)

An 2D np array for selected CI coefficients R interface to the Python
object `pyscf.fci.SCIvector`.

## Usage

``` r
fci_SCIvector(
  shape,
  dtype = NULL,
  buffer = NULL,
  offset = 0L,
  strides = NULL,
  order = NULL,
  ...
)
```

## Arguments

- shape:

  Integer vector of the array dimensions, e.g. `c(4L, 4L)` for a matrix
  of selected-CI coefficients (alpha strings in rows, beta strings in
  columns). The values must be R integers: a double vector such as
  `c(4, 4)` raises an error. \[Reconstructed based on pyscf source code,
  tested to work.\]

- dtype:

  Character. Element type of the array as a NumPy type name, e.g.
  `"float64"` (real) or `"complex128"` (complex; the result arrives in R
  as a complex matrix). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- buffer:

  Data that fill the array: a numeric (or complex) R `array`, e.g.
  `array(c(1, 2, 3, 4))`, which must hold at least `prod(shape)` values
  after `offset`; a plain vector such as `c(1, 2, 3, 4)` is not accepted
  (it is passed as a list). With `NULL` the array contents are
  uninitialised (arbitrary). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- offset:

  Integer. Offset in bytes of the first element within `buffer`; one
  `"float64"` value takes 8 bytes, so `8L` skips the first value.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `0L`.

- strides:

  Integer vector with the step in bytes between neighbouring elements
  along each dimension, used when reading `buffer`; e.g. `c(8L, 16L)`
  reads a 2 x 2 `"float64"` array column by column. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

- order:

  Character, `"C"` (row-major: the last index runs fastest) or `"F"`
  (column-major, as in R): memory layout in which `buffer` is read.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.fci.selected_ci.SCIvector` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.fci.SCIvector` and of the methods of
the returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `shape`, `dtype`, `buffer`, `offset`,
`strides`, `order` and then sets the attributes given in `...`, the same
as
`pyscf_import("fci")$SCIvector(shape, dtype, buffer, offset, strides, order)$set(...)`.
Whole numbers given for `offset` are sent as Python `int`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.fci.SCIvector` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    An 2D np array for selected CI coefficients

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$SCIvector`
for direct access to the Python object.
