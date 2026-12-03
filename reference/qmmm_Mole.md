# Mole class for MM particles (`pyscf.qmmm.Mole`)

Mole class for MM particles. R interface to the Python object
`pyscf.qmmm.Mole`.

## Usage

``` r
qmmm_Mole(atoms, charges = NULL, zeta = NULL, ...)
```

## Arguments

- atoms:

  geometry of MM particles (unit Bohr). \| \[\[atom1, (x, y, z)\], \|
  \[atom2, (x, y, z)\], \| ... \| \[atomN, (x, y, z)\]\]

- charges:

  1D array. fractional charges of MM particles. PySCF default: `NULL`.

- zeta:

  1D array. Gaussian charge distribution parameter. rho(r) = charge \*
  Norm \* exp(-zeta \* r^2). PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.qmmm.mm_mole.Mole` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.qmmm.Mole` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `atoms`, `charges`, `zeta` and then sets
the attributes given in `...`, the same as
`pyscf_import("qmmm")$Mole(atoms, charges, zeta)$set(...)`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.qmmm.mm_mole.Mole` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_input`,
`$get_enuc`, `$get_zetas`, `$inertia_moment`, `$search_ao_r`, `$update`,
`$update_from_chk` reconstructed from the PySCF source code and tested
to work; of `$to_gpu` reconstructed from the PySCF source code, not
tested; of `$search_shell_id` taken from the PySCF help prose of the
function the method calls.)

- `$ao2mo(mo_coeffs, erifile = NULL, dataname = "eri_mo", intor = "int2e", ...)`:

  Integral transformation for arbitrary orbitals and arbitrary integrals

- `$ao_labels(fmt = TRUE, base = 0L)`:

  Labels of AO basis functions

- `$ao_loc_2c()`:

  Offset of every shell in the spinor basis function spectrum

- `$ao_loc_nr(cart = NULL)`:

  Offset of every shell in the spherical basis function spectrum

- `$ao_rotation_matrix(orientation)`:

  Matrix u to rotate AO basis to a new orientation

- `$aoslice_2c_by_atom()`:

  2-component AO offset for each atom

- `$aoslice_by_atom(ao_loc = NULL)`:

  AO offsets for each atom

- `$aoslice_nr_by_atom(ao_loc = NULL)`:

  AO offsets for each atom

- `$apply(fn, ...)`:

  Apply the fn to rest arguments: return `fn(...)`

- `$atom_charge(atm_id)`:

  Nuclear effective charge of the given atom id Note "atom_charge /=
  charge(atom_symbol)" when ECP is enabled

- `$atom_charges()`:

  do.call(rbind, lapply(seq_len(mol\$natm) - 1L, function(i)
  mol\$atom_charge(i)))

- `$atom_coord(atm_id, unit = "Bohr")`:

  Coordinates (ndarray) of the given atom id

- `$atom_coords(unit = "Bohr")`:

  do.call(rbind, lapply(seq_len(mol\$natm) - 1L, function(i)
  mol\$atom_coord(i)))

- `$atom_mass_list(isotope_avg = FALSE, mass_table = NULL)`:

  A list of mass for all atoms in the molecule

- `$atom_nelec_core(atm_id)`:

  Number of core electrons for pseudo potential

- `$atom_nshells(atm_id)`:

  Number of basis/shells of the given atom

- `$atom_pure_symbol(atm_id)`:

  For the given atom id, return the standard symbol (striping special
  characters)

- `$atom_shell_ids(atm_id)`:

  A list of the shell-ids of the given atom

- `$atom_symbol(atm_id)`:

  For the given atom id, return the input symbol (without striping
  special characters)

- `$bas_angular(bas_id)`:

  The angular momentum associated with the given basis

- `$bas_atom(bas_id)`:

  The atom (0-based id) that the given basis sits on

- `$bas_coord(bas_id)`:

  Coordinates (ndarray) associated with the given basis id

- `$bas_ctr_coeff(bas_id)`:

  Contract coefficients (ndarray) of the given shell

- `$bas_exp(bas_id)`:

  exponents (ndarray) of the given shell

- `$bas_exps()`:

  exponents of all basis return lapply(seq_len(x\$nbas) - 1L,
  function(i) mol\$bas_exp(i))

