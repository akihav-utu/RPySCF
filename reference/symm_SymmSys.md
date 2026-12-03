# Creates a SymmSys object, an internal helper of symmetry detection that holds the... (`pyscf.symm.SymmSys`)

Creates a `SymmSys` object, an internal helper of symmetry detection
that holds the atoms grouped by type and distance from the charge
center. Its methods (e.g. `$has_rotation()`, `$has_mirror()`,
`$has_icenter()`, `$search_possible_rotations()`) test candidate
symmetry operations; it is used by
[`symm_detect_symm`](https://akihav-utu.github.io/RPySCF/reference/symm_detect_symm.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.symm.SymmSys`.

## Usage

``` r
symm_SymmSys(atoms, basis = NULL, ...)
```

## Arguments

- atoms:

  Atoms as a list of (symbol, coordinates) pairs, e.g.
  `` mol$`_atom` ``. \[Reconstructed based on pyscf source code, tested
  to work.\]

- basis:

  NULL or a named list of basis sets keyed by atom label (as
  `mol$basis`). With NULL, atoms are grouped into types by their labels
  as given, so `"H1"` and `"H"` are different types. With a basis list,
  a labelled atom (e.g. `"H1"`) whose basis equals that of its plain
  element is merged into the element's type, while one with a different
  basis is kept as its own type. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.symm.geom.SymmSys` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.symm.SymmSys`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `atoms`, `basis` and then sets the
attributes given in `...`, the same as
`pyscf_import("symm")$SymmSys(atoms, basis)$set(...)`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.symm.geom.SymmSys` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$cartesian_tensor`,
`$has_icenter`, `$has_improper_rotation`, `$has_mirror`,
`$has_rotation`, `$search_c_highest`, `$symmetric_for` reconstructed
from the PySCF source code and tested to work.)

- `$cartesian_tensor(n)`:

  Returns a list of the largest (n+1)(n+2)/2 eigenvalues and the
  eigenvector matrix of the charge-weighted rank-`n` Cartesian moment
  tensor of the atoms, used to find principal axes; `n` must be an
  integer (e.g. `1L`).

- `$has_icenter()`:

  Returns `TRUE` if the atoms are invariant under inversion through the
  origin, else `FALSE`.

- `$has_improper_rotation(axis, n)`:

  Returns `TRUE` if the atoms are invariant under the improper rotation
  S_2n (rotation by pi/n about `axis` followed by reflection in the
  plane perpendicular to it), else `FALSE`.

- `$has_mirror(perp_vec)`:

  Returns `TRUE` if the atoms are invariant under reflection in the
  plane perpendicular to the vector `perp_vec`, else `FALSE`.

- `$has_rotation(axis, n)`:

  Returns `TRUE` if the atoms are invariant under the rotation C_n by 2
  pi/n about `axis`, else `FALSE`.

- `$search_c2x(zaxis, n)`:

  C2 axis which is perpendicular to z-axis

- `$search_c_highest(zaxis = NULL)`:

  Returns a list of the axis (a numeric vector of length 3) and order n
  of the highest-order proper rotation axis C_n of the atoms
  (`c(0, 0, 1)` and 1 if none is found); fails with a ValueError when no
  two atoms are equidistant from the centre.

- `$search_mirrorx(zaxis, n)`:

  mirror which is parallel to z-axis

- `$search_possible_rotations(zaxis = NULL)`:

  If zaxis is given, the rotation axis is parallel to zaxis

- `$symmetric_for(op)`:

  Returns a Python generator yielding, for each group of
  symmetry-equivalent atom candidates, `TRUE` if the group is invariant
  under the 3 x 3 operation matrix `op` (atom coordinates are multiplied
  by `op` on the right); iterate it with
  [`reticulate::iterate()`](https://rstudio.github.io/reticulate/reference/iterate.html).

## See also

[`pyscf.symm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.symm.md)
for an overview of all `symm` wrappers; `pyscf_import("symm")$SymmSys`
for direct access to the Python object.
