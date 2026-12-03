# Project orbital coefficients from basis set 1 (C1 for mol1) to basis set 2 (C2 for mol2) (`pyscf.scf.project_mo_nr2nr`)

Project orbital coefficients from basis set 1 (C1 for mol1) to basis set
2 (C2 for mol2). R interface to the Python object
`pyscf.scf.project_mo_nr2nr`.

## Usage

``` r
scf_project_mo_nr2nr(mol1, mo1, mol2)
```

## Arguments

- mol1:

  Molecule of the input (basis set 1): A PySCF `Mole` object (molecule
  with atoms and basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- mo1:

  Orbital coefficients in the AO basis of `mol1` (AOs in rows): a
  matrix, or a list of matrices (e.g. alpha and beta) projected one by
  one. \[Reconstructed based on pyscf source code, tested to work.\]

- mol2:

  Molecule to project onto (basis set 2): A PySCF `Mole` object
  (molecule with atoms and basis set), e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.project_mo_nr2nr` (copyright the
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

Docstring of `pyscf.scf.project_mo_nr2nr` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Project orbital coefficients from basis set 1 (C1 for mol1) to basis
    set 2 (C2 for mol2).

    .. math::

        |\psi1\rangle = |AO1\rangle C1

        |\psi2\rangle = P |\psi1\rangle = |AO2\rangle S^{-1}\langle AO2| AO1\rangle> C1 = |AO2\rangle> C2

        C2 = S^{-1}\langle AO2|AO1\rangle C1

    Eigenvectors of the AO2 overlap matrix with eigenvalues smaller than
    scf_hf_overlap_zero_eigenvalue_threshold (default 1e-6) are removed
    from the projection (same threshold used by the SCF kernel to handle
    linear dependency in the overlap).

    There are three relevant functions:
    project_mo_nr2nr is the projection for non-relativistic (scalar) basis.
    project_mo_nr2r projects from non-relativistic to relativistic basis.
    project_mo_r2r  is the projection between relativistic (spinor) basis.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$project_mo_nr2nr` for direct access
to the Python object.
