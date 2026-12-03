# Change the default atomic core and valence configuration to the one given by "description" (`pyscf.lo.set_atom_conf`)

Change the default atomic core and valence configuration to the one
given by "description". See data/elements.py for the default
configuration. R interface to the Python object
`pyscf.lo.set_atom_conf`.

## Usage

``` r
lo_set_atom_conf(element, description)
```

## Arguments

- element:

  str or int. Element symbol or nuclear charge

- description:

  str or a list of str. \| "double p" : double p shell \| "double d" :
  double d shell \| "double f" : double f shell \| "polarize" : add one
  polarized shell \| "1s1d" : keep core unchanged and set 1 s 1 d shells
  for valence \| ("3s2p","1d") : 3 s, 2 p shells for core and 1 d shells
  for valence

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.set_atom_conf` (copyright the PySCF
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

Docstring of `pyscf.lo.set_atom_conf` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Change the default atomic core and valence configuration to the one
    given by "description".
    See data/elements.py for the default configuration.

    Args:
        element : str or int
            Element symbol or nuclear charge
        description : str or a list of str
            | "double p" : double p shell
            | "double d" : double d shell
            | "double f" : double f shell
            | "polarize" : add one polarized shell
            | "1s1d"     : keep core unchanged and set 1 s 1 d shells for valence
            | ("3s2p","1d") : 3 s, 2 p shells for core and 1 d shells for valence

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$set_atom_conf`
for direct access to the Python object.
