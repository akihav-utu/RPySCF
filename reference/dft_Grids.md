# Atomic grids for DFT numerical integration (`pyscf.dft.Grids`)

Atomic grids for DFT numerical integration R interface to the Python
object `pyscf.dft.Grids`.

## Usage

``` r
dft_Grids(mol, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.dft.gen_grid.Grids` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.dft.Grids` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `pyscf_import("dft")$Grids(mol)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.dft.gen_grid.Grids` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$build`, `$dump_flags`
reconstructed from the PySCF source code and tested to work.)

- `$build(mol = NULL, with_non0tab = FALSE, sort_grids = TRUE, ...)`:

  Generates the atomic grids and Becke partitioning, sets `$coords` (n x
  3 matrix), `$weights`, `$atm_idx` and `$quadrature_weights` (and
  `$non0tab` if `with_non0tab = TRUE`), and returns the Grids object.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$gen_atomic_grids(mol = NULL, atom_grid = NULL, radi_method = NULL, level = NULL, prune = NULL, ...)`:

  Generate radial and angular grids for each atom within a molecule

- `$gen_partition(mol, atom_grids_tab = NULL, radii_adjust = NULL, atomic_radii = <array>, becke_scheme = <function>, concat = TRUE)`:

  Generate the mesh grid coordinates and weights for DFT numerical
  integration

- `$get_partition(mol, atom_grids_tab = NULL, radii_adjust = NULL, atomic_radii = <array>, becke_scheme = <function>, concat = TRUE)`:

  Generate the mesh grid coordinates and weights for DFT numerical
  integration

- `$kernel(mol = NULL, with_non0tab = FALSE)`:

  Kernel function is the main driver of a method

- `$make_mask(mol = NULL, coords = NULL, relativity = 0L, shls_slice = NULL, cutoff = NULL, verbose = NULL)`:

  Mask to indicate whether a shell is ignorable on grids

- `$prune_by_density_(rho, threshold = 0L)`:

  Prune grids if the electron density on the grid is small

- `$reset(mol = NULL)`:

  Reset mol and clean up relevant attributes for scanner mode

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `level`:

  int. To control the number of radial and angular grids. Large number
  leads to large mesh grids. The default level 3 corresponds to (50,302)
  for H, He; (75,302) for second row; (80~105,434) for rest. Grids
  settings at other levels can be found in dft\$gen_grid\$RAD_GRIDS and
  dft\$gen_grid\$ANG_ORDER. (Installed default: `3`.)

- `atomic_radii`:

  1D array. \| dft\$radi\$BRAGG_RADII (default) \|
  dft\$radi\$COVALENT_RADII \| NULL : to switch off atomic radii
  adjustment.

- `symmetry`:

  bool. whether to symmetrize mesh grids (TODO). (Installed default:
  `FALSE`.)

- `atom_grid`:

  dict. Set (radial, angular) grids for particular atoms. Eg,
  grids\$atom_grid = {'H': (20,110)} will generate 20 radial grids and
  110 angular grids for H atom.

- `alignment`:

  (Installed default: `8`.)

- `atm_idx`:

  (Installed default: `NULL`.)

- `coords`:

  (Installed default: `NULL`.)

- `cutoff`:

  (Installed default: `1e-15`.)

- `non0tab`:

  (Installed default: `NULL`.)

- `quadrature_weights`:

  (Installed default: `NULL`.)

- `screen_index`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

- `weights`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.dft.Grids` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Atomic grids for DFT numerical integration

    Attributes for Grids:
        level : int
            To control the number of radial and angular grids. Large number
            leads to large mesh grids. The default level 3 corresponds to
            (50,302) for H, He;
            (75,302) for second row;
            (80~105,434) for rest.

            Grids settings at other levels can be found in
            dft$gen_grid$RAD_GRIDS and dft$gen_grid$ANG_ORDER

        atomic_radii : 1D array
            | dft$radi$BRAGG_RADII  (default)
            | dft$radi$COVALENT_RADII
            | NULL : to switch off atomic radii adjustment

        radii_adjust : function(mol, atomic_radii) => (function(atom_id, atom_id, g) => array_like_g)
            Function to adjust atomic radii, can be one of
            | dft_treutler_atomic_radii_adjust
            | dft_becke_atomic_radii_adjust
            | NULL : to switch off atomic radii adjustment

        radi_method : function(n) => (rad_grids, rad_weights)
            scheme for radial grids, can be one of
            | dft_treutler  (default)
            | dft_delley
            | dft_mura_knowles
            | dft_gauss_chebyshev

        becke_scheme : function(v) => array_like_v
            weight partition function, can be one of
            | dft_original_becke  (default)
            | dft_stratmann

        prune : function(nuc, rad_grids, n_ang) => list_n_ang_for_each_rad_grid
            scheme to reduce number of grids, can be one of
            | dft_nwchem_prune  (default)
            | dft_sg1_prune
            | dft_treutler_prune
            | NULL : to switch off grid pruning

        symmetry : bool
            whether to symmetrize mesh grids (TODO)

        atom_grid : dict
            Set (radial, angular) grids for particular atoms.
            Eg, grids$atom_grid = {'H': (20,110)} will generate 20 radial
            grids and 110 angular grids for H atom.

    Saved results:
        coords : ndarray
            Coordinates of the integration grids.
        weights : ndarray
            Integration weights of the integration grids.

    Intermediate Attributes (These attributes are generated during calculations
    and should not be modified. Additionally, they may not be compatible between
    GPU and CPU implementations):
        non0tab :
            The important grids for each AO shell.
        screen_index :
            An estimation of the AO values on the grids.
        atm_idx :
            Atom ID for each grid.
        quadrature_weights :
            Volume of each grid, not scaled by the Becke partitioning.

    Examples:

        > mol <- gto_M(atom = "H 0 0 0; H 0 0 1.1")
        > grids <- dft_Grids(mol)
        > grids$level <- 4
        > grids$build()

## See also

[`pyscf.dft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.dft.md)
for an overview of all `dft` wrappers; `pyscf_import("dft")$Grids` for
direct access to the Python object.
