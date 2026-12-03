# The PySCF module dft: Density functional theory (Kohn-Sham)

The Python module `pyscf.dft` itself is loaded with
`pyscf_import("dft")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.dft` has an R wrapper named
`dft_<Python name>` (32 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`dft_DKS`](https://akihav-utu.github.io/RPySCF/reference/dft_DKS.md),
[`dft_GKS`](https://akihav-utu.github.io/RPySCF/reference/dft_GKS.md)
and
[`dft_GKS3C`](https://akihav-utu.github.io/RPySCF/reference/dft_GKS3C.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`dft_DKS`](https://akihav-utu.github.io/RPySCF/reference/dft_DKS.md):

  Kramers unrestricted Dirac-Kohn-Sham.

- [`dft_GKS`](https://akihav-utu.github.io/RPySCF/reference/dft_GKS.md):

  Generalized Kohn-Sham.

- [`dft_GKS3C`](https://akihav-utu.github.io/RPySCF/reference/dft_GKS3C.md):

  Generalized Kohn-ShamCreate a GKS object with the composite 3c method
  applied.

- [`dft_Grids`](https://akihav-utu.github.io/RPySCF/reference/dft_Grids.md):

  Atomic grids for DFT numerical integration.

- [`dft_KohnShamDFT`](https://akihav-utu.github.io/RPySCF/reference/dft_KohnShamDFT.md):

  Kohn-Sham DFT mixin class.

- [`dft_KS`](https://akihav-utu.github.io/RPySCF/reference/dft_KS.md),
  [`dft_DFT`](https://akihav-utu.github.io/RPySCF/reference/dft_KS.md):

  A wrap function to create DFT object (RKS or UKS).

- [`dft_RDKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RDKS.md):

  Kramers restricted Dirac-Kohn-Sham.

- [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md):

  Restricted Kohn-Sham SCF base class.

- [`dft_RKS3C`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS3C.md):

  Restricted Kohn-Sham SCF base class.

- [`dft_RKSpU`](https://akihav-utu.github.io/RPySCF/reference/dft_RKSpU.md):

  DFT+U for RKS.

- [`dft_ROKS`](https://akihav-utu.github.io/RPySCF/reference/dft_ROKS.md):

  Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the
  usage of the...

- [`dft_ROKS3C`](https://akihav-utu.github.io/RPySCF/reference/dft_ROKS3C.md):

  Restricted open-shell Kohn-Sham See pyscf/dft/rks.py RKS class for the
  usage of the...

- [`dft_UDKS`](https://akihav-utu.github.io/RPySCF/reference/dft_UDKS.md):

  Kramers unrestricted Dirac-Kohn-Sham.

- [`dft_UKS`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS.md):

  Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of
  the attributes.

- [`dft_UKS3C`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS3C.md):

  Unrestricted Kohn-Sham See pyscf/dft/rks.py RKS class for document of
  the...

- [`dft_UKSpU`](https://akihav-utu.github.io/RPySCF/reference/dft_UKSpU.md):

  UKSpU class adapted for PBCs with k-point sampling.

- [`dft_X2C`](https://akihav-utu.github.io/RPySCF/reference/dft_X2C.md),
  [`dft_X2C_KS`](https://akihav-utu.github.io/RPySCF/reference/dft_X2C.md):

  X2C Kohn-Sham.

## Functions

- [`dft_becke_atomic_radii_adjust`](https://akihav-utu.github.io/RPySCF/reference/dft_becke_atomic_radii_adjust.md):

  Becke atomic radii adjust function.

- [`dft_delley`](https://akihav-utu.github.io/RPySCF/reference/dft_delley.md):

  B.

- [`dft_density_fit`](https://akihav-utu.github.io/RPySCF/reference/dft_density_fit.md):

  Given SCF/MCSCF or post-HF object, use density fitting technique to
  approximate the 2e...

- [`dft_gauss_chebyshev`](https://akihav-utu.github.io/RPySCF/reference/dft_gauss_chebyshev.md):

  Gauss-Chebyshev \[JCP 108, 3226 (1998); DOI:10.1063/1.475719) radial
  grids.

- [`dft_mura_knowles`](https://akihav-utu.github.io/RPySCF/reference/dft_mura_knowles.md):

  Mura-Knowles \[JCP 104, 9848 (1996); DOI:10.1063/1.471749\] log3
  quadrature radial grids.

- [`dft_nwchem_prune`](https://akihav-utu.github.io/RPySCF/reference/dft_nwchem_prune.md):

  NWChem.

- [`dft_original_becke`](https://akihav-utu.github.io/RPySCF/reference/dft_original_becke.md):

  Becke, JCP 88, 2547 (1988); DOI:10.1063/1.454033.

- [`dft_sg1_prune`](https://akihav-utu.github.io/RPySCF/reference/dft_sg1_prune.md):

  SG1, CPL, 209, 506.

- [`dft_stratmann`](https://akihav-utu.github.io/RPySCF/reference/dft_stratmann.md):

  Stratmann, Scuseria, Frisch.

- [`dft_treutler_ahlrichs`](https://akihav-utu.github.io/RPySCF/reference/dft_treutler_ahlrichs.md),
  [`dft_treutler`](https://akihav-utu.github.io/RPySCF/reference/dft_treutler_ahlrichs.md):

  Treutler-Ahlrichs \[JCP 102, 346 (1995); DOI:10.1063/1.469408\] (M4)
  radial grids.

- [`dft_treutler_atomic_radii_adjust`](https://akihav-utu.github.io/RPySCF/reference/dft_treutler_atomic_radii_adjust.md):

  Treutler atomic radii adjust function: \[JCP 102, 346 (1995);
  DOI:10.1063/1.469408\].

- [`dft_treutler_prune`](https://akihav-utu.github.io/RPySCF/reference/dft_treutler_prune.md):

  Treutler-Ahlrichs.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("dft.LebedevGrid")`: `LebedevGrid`, `dft3c`, `dks`,
`gen_grid`, `gks`, `gks_symm`, `grid`, `libxc`, `numint`, `numint2c`,
`r_numint`, `radi`, `rks`, `rks_symm`, `rkspu`, `roks`, `uks`,
`uks_symm`, `ukspu`, `xc`, `xc_deriv`, `xcfun`.

## Constants

Module-level constants, read as `pyscf_import("dft")$NAME`:
`BRAGG_RADII`, `COVALENT_RADII`, `XC`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
