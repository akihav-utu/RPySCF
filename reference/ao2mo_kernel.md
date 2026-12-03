# Transfer arbitrary spherical AO integrals to MO integrals, for given orbitals or four... (`pyscf.ao2mo.kernel`)

Transfer arbitrary spherical AO integrals to MO integrals, for given
orbitals or four sets of orbitals. See also `ao2mo_full` and
`ao2mo_general`. R interface to the Python object `pyscf.ao2mo.kernel`.
The same Python object is also available as `get_mo_eri` (R:
`ao2mo_get_mo_eri`).

## Usage

``` r
ao2mo_kernel(
  eri_or_mol,
  mo_coeffs,
  erifile = NULL,
  dataname = "eri_mo",
  intor = "int2e",
  ...
)

ao2mo_get_mo_eri(
  eri_or_mol,
  mo_coeffs,
  erifile = NULL,
  dataname = "eri_mo",
  intor = "int2e",
  ...
)
```

## Arguments

- eri_or_mol:

  ndarray or Mole object. If AO integrals are given as ndarray, it can
  be either 8-fold or 4-fold symmetry. The integral transformation are
  computed incore (ie all intermediate are held in memory). If Mole
  object is given, AO integrals are generated on the fly and outcore
  algorithm is used (ie intermediate data are held on disk).

- mo_coeffs:

  an np array or a list of arrays. A matrix of orbital coefficients if
  it is a numpy ndarray; Or four sets of orbital coefficients if it is a
  list of arrays, corresponding to the four indices of (ij\|kl).

- erifile:

  str or h5py File or h5py Group object. \*Note\* this argument is
  effective when eri_or_mol is Mole object. The file to store the
  transformed integrals. If not given, the return value is an array (in
  memory) of the transformed integrals. PySCF default: `NULL`.

- dataname:

  str. \*Note\* this argument is effective when eri_or_mol is Mole
  object. The dataset name in the erifile (ref the hierarchy of HDF5
  format http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html). By
  assigning different dataname, the existed integral file can be reused.
  If the erifile contains the dataname, the new integrals data will
  overwrite the old one. PySCF default: `"eri_mo"`.

- intor:

  str. \*Note\* this argument is effective when eri_or_mol is Mole
  object. Name of the 2-electron integral. Ref to `getints_by_shell` for
  the complete list of available 2-electron integral names. PySCF
  default: `"int2e"`.

- ...:

  Further arguments passed to the Python function.

## Value

