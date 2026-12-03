# Convert the given mean-field object to the restricted HF/KS object (`pyscf.scf.convert_to_rhf`)

Convert the given mean-field object to the restricted HF/KS object R
interface to the Python object `pyscf.scf.convert_to_rhf`.

## Usage

``` r
scf_convert_to_rhf(mf, out = NULL, remove_df = FALSE)
```

## Arguments

- mf:

  SCF object

- out:

  An existing RHF, ROHF, RKS or ROKS object (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md))
  to fill instead of creating a new one: the attributes of `mf` are
  copied into it, its orbitals are set to the converted orbitals of
  `mf`, and this same object is returned. An object of another type
  raises an error. A GHF object `mf` raises an error also when `out` is
  given. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

- remove_df:

  bool. Whether to convert the DF-SCF object to the normal SCF object.
  This conversion is not applied by default. PySCF default: `FALSE`.

## Value

A restricted SCF object

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.convert_to_rhf` (copyright the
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

Docstring of `pyscf.scf.convert_to_rhf` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Convert the given mean-field object to the restricted HF/KS object

    Note this conversion only changes the class of the mean-field object.
    The total energy and wave-function are the same as them in the input
    mf object. If mf is an second order SCF (SOSCF) object, the SOSCF layer
    will be discarded. Its underlying SCF object mf$`_scf` will be converted.

    Args:
        mf : SCF object

    Kwargs
        remove_df : bool
            Whether to convert the DF-SCF object to the normal SCF object.
            This conversion is not applied by default.

    Returns:
        A restricted SCF object

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$convert_to_rhf` for direct access
to the Python object.
