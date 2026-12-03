# Convert the 2e integrals (in Chemist's notation) between different level of... (`pyscf.ao2mo.restore`)

Convert the 2e integrals (in Chemist's notation) between different level
of permutation symmetry (8-fold, 4-fold, or no symmetry) R interface to
the Python object `pyscf.ao2mo.restore`.

## Usage

``` r
ao2mo_restore(symmetry, eri, norb, tao = NULL)
```

## Arguments

- symmetry:

  int or str. code to present the target symmetry of 2e integrals \|
  's8' or '8' or 8 : 8-fold symmetry \| 's4' or '4' or 4 : 4-fold
  symmetry \| 's1' or '1' or 1 : no symmetry \| 's2ij' or '2ij' :
  symmetric ij pair for (ij\|kl) (TODO) \| 's2ij' or '2kl' : symmetric
  kl pair for (ij\|kl) (TODO) Note the 4-fold symmetry requires (ij\|kl)
  == (ij\|lk) == (ij\|lk) while (ij\|kl) != (kl\|ij) is not required.

- eri:

  ndarray. The symmetry of eri is determined by the size of eri and norb

- norb:

  int. The symmetry of eri is determined by the size of eri and norb

- tao:

  Not used by the function; accepted for compatibility. \[Reconstructed
  based on pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

ndarray. The shape depends on the target symmetry.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.ao2mo.restore` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `symmetry`, `norb` are sent as Python `int`. R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.ao2mo.restore` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Convert the 2e integrals (in Chemist's notation) between different
    level of permutation symmetry (8-fold, 4-fold, or no symmetry)

    Args:
        symmetry : int or str
            code to present the target symmetry of 2e integrals

            | 's8' or '8' or 8 : 8-fold symmetry
            | 's4' or '4' or 4 : 4-fold symmetry
            | 's1' or '1' or 1 : no symmetry
            | 's2ij' or '2ij' : symmetric ij pair for (ij|kl) (TODO)
            | 's2ij' or '2kl' : symmetric kl pair for (ij|kl) (TODO)

            Note the 4-fold symmetry requires (ij|kl) == (ij|lk) == (ij|lk)
            while (ij|kl) != (kl|ij) is not required.

        eri : ndarray
            The symmetry of eri is determined by the size of eri and norb
        norb : int
            The symmetry of eri is determined by the size of eri and norb

    Returns:
        ndarray.  The shape depends on the target symmetry.

            | 8 : (norb*(norb+1)/2)*(norb*(norb+1)/2+1)/2
            | 4 : (norb*(norb+1)/2, norb*(norb+1)/2)
            | 1 : (norb, norb, norb, norb)

    Examples:

    > library(RPySCF)
    > library(RPySCF)
    > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
    > eri <- mol$intor("int2e")
    > eri1 <- ao2mo_restore(1L, eri, mol$nao_nr())
    > eri4 <- ao2mo_restore(4L, eri, mol$nao_nr())
    > eri8 <- ao2mo_restore(8L, eri, mol$nao_nr())
    > print(dim(eri1))
    (7, 7, 7, 7)
    > print(dim(eri1))
    (28, 28)
    > print(dim(eri1))
    (406,)

## See also

[`pyscf.ao2mo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.ao2mo.md)
for an overview of all `ao2mo` wrappers; `pyscf_import("ao2mo")$restore`
for direct access to the Python object.
