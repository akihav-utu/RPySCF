# Object to hold 3-index tensor (`pyscf.df.DF`)

Object to hold 3-index tensor R interface to the Python object
`pyscf.df.DF`. The same Python object is also available as `GDF` (R:
`df_GDF`).

## Usage

``` r
df_DF(mol, auxbasis = NULL, ...)

df_GDF(mol, auxbasis = NULL, ...)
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

A `pyscf.df.df.DF` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.DF` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol`, `auxbasis` and then sets the
attributes given in `...`, the same as
`pyscf_import("df")$DF(mol, auxbasis)$set(...)`. Attributes that hold an
`int` in PySCF also receive whole numbers as `int`. R matrices are sent
as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.df.df.DF` object, called with `$` and the
Python argument names. Their arguments are converted like those of the
wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$ao2mo`, `$build`,
`$dump_flags`, `$get_ao_eri`, `$get_eri`, `$get_jk`, `$get_mo_eri`,
`$get_naoaux`, `$loop`, `$prange` reconstructed from the PySCF source
code and tested to work.)

- `$ao2mo(mo_coeffs, compact = TRUE)`:

  Transforms the density-fitted two-electron integrals to the MO basis
  of `mo_coeffs` (one matrix or a list of four) and returns them as a
  matrix over MO pairs, pair-packed when `compact = TRUE`.

- `$build()`:

  Builds `$auxmol` and the Cholesky-decomposed three-index DF integrals
  (`$_cderi`, a naux x nao\*(nao+1)/2 matrix in memory or an HDF5 file
  if large) and returns the DF object itself.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$get_ao_eri()`:

  Returns the density-fitted AO two-electron integrals as an 8-fold
  symmetry-packed numeric vector of length npair\*(npair+1)/2, with
  npair = nao\*(nao+1)/2.

- `$get_eri()`:

  Returns the density-fitted AO two-electron integrals as an 8-fold
  symmetry-packed numeric vector of length npair\*(npair+1)/2, with
  npair = nao\*(nao+1)/2.

- `$get_jk(dm, hermi = 1L, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)`:

  Returns `list(vj, vk)`, the Coulomb and exchange matrices of density
  matrix `dm` built from the DF integrals; with `with_k = FALSE` `vk` is
  not computed (`NULL`, or zeros once the DF tensor exists).

- `$get_mo_eri(mo_coeffs, compact = TRUE)`:

  Transforms the density-fitted two-electron integrals to the MO basis
  of `mo_coeffs` (one matrix or a list of four) and returns them as a
  matrix over MO pairs, pair-packed when `compact = TRUE`.

- `$get_naoaux()`:

  Returns the number of auxiliary basis functions, building the DF
  integrals first if needed; on
  [`df_DF4C`](https://akihav-utu.github.io/RPySCF/reference/df_DF4C.md)
  objects it fails in PySCF 2.15.0 (the pair of spinor tensors is not
  recognised).

- `$kernel(...)`:

  Kernel function is the main driver of a method

- `$loop(blksize = NULL)`:

  Returns a Python generator over row blocks (at most `blksize`
  auxiliary functions x nao\*(nao+1)/2 pairs) of the Cholesky DF tensor,
  building it if needed; use
  [`reticulate::iterate()`](https://rstudio.github.io/reticulate/reference/iterate.html)
  to get the blocks as a list of matrices.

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

- `_cderi_to_save`:

  str. If \_cderi_to_save is specified, the DF integral tensor will be
  saved in this file. (Installed default: `NULL`.)

- `_cderi`:

  str or numpy array. If \_cderi is specified, the DF integral tensor
  will be read from this HDF5 file (or numpy array). When the DF
  integral tensor is provided from the HDF5 file, its dataset name
  should be consistent with DF.\_dataname, which is 'j3c' by default.
  The DF integral tensor `V_{x,ij}` should be a 2D array in C
  (row-major) convention, where x corresponds to index of auxiliary
  basis, and the composite index ij is the orbital pair index. The
  hermitian symmetry is assumed for the composite ij index, ie the
  elements of `V_{x,i,j}` with `i\geq j` are existed in the DF integral
  tensor. Thus the shape of DF integral tensor is (M,N\*(N+1)/2), where
  M is the number of auxbasis functions and N is the number of basis
  functions of the orbital basis. This attribute is not compatible
  between the CPU and GPU implementations. It will not be transferred
  during the to_cpu() and to_gpu() calls. (Installed default: `NULL`.)

- `blockdim`:

  int. When reading DF integrals from disk the chunk size to load. It is
  used to improve IO performance. (Installed default: `240`.)

- `auxmol`:

  (Installed default: `NULL`.)

- `max_memory`:

  (Installed default: `4000`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.df.DF` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Object to hold 3-index tensor

    Input Attributes:
        auxbasis : str or dict
            Same format as the input attribute mol$basis. If auxbasis is set to
            NULL, an optimal auxiliary basis set will be selected based on the
            AO basis set, according to the records in the basis set exchange
            database and the predefined mappings in df$addons$DEFAULT_AUXBASIS.
            For DFT methods, the selection of auxiliary basis sets is also
            influenced by the xc functional. The J-FIT basis set will be used for
            local and semi-local functionals (LDA, GGA, and meta-GGA). JK-FIT
            basis set will be employed for hybrid and RSH functionals.
            If optimal auxiliary basis sets are not available, the PySCF built-in
            even-tempered Gaussian basis set will be used.
        _cderi_to_save : str
            If _cderi_to_save is specified, the DF integral tensor will be
            saved in this file.
        _cderi : str or numpy array
            If _cderi is specified, the DF integral tensor will be read from
            this HDF5 file (or numpy array). When the DF integral tensor is
            provided from the HDF5 file, its dataset name should be consistent
            with DF._dataname, which is 'j3c' by default.
            The DF integral tensor V_{x,ij} should be a 2D array in C
            (row-major) convention, where x corresponds to index of auxiliary
            basis, and the composite index ij is the orbital pair index. The
            hermitian symmetry is assumed for the composite ij index, ie
            the elements of V_{x,i,j} with i\geq j are existed
            in the DF integral tensor.  Thus the shape of DF integral tensor
            is (M,N*(N+1)/2), where M is the number of auxbasis functions and
            N is the number of basis functions of the orbital basis.
            This attribute is not compatible between the CPU and GPU implementations.
            It will not be transferred during the to_cpu() and to_gpu() calls.
        blockdim : int
            When reading DF integrals from disk the chunk size to load.  It is
            used to improve IO performance.

    Intermediate Attributes (These attributes are generated during calculations
    and should not be modified. Additionally, they may not be compatible between
    GPU and CPU implementations.)
        auxmol : Mole object
            Read only Mole object to hold the auxiliary basis.  auxmol is
            generated automatically in the initialization step based on the
            given auxbasis.  It is used in the rest part of the code to
            determine the problem size, the integral batches etc.  This object
            should NOT be modified.
        _vjopt : _VHFOpt instance
            An instance that caches precomputation variables to optimize the
            computation of the Coulomb matrix.
        _rsh_df : dict
            For range-separated DFT functionals, this object stores the density fitting
            instances for long-range or short-range Coulomb integrals.

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$DF` for direct
access to the Python object.
