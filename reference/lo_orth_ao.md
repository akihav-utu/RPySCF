# Orthogonalize AOs (`pyscf.lo.orth_ao`)

Orthogonalize AOs R interface to the Python object `pyscf.lo.orth_ao`.

## Usage

``` r
lo_orth_ao(
  mf_or_mol,
  method = "meta_lowdin",
  pre_orth_ao = "ANO",
  s = NULL,
  adjust_phase = TRUE
)
```

## Arguments

- mf_or_mol:

  A molecule (`Mole`, e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)) or
  an SCF object (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)),
  of which `$mol` is used. An SCF object (run, with orbitals) is
  required for `method = "nao"`. \[Reconstructed based on pyscf source
  code, tested to work.\]

- method:

  str. One of \| lowdin : Symmetric orthogonalization \| meta-lowdin :
  Lowdin orth within core, valence, virtual space separately (JCTC,
  10, 3784) \| NAO. PySCF default: `"meta_lowdin"`.

- pre_orth_ao:

  numpy\$ndarray or basis str or basis dict. Basis functions may not
  have AO characters. This variable is the coefficients to restore AO
  characters for arbitrary basis. If a string of basis name (can be the
  filename of a basis set) or a dict of basis sets are given, they are
  interpreted as the reference basis (by default ANO basis) that the
  projection coefficients are generated based on. Skip this projection
  step by setting this variable to NULL. PySCF default: `"ANO"`.

- s:

  AO overlap matrix (the metric of the orthogonalization). With `NULL`
  it is computed from the molecule (for a periodic `Cell`, at the Gamma
  point). The columns of the result are orthonormal in this metric.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- adjust_phase:

  boolean. If set TRUE and if real-valued orbitals, the sign of diagonal
  orb coeff matrix is adjusted to positive. Defaul is TRUE. PySCF
  default: `TRUE`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.orth_ao` (copyright the PySCF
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

Docstring of `pyscf.lo.orth_ao` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Orthogonalize AOs

    Kwargs:
        method : str
            One of
            | lowdin : Symmetric orthogonalization
            | meta-lowdin : Lowdin orth within core, valence, virtual space separately
                            (JCTC, 10, 3784)
            | NAO

        pre_orth_ao: numpy$ndarray or basis str or basis dict
            Basis functions may not have AO characters. This variable is the
            coefficients to restore AO characters for arbitrary basis. If a
            string of basis name (can be the filename of a basis set) or a
            dict of basis sets are given, they are interpreted as the
            reference basis (by default ANO basis) that the projection
            coefficients are generated based on.  Skip this projection step by
            setting this variable to NULL.

        adjust_phase : boolean
            If set TRUE and if real-valued orbitals, the sign of diagonal orb coeff matrix
            is adjusted to positive. Defaul is TRUE.

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers; `pyscf_import("lo")$orth_ao` for
direct access to the Python object.
