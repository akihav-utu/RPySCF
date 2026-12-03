# The PySCF module ci: Configuration interaction (CISD)

The Python module `pyscf.ci` itself is loaded with `pyscf_import("ci")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.ci` has an R wrapper named
`ci_<Python name>` (6 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md),
[`ci_GCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_GCISD.md)
and
[`ci_QCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_QCISD.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md):

  restricted CISD.

- [`ci_GCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_GCISD.md):

  Generalized (spin-orbital) CISD.

- [`ci_QCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_QCISD.md):

  restricted QCISD.

- [`ci_RCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_RCISD.md):

  Restricted CISD.

- [`ci_RQCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_RQCISD.md):

  restricted QCISD.

- [`ci_UCISD`](https://akihav-utu.github.io/RPySCF/reference/ci_UCISD.md):

  Unrestricted CISD.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("ci.cisd")`: `cisd`, `gcisd`, `ucisd`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
