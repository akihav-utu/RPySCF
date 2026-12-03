# Nuclear charge of an element (`pyscf.gto.charge`)

Returns the nuclear charge (atomic number) of an element given by its
symbol, e.g. `"O"` gives 8; ghost atoms (symbols starting with `"GHOST"`
or `"X"`, except `"Xe"`) give 0. A number given as input is returned
unchanged. \[Reconstructed based on pyscf source code, tested to work.\]
R interface to the Python object `pyscf.gto.charge`.

## Usage

``` r
gto_charge(symb_or_chg)
```

## Arguments

- symb_or_chg:

  An element symbol (character, e.g. `"O"`, `"Ghost-O"` or `"X"`) or a
  nuclear charge (number). A number is returned unchanged.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.gto.charge`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$charge` for direct access to the
Python object.