- `$bas_kappa(bas_id)`:

  Kappa (if l \< j, -l-1, else l) of the given shell

- `$bas_len_cart(bas_id)`:

  The number of Cartesian function associated with given basis

- `$bas_len_spinor(bas_id)`:

  The number of spinor associated with given basis If kappa is 0, return
  4l+2

- `$bas_nctr(bas_id)`:

  The number of contracted GTOs for the given shell

- `$bas_nprim(bas_id)`:

  The number of primitive GTOs for the given shell

- `$build(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)`:

  Setup molecule and initialize some control parameters

- `$cart2sph_coeff(normalized = "sp")`:

  Transformation matrix that transforms Cartesian GTOs to spherical GTOs
  for all basis functions

- `$cart_labels(fmt = TRUE, base = 0L)`:

  Labels of Cartesian GTO functions

- `$check_sanity()`:

  Check input of class/object attributes, check whether a class method
  is overwritten

- `$condense_to_shell(mat, compressor = "max")`:

  The given matrix is first partitioned to blocks, based on AO shell as
  delimiter

- `$copy(deep = TRUE)`:

  Deepcopy of the given `Mole` object

- `$decontract_basis(atoms = NULL, to_cart = FALSE, aggregate = FALSE)`:

  Decontract the basis of a Mole or a Cell

- `$dump_input()`:

  Writes the system information, the `PYSCF` environment variables and
  the input settings (atoms, charges, basis, nuclear repulsion) to the
  output stream and returns the molecule object. For an MM molecule from
  `qmmm_Mole` it fails with an IndexError unless `$magmom` is set (one
  value per particle).

- `$dumps()`:

  Serialize Mole object to a JSON formatted str

- `$energy_nuc(charges = NULL, coords = NULL)`:

  Compute nuclear repulsion energy (AU) or static Coulomb energy

- `$eval_ao(eval_name, coords, comp = NULL, shls_slice = NULL, non0tab = NULL, ao_loc = NULL, cutoff = NULL, out = NULL)`:

  Evaluate AO function value on the given grids,

- `$eval_gto(eval_name, coords, comp = NULL, shls_slice = NULL, non0tab = NULL, ao_loc = NULL, cutoff = NULL, out = NULL)`:

  Evaluate AO function value on the given grids,

- `$fromfile(filename, format = NULL)`:

  Update the Mole object based on the input geometry file

- `$fromstring(string, format = "xyz")`:

  Update the Mole object based on the input geometry string

- `$get_ao_indices(bas_list, ao_loc = NULL)`:

  Generate (dis-continued) AO indices for basis specified in bas_list

- `$get_enuc()`:

  Returns the value of `$enuc` as a number: for an MM molecule from
  `qmmm_Mole`, the Coulomb interaction energy (Hartree) between the MM
  point charges.

- `$get_overlap_cond(shls_slice = NULL)`:

  Overlap magnitudes measured by -log(overlap) between two shells

- `$get_zetas()`:

  Returns the Gaussian exponents of the MM charge distributions, one per
  MM atom; for point charges (`charge_model = \"point\"`) all values are
  1e16.

- `$gto_norm(l, expnt)`:

  Normalized factor for GTO radial part `g=r^l e^{-\alpha r^2}`

- `$has_ecp()`:

  Whether pseudo potential is used in the system

- `$has_ecp_soc()`:

  Whether spin-orbit coupling is enabled in ECP

- `$inertia_moment(mass = NULL, coords = NULL)`:

  Returns the 3 x 3 moment of inertia tensor (mass x Bohr^2) about the
  centre of mass, using atomic masses and coordinates unless `mass` (a
  1-d array, e.g. `as.array(c(1, 1))`) or `coords` are given. MM
  particles have zero mass, so the default result is `NaN`.

- `$intor(intor, comp = NULL, hermi = 0L, aosym = "s1", out = NULL, shls_slice = NULL, grids = NULL)`:

  Integral generator

- `$intor_asymmetric(intor, comp = NULL, grids = NULL)`:

  One-electron integral generator

- `$intor_by_shell(intor, shells, comp = NULL, grids = NULL)`:

  For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e,
  2-center-2e or 3-center-2e integrals

- `$intor_symmetric(intor, comp = NULL, grids = NULL)`:

  One-electron integral generator

