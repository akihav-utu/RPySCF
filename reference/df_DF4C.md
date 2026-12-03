# Relativistic 4-component (`pyscf.df.DF4C`)

Relativistic 4-component R interface to the Python object
`pyscf.df.DF4C`. The same Python object is also available as `GDF4C` (R:
`df_GDF4C`).

## Usage

``` r
df_DF4C(mol, auxbasis = NULL, ...)

df_GDF4C(mol, auxbasis = NULL, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- auxbasis:

  str or dict. Same format as the input attribute mol\$basis. If
  auxbasis is set to NULL, an optimal auxiliary basis set will be
  selected based on the AO basis set, according to the records in the
  basis set exchange database and the predefined mappings in
  `df$addons$DEFAULT_AUXBASIS`. For DFT methods, the selection of
  auxiliary basis sets is also influenced by the xc functional. The
  J-FIT basis set will be used for local and semi-local functionals
  (LDA, GGA, and meta-GGA). JK-FIT basis set will be employed for hybrid
  and RSH functionals. If optimal auxiliary basis sets are not
  available, the PySCF built-in even-tempered Gaussian basis set will be
  used. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.df.df.DF4C` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.DF4C` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol`, `auxbasis` and then sets the
attributes given in `...`, the same as
`pyscf_import("df")$DF4C(mol, auxbasis)$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.df.df.DF4C` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$ao2mo`, `$build`,
`$dump_flags`, `$get_ao_eri`, `$get_eri`, `$get_jk`, `$get_mo_eri`,
`$get_naoaux`, `$loop`, `$prange` reconstructed from the PySCF source
code and tested to work.)

- `$ao2mo(mo_coeffs)`:

  Not implemented for `df_DF4C`: always raises a `NotImplementedError`.

- `$build()`:

  Builds `$auxmol` and the large- and small-component spinor DF tensors
  (`$_cderi`, a list of two complex arrays) and returns the DF4C object;
  raises an error if they do not fit in `max_memory`.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$get_ao_eri()`:

  Not implemented for `df_DF4C`: always raises a `NotImplementedError`.

- `$get_eri()`:

  Not implemented for `df_DF4C`: always raises a `NotImplementedError`.

- `$get_jk(dm, hermi = 1L, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)`:

  Returns `list(vj, vk)`, the four-component Coulomb and exchange
  matrices (complex, dimension 2\*nao_2c) of a Dirac density matrix
  `dm`, computed from the spinor DF integrals.

- `$get_mo_eri(mo_coeffs)`:

  Not implemented for `df_DF4C`: always raises a `NotImplementedError`.

- `$get_naoaux()`:

  Returns the number of auxiliary basis functions, building the DF
  integrals first if needed; on `df_DF4C` objects it fails in PySCF
  2.15.0 (the pair of spinor tensors is not recognised).

- `$kernel(...)`:

  Kernel function is the main driver of a method

- `$loop(blksize = NULL)`:

  Returns a Python generator over blocks of the spinor DF tensors, each
  item a list of the large- and small-component complex blocks; use
  [`reticulate::iterate()`](https://rstudio.github.io/reticulate/reference/iterate.html)
  to collect them.

- `$prange(start, end, step)`:

  Returns a Python generator of index pairs (start, stop) splitting the
  range from `start` to `end` into blocks of `step`;
  [`reticulate::iterate()`](https://rstudio.github.io/reticulate/reference/iterate.html)
  gives them as a list.

- `$range_coulomb(omega)`:

  Creates a temporary density fitting object for RSH-DF integrals

- `$reset(mol = NULL)`:

  Reset mol and clean up relevant attributes for scanner mode

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `auxmol`:

  (Installed default: `NULL`.)

- `blockdim`:

  (Installed default: `240`.)

- `max_memory`:

  (Installed default: `4000`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.df.DF4C` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Relativistic 4-component

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$DF4C` for
direct access to the Python object.
