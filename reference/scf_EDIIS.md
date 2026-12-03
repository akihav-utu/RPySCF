# SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195 (`pyscf.scf.EDIIS`)

SCF-EDIIS Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195 R interface
to the Python object `pyscf.scf.EDIIS`.

## Usage

``` r
scf_EDIIS(dev = NULL, filename = NULL, incore = FALSE, ...)
```

## Arguments

- dev:

  Object whose `verbose` and `stdout` settings the DIIS object takes
  over, normally the SCF object that will use it (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)).
  With `NULL` the print level is 4 (INFO) and output goes to the
  standard output. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- filename:

  Accepted for compatibility with the general DIIS class but not used:
  EDIIS keeps its density and Fock matrices in memory and writes no
  file. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

- incore:

  Accepted for compatibility with the general DIIS class but not used:
  EDIIS always keeps its density and Fock matrices in memory.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `FALSE`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.scf.diis.EDIIS` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.EDIIS` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `dev`, `filename`, `incore` and then sets
the attributes given in `...`, the same as
`scf$EDIIS(dev, filename, incore)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.scf.diis.EDIIS` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):

- `$update(s, d, f, mf, h1e, vhf, ...)`:

  Extrapolate vector

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `filename`:

  (Installed default: `NULL`.)

- `incore`:

  (Installed default: `FALSE`.)

- `min_space`:

  (Installed default: `1`.)

- `space`:

  (Installed default: `6`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.scf.EDIIS` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    SCF-EDIIS
    Ref: JCP 116, 8255 (2002); DOI:10.1063/1.1470195

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$EDIIS` for direct access to the
Python object.