If eri_or_mol is array or erifile is not give, the function returns 2D
array (or 3D array, if comp \> 1) of transformed MO integrals. The MO
integrals may at most have 4-fold symmetry (if the four sets of orbitals
are identical) or may not have the permutation symmetry (controlled by
the kwargs compact). Otherwise, return the file/fileobject where the MO
integrals are saved.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.ao2mo.kernel` (copyright the PySCF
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

Docstring of `pyscf.ao2mo.kernel` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Transfer arbitrary spherical AO integrals to MO integrals, for given
    orbitals or four sets of orbitals.  See also ao2mo_full and ao2mo_general.

    Args:
        eri_or_mol : ndarray or Mole object
            If AO integrals are given as ndarray, it can be either 8-fold or
            4-fold symmetry.  The integral transformation are computed incore
            (ie all intermediate are held in memory).
            If Mole object is given, AO integrals are generated on the fly and
            outcore algorithm is used (ie intermediate data are held on disk).
        mo_coeffs : an np array or a list of arrays
            A matrix of orbital coefficients if it is a numpy ndarray; Or four
            sets of orbital coefficients if it is a list of arrays,
            corresponding to the four indices of (ij|kl).

    Kwargs:
        erifile : str or h5py File or h5py Group object
            *Note* this argument is effective when eri_or_mol is Mole object.
            The file to store the transformed integrals.  If not given, the
            return value is an array (in memory) of the transformed integrals.
        dataname : str
            *Note* this argument is effective when eri_or_mol is Mole object.
            The dataset name in the erifile (ref the hierarchy of HDF5 format
            http://www.hdfgroup.org/HDF5/doc1.6/UG/09_Groups.html).  By assigning
            different dataname, the existed integral file can be reused.  If
            the erifile contains the dataname, the new integrals data will
            overwrite the old one.
        intor : str
            *Note* this argument is effective when eri_or_mol is Mole object.
            Name of the 2-electron integral.  Ref to getints_by_shell
            for the complete list of available 2-electron integral names
        aosym : int or str
            *Note* this argument is effective when eri_or_mol is Mole object.
            Permutation symmetry for the AO integrals

            | 4 or '4' or 's4': 4-fold symmetry (default)
            | '2ij' or 's2ij' : symmetry between i, j in (ij|kl)
            | '2kl' or 's2kl' : symmetry between k, l in (ij|kl)
            | 1 or '1' or 's1': no symmetry
            | 'a4ij' : 4-fold symmetry with anti-symmetry between i, j in (ij|kl) (TODO)
            | 'a4kl' : 4-fold symmetry with anti-symmetry between k, l in (ij|kl) (TODO)
            | 'a2ij' : anti-symmetry between i, j in (ij|kl) (TODO)
            | 'a2kl' : anti-symmetry between k, l in (ij|kl) (TODO)

        comp : int
            *Note* this argument is effective when eri_or_mol is Mole object.
            Components of the integrals, e.g. int2e_ip_sph has 3 components.
        max_memory : float or int
            *Note* this argument is effective when eri_or_mol is Mole object.
            The maximum size of cache to use (in MB), large cache may **not**
            improve performance.
        ioblk_size : float or int
            *Note* this argument is effective when eri_or_mol is Mole object.
            The block size for IO, large block size may **not** improve performance
        verbose : int
            Print level
        compact : bool
            When compact is TRUE, depending on the four orbital sets, the
            returned MO integrals has (up to 4-fold) permutation symmetry.
            If it's FALSE, the function will abandon any permutation symmetry,
            and return the "plain" MO integrals

    Returns:
        If eri_or_mol is array or erifile is not give,  the function returns 2D
        array (or 3D array, if comp > 1) of transformed MO integrals.  The MO
        integrals may at most have 4-fold symmetry (if the four sets of orbitals
        are identical) or may not have the permutation symmetry (controlled by
        the kwargs compact).
        Otherwise, return the file/fileobject where the MO integrals are saved.


    Examples:

    > library(RPySCF)
    > h5py <- reticulate::import("h5py")
    > view <- function(h5file, dataname = "eri_mo") {
    +   f5 <- h5py$File(h5file, "r")
    +   on.exit(f5$close())
    +   cat(sprintf("dataset %s, shape %s\n",
    +       paste(reticulate::iterate(f5$keys()), collapse = ", "),
    +       paste(f5[[dataname]]$shape, collapse = " x ")))
    + }
    > mol <- gto_M(atom = "O 0 0 0; H 0 1 0; H 0 0 1", basis = "sto3g")
    > mo1 <- matrix(runif(mol$nao_nr() * 10), mol$nao_nr(), 10)
    > mo2 <- matrix(runif(mol$nao_nr() * 8), mol$nao_nr(), 8)
    > mo3 <- matrix(runif(mol$nao_nr() * 6), mol$nao_nr(), 6)
    > mo4 <- matrix(runif(mol$nao_nr() * 4), mol$nao_nr(), 4)

    > eri1 <- ao2mo_kernel(mol, mo1)
    > print(dim(eri1))
    (55, 55)

    > eri <- mol$intor("int2e_sph", aosym = "s8")
    > eri1 <- ao2mo_kernel(eri, mo1, compact = FALSE)
    > print(dim(eri1))
    (100, 100)

    > ao2mo_kernel(mol, mo1, erifile = "full.h5")
    > view("full.h5")
    dataset ['eri_mo'], shape (55, 55)

    > ao2mo_kernel(mol, mo1, "full.h5", dataname = "new", compact = FALSE)
    > view("full.h5", "new")
    dataset ['eri_mo', 'new'], shape (100, 100)

    > ao2mo_kernel(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
    > view("full.h5")
    dataset ['eri_mo', 'new'], shape (3, 100, 100)

    > ao2mo_kernel(mol, mo1, "full.h5", intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
    > view("full.h5")
    dataset ['eri_mo', 'new'], shape (3, 100, 55)

    > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo4))
    > print(dim(eri1))
    (80, 24)

    > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo3))
    > print(dim(eri1))
    (80, 21)

    > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo3, mo3), compact = FALSE)
    > print(dim(eri1))
    (80, 36)

    > eri1 <- ao2mo_kernel(eri, list(mo1, mo1, mo2, mo2))
    > print(dim(eri1))
    (55, 36)

    > eri1 <- ao2mo_kernel(eri, list(mo1, mo2, mo1, mo2))
    > print(dim(eri1))
    (80, 80)

    > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo4), "oh2.h5")
    > view("oh2.h5")
    dataset ['eri_mo'], shape (80, 24)

    > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo3), "oh2.h5")
    > view("oh2.h5")
    dataset ['eri_mo'], shape (80, 21)

    > ao2mo_kernel(mol, list(mo1, mo2, mo3, mo3), "oh2.h5", compact = FALSE)
    > view("oh2.h5")
    dataset ['eri_mo'], shape (80, 36)

    > ao2mo_kernel(mol, list(mo1, mo1, mo2, mo2), "oh2.h5")
    > view("oh2.h5")
    dataset ['eri_mo'], shape (55, 36)

    > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5", dataname = "new")
    > view("oh2.h5", "new")
    dataset ['eri_mo', 'new'], shape (55, 55)

    > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
    +     intor = "int2e_ip1_sph", aosym = "s1", comp = 3L)
    > view("oh2.h5")
    dataset ['eri_mo', 'new'], shape (3, 100, 100)

    > ao2mo_kernel(mol, list(mo1, mo1, mo1, mo1), "oh2.h5",
    +     intor = "int2e_ip1_sph", aosym = "s2kl", comp = 3L)
    > view("oh2.h5")
    dataset ['eri_mo', 'new'], shape (3, 100, 55)

## See also

[`pyscf.ao2mo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.ao2mo.md)
for an overview of all `ao2mo` wrappers; `pyscf_import("ao2mo")$kernel`
for direct access to the Python object.
