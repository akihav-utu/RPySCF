# Direct inversion in the iterative subspace method (`pyscf.scf.CDIIS`)

Direct inversion in the iterative subspace method. R interface to the
Python object `pyscf.scf.CDIIS`. The same Python object is also
available as `DIIS` (R: `scf_DIIS`).

## Usage

``` r
scf_CDIIS(mf = NULL, filename = NULL, Corth = NULL, ...)

scf_DIIS(mf = NULL, filename = NULL, Corth = NULL, ...)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and
  [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md)
  need a Hartree-Fock object (an error for a Kohn-Sham one; convert it
  with `mf$to_hf()`). \[Reconstructed based on pyscf source code, tested
  to work.\]. PySCF default: `NULL`.

- filename:

  Character. Name of an HDF5 file to which the DIIS vectors and error
  vectors are written during the SCF iterations, so that the DIIS state
  can be restored later with the `$restore()` method of a DIIS object.
  With `NULL` they are kept in memory (very large ones in a temporary
  file). \[Reconstructed based on pyscf source code, tested to work.\].
  PySCF default: `NULL`.

- Corth:

  Matrix of orbital coefficients (AOs in rows) of an orthonormal basis,
  e.g. `mf$mo_coeff`, in which the DIIS error vector t(C) (FDS - SDF) C
  is formed (F Fock, D density, S overlap matrix). With `NULL` the error
  vector FDS - SDF is formed in the AO basis. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.scf.diis.CDIIS` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.CDIIS` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mf`, `filename`, `Corth` and then sets
the attributes given in `...`, the same as
`scf$CDIIS(mf, filename, Corth)$set(...)`. Attributes that hold an `int`
in PySCF also receive whole numbers as `int`. R matrices are sent as
C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.scf.diis.CDIIS` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$get_num_vec`
reconstructed from the PySCF source code and tested to work.)

- `$get_num_vec()`:

  Returns the number of DIIS vectors currently stored (the head index
  when `rollback` is set).

- `$update(s, d, f, ...)`:

  Extrapolate vector

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `space`:

  int. DIIS subspace size. The maximum number of the vectors to be
  stored. (Installed default: `8`.)

- `Corth`:

  (Installed default: `NULL`.)

- `damp`:

  (Installed default: `0`.)

- `filename`:

  (Installed default: `NULL`.)

- `incore`:

  (Installed default: `FALSE`.)

- `min_space`:

  (Installed default: `1`.)

- `rollback`:

  (Installed default: `0`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.scf.CDIIS` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Direct inversion in the iterative subspace method.

    Attributes:
        space : int
            DIIS subspace size. The maximum number of the vectors to be stored.
        min_space
            The minimal size of subspace before DIIS extrapolation.

    Functions:
        update(x, xerr=NULL) :
            If xerr the error vector is given, this function will push the target
            vector and error vector in the DIIS subspace, and use the error vector
            to extrapolate the vector and return the extrapolated vector.
            If xerr is NULL, this function will take the difference between
            the current given vector and the last given vector as the error
            vector to extrapolate the vector.

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "ccpvdz")
    > mf <- scf_RHF(mol)
    > h <- mf$get_hcore()
    > s <- mf$get_ovlp()
    > res <- mf$eig(h, s)
    > e <- res[[1]]
    > c <- res[[2]]
    > occ <- mf$get_occ(e, c)
    > # DIIS without error vector
    > adiis <- lib$diis$DIIS()
    > for (i in 0:6) {
    +   dm <- mf$make_rdm1(c, occ)
    +   f <- h + mf$get_veff(mol, dm)
    +   if (i > 1L) {
    +     f <- adiis$update(f)
    +   }
    +   res <- mf$eig(f, s)
    +   e <- res[[1]]
    +   c <- res[[2]]
    +   cat(sprintf("E_%d = %.12f", i, mf$energy_tot(dm, h, mf$get_veff(mol,
    +       dm))), "\n", sep = "")
    + }
    E_0 = -1.050329433306
    E_1 = -1.098566175145
    E_2 = -1.100103795287
    E_3 = -1.100152104615
    E_4 = -1.100153706922
    E_5 = -1.100153764848
    E_6 = -1.100153764878

    > # Take Hartree-Fock gradients as the error vector
    > adiis <- lib$diis$DIIS()
    > for (i in 0:6) {
    +   dm <- mf$make_rdm1(c, occ)
    +   f <- h + mf$get_veff(mol, dm)
    +   if (i > 1L) {
    +     f <- adiis$update(f, mf$get_grad(c, occ, f))
    +   }
    +   res <- mf$eig(f, s)
    +   e <- res[[1]]
    +   c <- res[[2]]
    +   cat(sprintf("E_%d = %.12f", i, mf$energy_tot(dm, h, mf$get_veff(mol,
    +       dm))), "\n", sep = "")
    + }
    E_0 = -1.050329433306
    E_1 = -1.098566175145
    E_2 = -1.100103795287
    E_3 = -1.100152104615
    E_4 = -1.100153763813
    E_5 = -1.100153764878
    E_6 = -1.100153764878

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$CDIIS` for direct access to the
Python object.
