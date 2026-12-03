# Simple container to hold the energies, couplings and chemical potential associated... (`pyscf.agf2.AuxiliarySpace`)

Simple container to hold the energies, couplings and chemical potential
associated with an auxiliary space. R interface to the Python object
`pyscf.agf2.AuxiliarySpace`.

## Usage

``` r
agf2_AuxiliarySpace(energy, coupling, chempot = 0, ...)
```

## Arguments

- energy:

  1D array. Energies of the poles

- coupling:

  2D array. Coupling vector of the poles to each physical state

- chempot:

  float. Chemical potential associated with the energies. PySCF default:
  `0.0`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.agf2.aux_space.AuxiliarySpace` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.agf2.AuxiliarySpace` and of the
methods of the returned object (copyright the PySCF developers, Apache
License 2.0; original documentation at <https://pyscf.org>), with Python
names and calls written in R. RPySCF added the notes on calling from R,
some page titles, the texts marked \[Reconstructed based on pyscf source
code ...\] or \[Taken from pyscf help prose\], and the method summaries
named in the note above the Methods list.

Creates the Python object from `energy`, `coupling`, `chempot` and then
sets the attributes given in `...`, the same as
`pyscf_import("agf2")$AuxiliarySpace(energy, coupling, chempot)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.agf2.aux_space.AuxiliarySpace` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):

- `$compress(...)`:

  See subclasses

- `$copy()`:

  Returns a copy of the current object

- `$dot(phys, vec, out = NULL, chempot = 0.0)`:

  Returns the dot product of `get_array` with a vector

- `$eig(phys, out = NULL, chempot = 0.0)`:

  Computes the eigenvalues and eigenvectors of the array returned by
  `get_array`

- `$get_array(phys, out = NULL, chempot = 0.0)`:

  Expresses the auxiliaries as an array, i.e

- `$get_occupied()`:

  Returns a copy of the current AuxiliarySpace object containing only
  the poles with energy less than the chemical potential

- `$get_virtual()`:

  Returns a copy of the current AuxiliarySpace object containing only
  the poles with energy greater than the chemical potential

- `$moment(n, squeeze = TRUE)`:

  Builds the nth moment of the spectral distribution

- `$real_freq_spectrum(...)`:

  See subclasses

- `$remove_uncoupled(tol)`:

  Removes poles with very low spectral weight (uncoupled to the physical
  space) in-place

- `$save(chkfile, key = NULL)`:

  Saves the auxiliaries in chkfile

- `$sort()`:

  Sort in-place via the energies to make slicing easier

## PySCF documentation

Docstring of `pyscf.agf2.AuxiliarySpace` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Simple container to hold the energies, couplings and chemical
        potential associated with an auxiliary space.

    Attributes:
        energy : 1D array
            Energies of the poles
        coupling : 2D array
            Coupling vector of the poles to each physical state
        chempot : float
            Chemical potential associated with the energies

## See also

[`pyscf.agf2`](https://akihav-utu.github.io/RPySCF/reference/pyscf.agf2.md)
for an overview of all `agf2` wrappers;
`pyscf_import("agf2")$AuxiliarySpace` for direct access to the Python
object.
