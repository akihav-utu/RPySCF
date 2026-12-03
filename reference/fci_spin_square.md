# General spin square operator (`pyscf.fci.spin_square`)

General spin square operator. R interface to the Python object
`pyscf.fci.spin_square`.

## Usage

``` r
fci_spin_square(
  fcivec,
  norb,
  nelec,
  mo_coeff = NULL,
  ovlp = 1L,
  fcisolver = NULL
)
```

## Arguments

- fcivec:

  CI coefficient matrix of the wavefunction (alpha strings in rows, beta
  strings in columns), e.g. the CI vector from an FCI solver or `mc$ci`
  of a CASCI/CASSCF object. Returns a list: the expectation value of S^2
  and the multiplicity 2S + 1. \[Reconstructed based on pyscf source
  code, tested to work.\]

- norb:

  Integer. Number of (active) orbitals spanned by `fcivec`.
  \[Reconstructed based on pyscf source code, tested to work.\]

- nelec:

  Number of electrons in the orbitals of `fcivec`: one integer (split
  into alpha and beta electrons, with the extra electron alpha for an
  odd number) or an integer vector `c(nalpha, nbeta)`. \[Reconstructed
  based on pyscf source code, tested to work.\]

- mo_coeff:

  Orbital coefficients of the alpha and beta orbitals of `fcivec` (AOs
  in rows, the `norb` orbitals in columns): a list of two matrices
  (alpha, beta) or one matrix for both. Only their overlaps enter
  (computed with `ovlp`), which matters when alpha and beta orbitals
  differ (UHF-based CI). `NULL` means orthonormal, identical alpha and
  beta orbitals. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- ovlp:

  AO overlap matrix used to compute the overlaps of the orbitals in
  `mo_coeff` (e.g. `mol$intor_symmetric("int1e_ovlp")`); a number
  instead of a matrix means the AO basis is treated as orthonormal
  (overlaps `t(Ca) %*% Cb`). \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `1L`.

- fcisolver:

  FCI solver object (e.g. from
  [`fci_solver`](https://akihav-utu.github.io/RPySCF/reference/fci_solver.md))
  whose `make_rdm12s` method gives the 1- and 2-particle density
  matrices of `fcivec`; `NULL` uses the general (spin-unrestricted) FCI
  code. \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.fci.spin_square` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `ovlp` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.fci.spin_square` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    General spin square operator.

    ... math::

        <CI|S_+*S_-|CI> &= n_\alpha + \delta_{ik}\delta_{jl}Gamma_{i\alpha k\beta ,j\beta l\alpha } \\
        <CI|S_-*S_+|CI> &= n_\beta + \delta_{ik}\delta_{jl}Gamma_{i\beta k\alpha ,j\alpha l\beta } \\
        <CI|S_z*S_z|CI> &= \delta_{ik}\delta_{jl}(Gamma_{i\alpha k\alpha ,j\alpha l\alpha }
                         - Gamma_{i\alpha k\alpha ,j\beta l\beta }
                         - Gamma_{i\beta k\beta ,j\alpha l\alpha}
                         + Gamma_{i\beta k\beta ,j\beta l\beta})
                         + (n_\alpha+n_\beta)/4

    Given the overlap between non-degenerate alpha and beta orbitals, this
    function can compute the expectation value spin square operator for
    UHF-FCI wavefunction

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$spin_square`
for direct access to the Python object.
