# Treutler atomic radii adjust function: \[JCP 102, 346 (1995); DOI:10.1063/1.469408\] (`pyscf.dft.treutler_atomic_radii_adjust`)

Treutler atomic radii adjust function: \[JCP 102, 346 (1995);
DOI:10.1063/1.469408\] R interface to the Python object
`pyscf.dft.treutler_atomic_radii_adjust`.

## Usage

``` r
dft_treutler_atomic_radii_adjust(mol, atomic_radii)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- atomic_radii:

  Numeric 1-d array of atomic radii indexed by nuclear charge: the
  radius of the element with charge Z is at 0-based position Z (R
  element Z + 1), e.g. a numeric vector `r` (sent to Python as a 1-d
  array). Only the ratios of the square roots of the radii of the atoms
  of `mol` enter the Treutler size adjustment g + a (1 - g^2) of the
  returned function, with a = (s_j/s_i - s_i/s_j)/4 limited to \[-0.5,
  0.5\], s = sqrt(R), for atoms i, j (0-based). \[Reconstructed based on
  pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.treutler_atomic_radii_adjust`
(copyright the PySCF developers, Apache License 2.0; original
documentation at <https://pyscf.org>), with Python names and calls
written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.dft.treutler_atomic_radii_adjust` (PySCF 2.15.0),
with the Python names and calls in it written in R.


    Treutler atomic radii adjust function: [JCP 102, 346 (1995); DOI:10.1063/1.469408]

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers;
`pyscf_import("dft")$treutler_atomic_radii_adjust` for direct access to
the Python object.
