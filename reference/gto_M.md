# Build a molecule (`pyscf.gto.M`)

This is a shortcut to build up Mole object. R interface to the Python
object `pyscf.gto.M`.

## Usage

``` r
gto_M(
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

  Further keyword arguments for `Mole.build`, or `Mole` attributes.

## Value

A built PySCF `Mole` object (Python class `pyscf.gto.mole.Mole`).

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.M` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `verbose`, `max_memory`, `charge`, `spin` are sent as
Python `int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.gto.mole.Mole` object, called with `$`
and the Python argument names. Their arguments are converted like those
of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):

- `$build(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)`:

  Setup molecule and initialize some control parameters

- `$intor(intor, comp = NULL, hermi = 0L, aosym = "s1", out = NULL, shls_slice = NULL, grids = NULL)`:

  Integral generator

- `$intor_symmetric(intor, comp = NULL, grids = NULL)`:

  One-electron integral generator

- `$ao_labels(fmt = TRUE, base = 0L)`:

  Labels of AO basis functions

- `$nao_nr(cart = NULL)`:

  Total number of contracted GTOs for the given `Mole` object

- `$energy_nuc(charges = NULL, coords = NULL)`:

  Compute nuclear repulsion energy (AU) or static Coulomb energy

- `$atom_coords(unit = "Bohr")`:

  do.call(rbind, lapply(seq_len(mol\$natm) - 1L, function(i)
  mol\$atom_coord(i)))

- `$atom_symbol(atm_id)`:

  For the given atom id, return the input symbol (without striping
  special characters)

- `$atom_charges()`:

  do.call(rbind, lapply(seq_len(mol\$natm) - 1L, function(i)
  mol\$atom_charge(i)))

- `$tot_electrons()`:

  Total number of electrons for the given molecule

- `$search_ao_label(label)`:

  Find the index of the AO basis function based on the given ao_label

- `$aoslice_by_atom(ao_loc = NULL)`:

  AO offsets for each atom

- `$set_geom_(atoms_or_coords, unit = NULL, symmetry = NULL, inplace = TRUE)`:

  Update geometry

- `$copy(deep = TRUE)`:

  Deepcopy of the given `Mole` object

- `$tostring(format = "raw")`:

  Convert molecular geometry to a string of the required format

- `$eval_gto(eval_name, coords, comp = NULL, shls_slice = NULL, non0tab = NULL, ao_loc = NULL, cutoff = NULL, out = NULL)`:

  Evaluate AO function value on the given grids,

## Properties

Read-only values of the returned object, e.g. `x$natm`:

- `natm`:

  Number of atoms.

- `nbas`:

  Number of shells.

- `nao`:

  Number of atomic orbitals (spherical or Cartesian, following cart).

- `nelec`:

  Numbers of alpha and beta electrons (a list of two integers).

- `nelectron`:

  Total number of electrons.

- `nao_cart`:

  Number of Cartesian atomic orbitals.

## PySCF documentation

Docstring of `pyscf.gto.M` (PySCF 2.15.0), with the Python names and
calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    This is a shortcut to build up Mole object.

    Args: Same to Mole$build

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "6-31g")

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$M` for direct access to the Python
object.

## Examples

``` r
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "6-31g*", verbose = 0)
mol
#> <PySCF Mole> 3 atoms, 10 electrons, charge 0, spin (2S) 0
#>   basis 6-31g*: 18 AOs (spherical)
mol$nao
#> [1] 18
S <- mol$intor("int1e_ovlp")
dim(S)
#> [1] 18 18
```
