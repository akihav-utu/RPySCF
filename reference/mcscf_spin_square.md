# Spin square of the UHF-CASSCF wavefunction (`pyscf.mcscf.spin_square`)

Spin square of the UHF-CASSCF wavefunction R interface to the Python
object `pyscf.mcscf.spin_square`.

## Usage

``` r
mcscf_spin_square(casscf, mo_coeff = NULL, ci = NULL, ovlp = NULL)
```

## Arguments

- casscf:

  A CASCI or CASSCF object after a calculation. Spin-restricted: \<S^2\>
  of the active-space CI vector alone. UHF-based
  ([`mcscf_UCASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASSCF.md),
  [`mcscf_UCASCI`](https://akihav-utu.github.io/RPySCF/reference/mcscf_UCASCI.md)):
  core and active contributions, including the overlap of alpha and beta
  orbitals. Returns a list: \<S^2\> and the multiplicity 2S + 1.
  \[Reconstructed based on pyscf source code, tested to work.\]

- mo_coeff:

  Used only for UHF-based objects: a list of two orbital coefficient
  matrices (alpha, beta); `NULL` uses `casscf$mo_coeff`. Ignored for
  spin-restricted objects. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- ci:

  CI vector of the active space (for UHF-based objects also a list of CI
  vectors, one value per state is then returned); `NULL` uses
  `casscf$ci`. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- ovlp:

  Used only for UHF-based objects: AO overlap matrix; `NULL` uses the
  overlap matrix of the SCF object (`` casscf$`_scf`$get_ovlp() ``).
  Ignored for spin-restricted objects. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

## Value

A list of two floats. The first is the expectation value of S^2. The
second is the corresponding 2S+1

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcscf.spin_square` (copyright the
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

Docstring of `pyscf.mcscf.spin_square` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Spin square of the UHF-CASSCF wavefunction

    Returns:
        A list of two floats.  The first is the expectation value of S^2.
        The second is the corresponding 2S+1

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "O 0 0 0; O 0 0 1", basis = "sto-3g", spin = 2L, verbose = 0L)
    > mf <- scf_UHF(mol)
    > res <- mf$scf()
    > mc <- mcscf_CASSCF(mf, 4L, 6L)
    > res <- mc$kernel()
    > ss <- mcscf_spin_square(mc)
    > cat(sprintf("S^2 = %.7f, 2S+1 = %.7f\n", ss[[1]], ss[[2]]))
    S^2 = 3.9831589, 2S+1 = 4.1149284

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$spin_square` for direct access to the Python
object.
