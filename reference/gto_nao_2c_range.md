# Lower and upper boundary of contracted spinor basis functions associated with the... (`pyscf.gto.nao_2c_range`)

Lower and upper boundary of contracted spinor basis functions associated
with the given shell range R interface to the Python object
`pyscf.gto.nao_2c_range`.

## Usage

``` r
gto_nao_2c_range(mol, bas_id0, bas_id1)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- bas_id0:

  int. start shell id, 0-based

- bas_id1:

  int. stop shell id, 0-based

## Value

tuple of start basis function id and the stop function id

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.nao_2c_range` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `bas_id0`, `bas_id1` are sent as Python `int`. R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.nao_2c_range` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Lower and upper boundary of contracted spinor basis functions associated
    with the given shell range

    Args:
        mol :
            Mole object
        bas_id0 : int
            start shell id, 0-based
        bas_id1 : int
            stop shell id, 0-based

    Returns:
        tuple of start basis function id and the stop function id

    Examples:

    > mol <- gto_M(atom = "O 0 0 0; C 0 0 1", basis = "6-31g")
    > gto_nao_2c_range(mol, 2L, 4L)
    (4, 12)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$nao_2c_range` for direct access to
the Python object.