- `$kernel(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)`:

  Setup molecule and initialize some control parameters

- `$loads_(molstr)`:

  Deserialize a str containing a JSON document to a Mole object

- `$make_atm_env(atom, ptr = 0L, nucmod = 1L, nucprop = NULL)`:

  Convert the internal format `` Mole$`_atom` `` to the format required
  by `libcint` integrals

- `$make_bas_env(basis_add, atom_id = 0L, ptr = 0L)`:

  Convert `Mole$basis` to the argument `bas` for `libcint` integrals

- `$make_ecp_env(atm_, ecp_, pre_env = list())`:

  Generate the input arguments \_ecpbas for ECP integrals

- `$make_env(atoms, basis, pre_env = list(), nucmod = list(), nucprop = NULL)`:

  Generate the input arguments for `libcint` library based on internal
  format `` Mole$`_atom` `` and `` Mole$`_basis` ``

- `$nao_2c()`:

  Total number of contracted spinor GTOs for the given `Mole` object

- `$nao_2c_range(bas_id0, bas_id1)`:

  Lower and upper boundary of contracted spinor basis functions
  associated with the given shell range

- `$nao_cart()`:

  Total number of contracted cartesian GTOs for the given `Mole` object

- `$nao_nr(cart = NULL)`:

  Total number of contracted GTOs for the given `Mole` object

- `$nao_nr_range(bas_id0, bas_id1)`:

  Lower and upper boundary of contracted spherical basis functions
  associated with the given shell range

- `$npgto_nr(cart = NULL)`:

  Total number of primitive spherical GTOs for the given `Mole` object

- `$offset_2c_by_atom()`:

  2-component AO offset for each atom

- `$offset_ao_by_atom(ao_loc = NULL)`:

  AO offsets for each atom

- `$offset_nr_by_atom(ao_loc = NULL)`:

  AO offsets for each atom

- `$pack()`:

  Pack the input args of `Mole` to a dict

- `$search_ao_label(label)`:

  Find the index of the AO basis function based on the given ao_label

- `$search_ao_nr(atm_id, l, m, atmshell)`:

  Search the first basis function id (\*\*not\*\* the shell id) which
  matches the given atom-id, angular momentum magnetic angular momentum,
  principal shell

- `$search_ao_r(atm_id, l, j, m, atmshell)`:

  Not implemented in PySCF 2.15.0: always raises the error
  `RuntimeError: TODO`.

- `$search_shell_id(atm_id, l)`:

  Search the first basis/shell id (\*\*not\*\* the basis function id)
  which matches the given atom-id and angular momentum

- `$set_common_orig(coord)`:

  Update common origin for integrals of dipole, rxp etc

- `$set_common_orig_(coord)`:

  Update common origin for integrals of dipole, rxp etc

- `$set_common_origin(coord)`:

  Update common origin for integrals of dipole, rxp etc

- `$set_common_origin_(coord)`:

  Update common origin for integrals of dipole, rxp etc

- `$set_f12_zeta(zeta)`:

  Set zeta for YP exp(-zeta r12)/r12 or STG exp(-zeta r12) type
  integrals

- `$set_geom_(atoms_or_coords, unit = NULL, symmetry = NULL, inplace = TRUE)`:

  Update geometry

- `$set_nuc_mod(atm_id, zeta)`:

  Change the nuclear charge distribution of the given atom ID

- `$set_nuc_mod_(atm_id, zeta)`:

  Change the nuclear charge distribution of the given atom ID

- `$set_range_coulomb(omega)`:

  Switch on range-separated Coulomb operator for \*\*all\*\* 2e
  integrals

- `$set_range_coulomb_(omega)`:

  Switch on range-separated Coulomb operator for \*\*all\*\* 2e
  integrals

- `$set_rinv_orig(coord)`:

  Update origin for operator `\frac{1}{|r-R_O|}`

- `$set_rinv_orig_(coord)`:

  Update origin for operator `\frac{1}{|r-R_O|}`

- `$set_rinv_origin(coord)`:

  Update origin for operator `\frac{1}{|r-R_O|}`

- `$set_rinv_origin_(coord)`:

  Update origin for operator `\frac{1}{|r-R_O|}`

- `$set_rinv_zeta(zeta)`:

  Assume the charge distribution on the "rinv_origin"

