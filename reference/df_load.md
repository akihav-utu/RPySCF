# load 3c2e integrals from hdf5 file (`pyscf.df.load`)

load 3c2e integrals from hdf5 file. It can be used in the context
manager: R interface to the Python object `pyscf.df.load`.

## Usage

``` r
df_load(eri, dataname = "j3c", ...)
```

## Arguments

- eri:

  The density-fitting 3-index (Cholesky-decomposed) integrals to read:
  the name of an HDF5 file (character), e.g. written by a
  [`df_DF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md)
  object whose `_cderi_to_save` field was set to a file name before
  `$build()`, an open h5py File or Group, or an object with a `name`
  field holding a file name; the entry `dataname` is read from it (in
  files written by PySCF an h5py Group of blocks). An array (e.g. an R
  matrix) or an h5py Dataset is returned unchanged. The object is a
  context manager: `$__enter__()` opens the file and returns the data,
  `$__exit__(NULL, NULL, NULL)` closes the file; in R it can be used as
  `with(x %as% eri, ...)` of reticulate. \[Reconstructed based on pyscf
  source code, tested to work.\]

- dataname:

  Character. Name of the entry (dataset or group) inside the HDF5 file
  or group given as `eri`. With `NULL` the whole file or group (an h5py
  object) is returned. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `"j3c"`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.df.addons.load` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.load` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `eri`, `dataname` and then sets the
attributes given in `...`, the same as
`pyscf_import("df")$load(eri, dataname)$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `dataname`:

  (Installed default: `"j3c"`.)

- `feri`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.df.load` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    load 3c2e integrals from hdf5 file. It can be used in the context
    manager:

    > library(reticulate)
    > with(df_load(cderifile) %as% eri, {
    +   print(eri$shape)
    + })

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$load` for
direct access to the Python object.
