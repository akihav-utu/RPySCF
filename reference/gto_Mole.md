# Create a Mole object (not yet built) (`pyscf.gto.Mole`)

A Mole object to hold the basic information of a molecule. R interface
to the Python object `pyscf.gto.Mole`.

## Usage

``` r
gto_Mole(...)
```

## Arguments

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

An unbuilt PySCF `Mole` object; call `$build()` before use.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.Mole` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object and then sets the attributes given in `...`,
the same as `gto$Mole()$set(...)`. Attributes that hold an `int` in
PySCF also receive whole numbers as `int`. R matrices are sent as
C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.gto.mole.Mole` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):

- `$build(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)`:

  Setup molecule and initialize some control parameters

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `basis`:

  (Installed default: `"sto-3g"`.)

- `cart`:

  (Installed default: `FALSE`.)

- `charge`:

  (Installed default: `0`.)

- `groupname`:

  (Installed default: `"C1"`.)

- `incore_anyway`:

  (Installed default: `FALSE`.)

- `irrep_id`:

  (Installed default: `NULL`.)

- `irrep_name`:

  (Installed default: `NULL`.)

- `max_memory`:

  (Installed default: `4000`.)

- `output`:

  (Installed default: `NULL`.)

- `pseudo`:

  (Installed default: `NULL`.)

- `spin`:

  (Installed default: `0`.)

- `symm_orb`:

  (Installed default: `NULL`.)

- `symmetry`:

  (Installed default: `FALSE`.)

- `symmetry_subgroup`:

  (Installed default: `NULL`.)

- `topgroup`:

  (Installed default: `"C1"`.)

- `unit`:

  (Installed default: `"angstrom"`.)

- `verbose`:

  (Installed default: `3`.)

## PySCF documentation

Docstring of `pyscf.gto.Mole` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    A Mole object to hold the basic information of a molecule.

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$Mole` for direct access to the
Python object.

## Examples

``` r
mol <- gto_Mole(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol$build()
#> <PySCF Mole> 2 atoms, 2 electrons, charge 0, spin (2S) 0
#>   basis sto-3g: 2 AOs (spherical)
mol$nelectron
#> [1] 2
```
