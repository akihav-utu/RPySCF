# The PySCF module cc: Coupled-cluster methods

The Python module `pyscf.cc` itself is loaded with `pyscf_import("cc")`;
any of its attributes is then reached with `$` and its Python name.

## Details

Every public function and class of `pyscf.cc` has an R wrapper named
`cc_<Python name>` (13 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`cc_BCCD`](https://akihav-utu.github.io/RPySCF/reference/cc_BCCD.md),
[`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
and
[`cc_CCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSDT.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`cc_BCCD`](https://akihav-utu.github.io/RPySCF/reference/cc_BCCD.md):

  Brueckner coupled-cluster doubles (BCCD).

- [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md):

  restricted CCSD.

- [`cc_CCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSDT.md):

  RHF-CCSDT with T3 amplitudes stored only for the i \<= j \<= k index
  combinations.

- [`cc_CCSDTQ`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSDTQ.md):

  RHF-CCSDTQ with T4 amplitudes stored only for the i \<= j \<= k \<= l
  index combinations.

- [`cc_FNOCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_FNOCCSD.md):

  Frozen natural orbital CCSD.

- [`cc_GCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_GCCSD.md):

  Generalized (spin-orbital) CCSD.

- [`cc_QCISD`](https://akihav-utu.github.io/RPySCF/reference/cc_QCISD.md):

  restricted QCISD.

- [`cc_RCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSD.md):

  restricted CCSD.

- [`cc_RCCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDT.md):

  RHF-CCSDT with T3 amplitudes stored only for the i \<= j \<= k index
  combinations.

- [`cc_RCCSDTQ`](https://akihav-utu.github.io/RPySCF/reference/cc_RCCSDTQ.md):

  RHF-CCSDTQ with T4 amplitudes stored only for the i \<= j \<= k \<= l
  index combinations.

- [`cc_RQCISD`](https://akihav-utu.github.io/RPySCF/reference/cc_RQCISD.md):

  restricted QCISD.

- [`cc_UCCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_UCCSD.md):

  Unrestricted CCSD.

- [`cc_UCCSDT`](https://akihav-utu.github.io/RPySCF/reference/cc_UCCSDT.md):

  UHF-CCSDT with symmetry-unique T3 storage: - t3_aaa, t3_bbb: i \< j \<
  k, a \< b \< c -...

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("cc.addons")`: `addons`, `bccd`, `ccsd`,
`ccsd_lambda`, `ccsd_rdm`, `dfccsd`, `dfuccsd`, `eom_gccsd`,
`eom_rccsd`, `eom_uccsd`, `gccsd`, `gccsd_rdm`, `gintermediates`,
`qcisd`, `rccsd`, `rccsdt`, `rccsdt_highm`, `rccsdtq`, `rccsdtq_highm`,
`rintermediates`, `uccsd`, `uccsd_rdm`, `uccsdt`, `uccsdt_highm`,
`uintermediates`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
