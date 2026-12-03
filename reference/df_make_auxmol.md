# Generate a fake Mole object which uses the density fitting auxbasis as the basis sets (`pyscf.df.make_auxmol`)

Generate a fake Mole object which uses the density fitting auxbasis as
the basis sets. If auxbasis is not specified, the optimized auxiliary
fitting basis set will be generated according to the rules recorded in
df\$addons\$DEFAULT_AUXBASIS. If the optimized auxiliary basis is not
available (either not specified in DEFAULT_AUXBASIS or the basis set of
the required elements not defined in the optimized auxiliary basis),
even-tempered Gaussian basis set will be generated. R interface to the
Python object `pyscf.df.make_auxmol`.

## Usage

``` r
df_make_auxmol(mol, auxbasis = NULL)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- auxbasis:

  str, list, tuple. Similar to the input of orbital basis in Mole
  object. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.df.make_auxmol` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.df.make_auxmol` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Generate a fake Mole object which uses the density fitting auxbasis as
    the basis sets.  If auxbasis is not specified, the optimized auxiliary fitting
    basis set will be generated according to the rules recorded in
    df$addons$DEFAULT_AUXBASIS.  If the optimized auxiliary basis is not
    available (either not specified in DEFAULT_AUXBASIS or the basis set of the
    required elements not defined in the optimized auxiliary basis),
    even-tempered Gaussian basis set will be generated.

    See also the paper JCTC, 13, 554 about generating auxiliary fitting basis.

    Kwargs:
        auxbasis : str, list, tuple
            Similar to the input of orbital basis in Mole object.

## See also

[`pyscf.df`](https://akihav-utu.github.io/RPySCF/reference/pyscf.df.md)
for an overview of all `df` wrappers; `pyscf_import("df")$make_auxmol`
for direct access to the Python object.
