# The given matrix is first partitioned to blocks, based on AO shell as delimiter (`pyscf.gto.condense_to_shell`)

The given matrix is first partitioned to blocks, based on AO shell as
delimiter. Then call compressor function to abstract each block. R
interface to the Python object `pyscf.gto.condense_to_shell`.

## Usage

``` r
gto_condense_to_shell(mol, mat, compressor = "max")
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mat:

  Numeric square matrix in the AO basis of `mol` (`mol$nao_nr()` rows
  and columns). It is split into blocks of shell pairs (AO ranges from
  [`gto_ao_loc_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_loc_nr.md))
  and each block is reduced to one number by `compressor`, giving a
  `mol$nbas` x `mol$nbas` matrix. \[Reconstructed based on pyscf source
  code, tested to work.\]

- compressor:

  string or function. if compressor is a string, its value can be sum,
  max, min, abssum, absmax, absmin, norm. PySCF default: `"max"`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.condense_to_shell` (copyright the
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

Docstring of `pyscf.gto.condense_to_shell` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    The given matrix is first partitioned to blocks, based on AO shell as
    delimiter. Then call compressor function to abstract each block.

    Args:
        compressor: string or function
            if compressor is a string, its value can be  sum, max, min, abssum,
            absmax, absmin, norm

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$condense_to_shell` for direct
access to the Python object.