- `$set_rinv_zeta_(zeta)`:

  Assume the charge distribution on the "rinv_origin"

- `$sph2spinor_coeff()`:

  Transformation matrix that transforms real-spherical GTOs to spinor
  GTOs for all basis functions

- `$sph_labels(fmt = TRUE, base = 0L)`:

  Labels for spherical GTO functions

- `$spheric_labels(fmt = TRUE, base = 0L)`:

  Labels for spherical GTO functions

- `$spinor_labels(fmt = TRUE, base = 0L)`:

  Labels of spinor GTO functions

- `$time_reversal_map()`:

  The index to map the spinor functions and its time reversal
  counterpart

- `$tmap()`:

  The index to map the spinor functions and its time reversal
  counterpart

- `$to_cell(box = NULL, dimension = 3L, margin = NULL)`:

  This function places a molecule in a three-dimensional box with
  periodic boundary conditions

- `$to_gpu()`:

  Returns a GPU (gpu4pyscf) version of the molecule; requires the
  optional Python package gpu4pyscf and a CUDA GPU, and raises an error
  when gpu4pyscf is not installed.

- `$to_uncontracted_cartesian_basis()`:

  Decontract the basis of a Mole or a Cell

- `$tofile(filename, format = NULL)`:

  Write molecular geometry to a file of the required format

- `$tostring(format = "raw")`:

  Convert molecular geometry to a string of the required format

- `$tot_electrons()`:

  Total number of electrons for the given molecule

- `$unpack_(moldic)`:

  Unpack a dict which is packed by `pack`, to generate the input
  arguments for `Mole` object

- `$update(chkfile)`:

  Same as `$update_from_chk()`: replaces the attributes of the molecule
  with those of the molecule stored in the checkpoint (HDF5) file
  `chkfile` and returns the updated object.

- `$update_from_chk(chkfile)`:

  Replaces the attributes of the molecule with those of the molecule
  stored under `mol` in the checkpoint (HDF5) file `chkfile` and returns
  the updated object.

- `$with_common_orig(coord)`:

  Return a temporary mol context which has the rquired common origin

- `$with_common_origin(coord)`:

  Return a temporary mol context which has the rquired common origin

- `$with_integral_screen(threshold)`:

  Return a temporary mol context which has the required integral screen
  threshold

- `$with_long_range_coulomb(omega)`:

  Return a temporary mol context for long-range part of range-separated
  Coulomb operator

- `$with_range_coulomb(omega)`:

  Return a temporary mol context which sets the required parameter omega
  for range-separated Coulomb operator

- `$with_rinv_as_nucleus(atm_id)`:

  Return a temporary mol context in which the rinv operator (1/r) is
  treated like the Coulomb potential of a Gaussian charge distribution
  rho(r) = Norm \* exp(-zeta \* r^2) at the place of the input...

- `$with_rinv_at_nucleus(atm_id)`:

  Return a temporary mol context in which the rinv operator (1/r) is
  treated like the Coulomb potential of a Gaussian charge distribution
  rho(r) = Norm \* exp(-zeta \* r^2) at the place of the input...

- `$with_rinv_orig(coord)`:

  Return a temporary mol context which has the rquired origin of 1/r
  operator

- `$with_rinv_origin(coord)`:

  Return a temporary mol context which has the rquired origin of 1/r
  operator

- `$with_rinv_zeta(zeta)`:

  Return a temporary mol context which has the rquired Gaussian charge
  distribution placed at "rinv_origin": rho(r) = Norm \* exp(-zeta \*
  r^2)

- `$with_short_range_coulomb(omega)`:

  Return a temporary mol context for short-range part of range-separated
  Coulomb operator

## PySCF documentation

Docstring of `pyscf.qmmm.Mole` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Mole class for MM particles.

    Args:
        atoms : geometry of MM particles (unit Bohr).

            | [[atom1, (x, y, z)],
            |  [atom2, (x, y, z)],
            |  ...
            |  [atomN, (x, y, z)]]

    Kwargs:
        charges : 1D array
            fractional charges of MM particles
        zeta : 1D array
            Gaussian charge distribution parameter.
            rho(r) = charge * Norm * exp(-zeta * r^2)

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers; `pyscf_import("qmmm")$Mole` for
direct access to the Python object.
