# Build a molecule or, with lattice vectors a, a periodic cell (`pyscf.M`)

Main driver to create Molecule object (mol) or Material crystal object
(cell) R interface to the Python object `pyscf.M`.

## Usage

``` r
pyscf_M(
  atom = NULL,
  basis = NULL,
  verbose = NULL,
  output = NULL,
  max_memory = NULL,
  unit = NULL,
  nucmod = NULL,
  ecp = NULL,
  pseudo = NULL,
  charge = NULL,
  spin = 0L,
  symmetry = NULL,
  symmetry_subgroup = NULL,
  cart = NULL,
  magmom = NULL,
  ...
)
```

## Arguments

- atom:

  list or str. To define molecular structure. PySCF default: `NULL`.

- basis:

  dict or str. To define basis set. PySCF default: `NULL`, i.e. keep the
  attribute of `Mole` (`"sto-3g"`).

- verbose:

  int. Print level. If given, overwrite `Mole$verbose`. PySCF default:
  `NULL`, i.e. keep the attribute of `Mole` (`3L`).

- output:

  str or NULL. Output file. If given, overwrite `Mole$output`. PySCF
  default: `NULL`.

- max_memory:

  int, float. Allowd memory in MB. If given, overwrite
  `Mole$max_memory`. PySCF default: `NULL`, i.e. keep the attribute of
  `Mole` (`4000L`).

- unit:

  PySCF default: `NULL`, i.e. keep the attribute of `Mole`
  (`"angstrom"`).

- nucmod:

  dict or str. Nuclear model. If given, overwrite `Mole$nucmod`. PySCF
  default: `NULL`.

- ecp:

  Effective core potentials (ECPs): one ECP name for all atoms
  (character, e.g. `"lanl2dz"`; atoms without that ECP keep all
  electrons), or a named list mapping element symbols (or atom labels)
  to ECP names or to ECP data in PySCF format (e.g. from
  [`gto_parse_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_parse_ecp.md)).
  The core electrons are removed from the molecule. A GTH
  pseudopotential name (e.g. `"gth-pade"`) is moved to `pseudo` only
  when `pseudo` is also given; otherwise it gives an error.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- pseudo:

  GTH pseudopotentials: one name for all atoms (character, e.g.
  `"gth-pade"`, used with a GTH basis such as `"gth-szv"`), or a named
  list mapping element symbols to names or data. The nuclear charges
  become the valence charges. An ECP name given here (e.g. `"lanl2dz"`)
  is moved to `ecp`; defining the same element in both `ecp` and
  `pseudo` gives an error. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- charge:

  int. Charge of molecule. It affects the electron numbers If given,
  overwrite `Mole$charge`. PySCF default: `NULL`, i.e. keep the
  attribute of `Mole` (`0L`).

- spin:

  int. 2S, num. alpha electrons - num. beta electrons to control
  multiplicity. If setting spin = NULL , multiplicity will be guessed
  based on the neutral molecule. If given, overwrite `Mole$spin`. PySCF
  default: `0L`.

- symmetry:

  bool or str. Whether to use symmetry. If given a string of point group
  name, the given point group symmetry will be used. PySCF default:
  `NULL`, i.e. keep the attribute of `Mole` (`FALSE`).

- symmetry_subgroup:

  Character. Point group (an Abelian subgroup of the detected symmetry,
  e.g. `"Cs"` or `"C2v"`) to use when `symmetry = TRUE`; it sets
  `mol$groupname`. It is ignored when `symmetry` is a group name or
  `FALSE`. A group that is not such a subgroup gives an error.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- cart:

  PySCF default: `NULL`, i.e. keep the attribute of `Mole` (`FALSE`).

- magmom:

  list. Collinear spin of each atom. Default is \[0.0,\]\*natm. PySCF
  default: `NULL`.

- ...:

  Further keyword arguments: `Mole.build` arguments or `Mole`
  attributes; for a periodic cell the lattice vectors `a` and other
  `pyscf.pbc.gto.Cell` attributes (e.g. `pseudo`, `mesh`, `ke_cutoff`).

## Value

A built PySCF `Mole` object, or a `pyscf.pbc.gto.cell.Cell` object if
lattice vectors `a` are given. Python `pyscf.M` calls `pyscf.gto.M` or
`pyscf.pbc.gto.M`; see
[`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md) for
the methods of `Mole`.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.M` (copyright the PySCF developers,
Apache License 2.0; original documentation at <https://pyscf.org>), with
Python names and calls written in R. RPySCF added the notes on calling
from R, some page titles, the texts marked \[Reconstructed based on
pyscf source code ...\] or \[Taken from pyscf help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `verbose`, `max_memory`, `charge`, `spin` are sent as
Python `int`. R matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.M` (PySCF 2.15.0), with the Python names and calls
in it written in R.


    Main driver to create Molecule object (mol) or Material crystal object (cell)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `pyscf$M` for direct access to the
Python object.

## Examples

``` r
mol <- pyscf_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
class(mol)[1]
#> [1] "pyscf.gto.mole.Mole"
cell <- pyscf_M(atom = "He 0 0 0", basis = "sto-3g", a = diag(3) * 4, verbose = 0)
class(cell)[1]
#> [1] "pyscf.pbc.gto.cell.Cell"
```
