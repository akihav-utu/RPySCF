# Check whether ecp keywords are presented in pp and whether pp keywords are presented... (`pyscf.gto.classify_ecp_pseudo`)

Check whether ecp keywords are presented in pp and whether pp keywords
are presented in ecp. The return (ecp, pp) should have only the ecp
keywords and pp keywords in each dict. The "misplaced" ecp/pp keywords
have the lowest priority. E.g., if an atom is defined in ecp, the same
ecp atom found in pp does NOT replace the definition in ecp, and vise
versa. R interface to the Python object `pyscf.gto.classify_ecp_pseudo`.

## Usage

``` r
gto_classify_ecp_pseudo(mol, ecp, pp)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ecp:

  ECP input as for `mol$ecp`: one name (character) or a named list
  mapping element symbols to ECP names or data. Entries that are GTH
  pseudopotential names (e.g. `"gth-pade"`) are moved to the returned
  pseudopotential part (a single name becomes `list(default = name)`). A
  moved entry does not replace an element that `pp` already defines.
  \[Taken from pyscf help prose\]

- pp:

  Pseudopotential input as for `mol$pseudo`: one name (character) or a
  named list mapping element symbols to names or data. Entries that are
  ECP names (e.g. `"lanl2dz"`) are moved to the returned ECP part; a
  moved entry does not replace an element that `ecp` already defines.
  The result is `list(ecp, pp)`. \[Taken from pyscf help prose\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.classify_ecp_pseudo` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.classify_ecp_pseudo` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    Check whether ecp keywords are presented in pp and whether pp keywords are
    presented in ecp.  The return (ecp, pp) should have only the ecp keywords and
    pp keywords in each dict.
    The "misplaced" ecp/pp keywords have the lowest priority. E.g., if an atom
    is defined in ecp, the same ecp atom found in pp does NOT replace the
    definition in ecp, and vise versa.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$classify_ecp_pseudo` for direct
access to the Python object.
