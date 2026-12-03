# Density fitting for a CASCI or CASSCF object (`pyscf.mcscf.density_fit`)

Returns a density-fitted version of a CASCI/CASSCF object (calls
`mc$density_fit(auxbasis, with_df)`): the two-electron integrals and the
J/K matrices are computed with density-fitting integrals.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.density_fit`.

## Usage

``` r
mcscf_density_fit(mc, auxbasis = NULL, with_df = NULL)
```

## Arguments

- mc:

  A CASCI or CASSCF object, e.g. from
  [`mcscf_CASSCF`](https://akihav-utu.github.io/RPySCF/reference/mcscf_CASSCF.md).
  \[Reconstructed based on pyscf source code, tested to work.\]

- auxbasis:

  Auxiliary basis for density fitting: a basis name (character) or a
  basis specification in the same format as `mol$basis`. If `NULL`, a
  predefined auxiliary basis for the AO basis is used when available,
  otherwise an even-tempered basis. If the SCF object of `mc` is
  density-fitted with the same (or no requested) auxiliary basis, its DF
  object is reused. \[Taken from pyscf help prose\]. PySCF default:
  `NULL`.

- with_df:

  A density-fitting object (e.g. from
  [`df_DF`](https://akihav-utu.github.io/RPySCF/reference/df_DF.md))
  that provides the DF integrals. If `NULL`, the DF object of the SCF
  object of `mc` is reused when it matches `auxbasis`, otherwise a new
  one is built for `mc$mol` with `auxbasis`. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.density_fit`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$density_fit` for direct access to the Python
object.
