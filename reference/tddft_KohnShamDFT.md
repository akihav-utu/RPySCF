# Kohn-Sham DFT mixin class (`pyscf.tddft.KohnShamDFT`)

Kohn-Sham DFT mixin class: the part shared by all Kohn-Sham objects
(restricted, unrestricted, relativistic). It adds the
exchange-correlation settings `xc`, `nlc`, `omega`, `grids` and
`nlcgrids` (see the arguments) and the methods to compute the XC energy
and potential. It cannot be created on its own: use
[`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md),
[`dft_UKS`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS.md),
[`dft_ROKS`](https://akihav-utu.github.io/RPySCF/reference/dft_ROKS.md),
[`dft_GKS`](https://akihav-utu.github.io/RPySCF/reference/dft_GKS.md) or
[`x2c_UKS`](https://akihav-utu.github.io/RPySCF/reference/x2c_UKS.md),
whose objects are all KohnShamDFT instances. `pyscf.dft.KohnShamDFT`,
`pyscf.tddft.KohnShamDFT` and `pyscf.tdscf.KohnShamDFT` are the same
Python class (`pyscf.dft.rks.KohnShamDFT`); in Python it is used with
`isinstance(mf, KohnShamDFT)` to tell DFT from Hartree-Fock objects.
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.tddft.KohnShamDFT`.

## Usage

``` r
tddft_KohnShamDFT(xc = "LDA,VWN", ...)
```

## Arguments

- xc:

  str. 'X_name,C_name' for the XC functional. Default is 'lda,vwn'.
  PySCF default: `"LDA,VWN"`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.dft.rks.KohnShamDFT` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.tddft.KohnShamDFT` and of the methods
of the returned object (copyright the PySCF developers, Apache License
2.0; original documentation at <https://pyscf.org>), with Python names
and calls written in R. RPySCF added the notes on calling from R, some
page titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `xc` and then sets the attributes given
in `...`, the same as `pyscf_import("tddft")$KohnShamDFT(xc)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.dft.rks.KohnShamDFT` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$check_sanity`,
`$define_xc_`, `$dump_flags`, `$reset`, `$to_gpu` reconstructed from the
PySCF source code and tested to work.)

- `$check_sanity()`:

  Runs the SCF sanity checks and also warns when a nonlocal (VV10)
  functional is combined with a dispersion correction (`$disp`); returns
  the object itself.

- `$define_xc_(description, xctype = "LDA", hyb = 0L, rsh = c(0L, 0L, 0L))`:

  Defines a custom exchange-correlation functional from `description`
  (with `xctype`, hybrid fraction `hyb` and range-separation `rsh`) by
  replacing `$_numint`; modifies and returns the object.

- `$dft3c(method = "b97-3c")`:

  Apply a composite 3c method (B97-3c, r2SCAN-3c or wB97X-3c) to this
  object

- `$do_nlc()`:

  Check if the object needs to do nlc calculations

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$initialize_grids(mol = NULL, dm = NULL)`:

  Initialize x\$grids the first time call get_veff

- `$reset(mol = NULL)`:

  Resets the object for molecule `mol` (or the current one) like the
  Hartree-Fock `$reset()`, and also resets `$grids`, `$nlcgrids` and
  `$second_grids`; returns the object.

- `$set_second_grids(level = 1L)`:

  Assign the secondary grids for SCF linear response functions

- `$to_ghf()`:

  Convert the input mean-field object to a GHF object

- `$to_gks(xc = NULL)`:

  Convert the input mean-field object to a GKS object

- `$to_gpu()`:

  Not implemented for this class in PySCF 2.15.0 (there is no GPU
  version of it); calling it raises an error.

- `$to_hf()`:

  Convert the input KS object to the associated HF object

- `$to_rhf()`:

  Convert the input mean-field object to a RHF/ROHF object

- `$to_rks(xc = NULL)`:

  Convert the input mean-field object to a RKS/ROKS object

- `$to_uhf()`:

  Convert the input mean-field object to a UHF object

- `$to_uks(xc = NULL)`:

  Convert the input mean-field object to a UKS object

## PySCF documentation

Docstring of `pyscf.tddft.KohnShamDFT` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Attributes for Kohn-Sham DFT:
        xc : str
            'X_name,C_name' for the XC functional.  Default is 'lda,vwn'
        nlc : str
            'NLC_name' for the NLC functional.  Default is '' (i.e., NULL)
        omega : float
            Omega of the range-separated Coulomb operator e^{-omega r_{12}^2} / r_{12}
        grids : Grids object
            grids$level (0 - 9)  big number for large mesh grids. Default is 3

            radii_adjust
                | dft_treutler_atomic_radii_adjust (default)
                | dft_becke_atomic_radii_adjust
                | NULL : to switch off atomic radii adjustment

            grids$atomic_radii
                | dft$radi$BRAGG_RADII  (default)
                | dft$radi$COVALENT_RADII
                | NULL : to switch off atomic radii adjustment

            grids$radi_method  scheme for radial grids
                | dft_treutler  (default)
                | dft_delley
                | dft_mura_knowles
                | dft_gauss_chebyshev

            grids$becke_scheme  weight partition function
                | dft_original_becke  (default)
                | dft_stratmann

            grids$prune  scheme to reduce number of grids
                | dft_nwchem_prune  (default)
                | dft_sg1_prune
                | dft_treutler_prune
                | NULL : to switch off grids pruning

            grids$symmetry  TRUE/FALSE  to symmetrize mesh grids (TODO)

            grids$atom_grid  Set (radial, angular) grids for particular atoms.
            Eg, grids$atom_grid = {'H': (20,110)} will generate 20 radial
            grids and 110 angular grids for H atom.

        small_rho_cutoff : float
            Drop grids if their contribution to total electrons smaller than
            this cutoff value.  Default is 1e-7.

        second_grids : Grids object
            Secondary grids for SCF linear response functions (CPHF, TDDFT,
            second-order SCF solvers, stability analysis, etc). If set, it is
            used by mf$gen_response in place of x$grids. A coarser
            grid like level 1 is often sufficiently accurate.
            Default is NULL (response functions use x$grids).
            Easy to assign with the helper method mf$set_second_grids
            (level 1 by default; 'sg1' for the SG1 standard grid).

            > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.2")
            > mf <- dft_RKS(mol)$run()
            > mf$set_second_grids(1L)

    Examples:

    > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz", verbose = 0L)
    > mf <- dft_RKS(mol)
    > mf$xc <- "b3lyp"
    > mf$kernel()
    -76.415443079840458

## See also

[`pyscf.tddft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.tddft.md)
for an overview of all `tddft` wrappers;
`pyscf_import("tddft")$KohnShamDFT` for direct access to the Python
object.
