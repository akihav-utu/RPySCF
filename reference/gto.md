# The PySCF module gto: molecular structure, basis sets and integrals

`gto` is the Python module `pyscf.gto` itself. Any of its attributes is
reached with `$` and its Python name, e.g. `gto$M(...)`. Molecules
(`Mole` objects), basis sets, effective core potentials, atomic-orbital
bookkeeping and integrals.

## Usage

``` r
gto
```

## Format

A Python module object (class `python.builtin.module`).

## Details

Every public function and class of `pyscf.gto` has an R wrapper named
`gto_<Python name>` (103 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md) and
[`gto_Mole`](https://akihav-utu.github.io/RPySCF/reference/gto_Mole.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Building, copying and serializing molecules

- [`gto_cart2zmat`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2zmat.md):

  Convert Cartesian coordinates to a Z-matrix.

- [`gto_chiral_mol`](https://akihav-utu.github.io/RPySCF/reference/gto_chiral_mol.md):

  Detect whether the given molecule is chiral molecule or two molecules
  are chiral isomers.

- [`gto_conc_mol`](https://akihav-utu.github.io/RPySCF/reference/gto_conc_mol.md):

  Concatenate two Mole objects.

- [`gto_copy`](https://akihav-utu.github.io/RPySCF/reference/gto_copy.md):

  Deepcopy of the given Mole object.

- [`gto_dumps`](https://akihav-utu.github.io/RPySCF/reference/gto_dumps.md):

  Serialize Mole object to a JSON formatted str.

- [`gto_from_zmatrix`](https://akihav-utu.github.io/RPySCF/reference/gto_from_zmatrix.md),
  [`gto_zmat`](https://akihav-utu.github.io/RPySCF/reference/gto_from_zmatrix.md),
  [`gto_zmat2cart`](https://akihav-utu.github.io/RPySCF/reference/gto_from_zmatrix.md):

  Convert a Z-matrix to Cartesian coordinates.

- [`gto_fromfile`](https://akihav-utu.github.io/RPySCF/reference/gto_fromfile.md):

  Read molecular geometry from a file (in testing).

- [`gto_fromstring`](https://akihav-utu.github.io/RPySCF/reference/gto_fromstring.md):

  Convert the string of the specified format to internal format (in
  testing).

- [`gto_loads`](https://akihav-utu.github.io/RPySCF/reference/gto_loads.md):

  Deserialize a str containing a JSON document to a Mole object.

- [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md):

  Build a molecule.

- [`gto_Mole`](https://akihav-utu.github.io/RPySCF/reference/gto_Mole.md):

  Create a Mole object (not yet built).

- [`gto_pack`](https://akihav-utu.github.io/RPySCF/reference/gto_pack.md):

  Pack the input args of Mole to a dict.

- [`gto_same_mol`](https://akihav-utu.github.io/RPySCF/reference/gto_same_mol.md),
  [`gto_is_same_mol`](https://akihav-utu.github.io/RPySCF/reference/gto_same_mol.md):

  Compare the two molecules whether they have the same structure.

- [`gto_tofile`](https://akihav-utu.github.io/RPySCF/reference/gto_tofile.md):

  Write molecular geometry to a file of the required format.

- [`gto_tostring`](https://akihav-utu.github.io/RPySCF/reference/gto_tostring.md):

  Convert molecular geometry to a string of the required format.

- [`gto_unpack`](https://akihav-utu.github.io/RPySCF/reference/gto_unpack.md):

  Unpack a dict which is packed by pack, to generate the input arguments
  for Mole object.

- [`pyscf_M`](https://akihav-utu.github.io/RPySCF/reference/pyscf_M.md):

  Build a molecule or, with lattice vectors a, a periodic cell.

## Atoms, geometry and nuclear properties

- [`gto_atom_mass_list`](https://akihav-utu.github.io/RPySCF/reference/gto_atom_mass_list.md):

  A list of mass for all atoms in the molecule.

- [`gto_atom_types`](https://akihav-utu.github.io/RPySCF/reference/gto_atom_types.md):

  symmetry inequivalent atoms.

- [`gto_charge`](https://akihav-utu.github.io/RPySCF/reference/gto_charge.md):

  Nuclear charge of an element.

- [`gto_classical_coulomb_energy`](https://akihav-utu.github.io/RPySCF/reference/gto_classical_coulomb_energy.md),
  [`gto_energy_nuc`](https://akihav-utu.github.io/RPySCF/reference/gto_classical_coulomb_energy.md):

  Compute nuclear repulsion energy (AU) or static Coulomb energy.

- [`gto_format_atom`](https://akihav-utu.github.io/RPySCF/reference/gto_format_atom.md):

  Convert the input Mole\$atom to the internal data format.

- [`gto_inertia_moment`](https://akihav-utu.github.io/RPySCF/reference/gto_inertia_moment.md):

  Moment of inertia tensor.

- [`gto_inter_distance`](https://akihav-utu.github.io/RPySCF/reference/gto_inter_distance.md):

  Inter-particle distance array.

- [`gto_is_au`](https://akihav-utu.github.io/RPySCF/reference/gto_is_au.md):

  Return whether the unit is recognized as A.U.

- [`gto_is_ghost_atom`](https://akihav-utu.github.io/RPySCF/reference/gto_is_ghost_atom.md):

  Whether an atom symbol denotes a ghost atom.

- [`gto_tot_electrons`](https://akihav-utu.github.io/RPySCF/reference/gto_tot_electrons.md):

  Total number of electrons for the given molecule.

## Basis sets, ECPs and nuclear models

- [`gto_basis_load`](https://akihav-utu.github.io/RPySCF/reference/gto_basis_load.md):

  Convert the basis of the given symbol to internal format.

- [`gto_bse_predefined_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_bse_predefined_ecp.md):

  Find ECP names for a given list of atoms from BSE database.

- [`gto_classify_ecp_pseudo`](https://akihav-utu.github.io/RPySCF/reference/gto_classify_ecp_pseudo.md):

  Check whether ecp keywords are presented in pp and whether pp keywords
  are presented...

- [`gto_conc_env`](https://akihav-utu.github.io/RPySCF/reference/gto_conc_env.md):

  Concatenate two Mole's integral parameters.

- [`gto_contract`](https://akihav-utu.github.io/RPySCF/reference/gto_contract.md),
  [`gto_contracted_basis`](https://akihav-utu.github.io/RPySCF/reference/gto_contract.md):

  Segmented contracted basis -\> general contracted basis.

- [`gto_core_configuration`](https://akihav-utu.github.io/RPySCF/reference/gto_core_configuration.md):

  Core shells per angular momentum for a given number of core electrons.

- [`gto_decontract_basis`](https://akihav-utu.github.io/RPySCF/reference/gto_decontract_basis.md):

  Decontract the basis of a Mole or a Cell.

- [`gto_dyall_nuc_mod`](https://akihav-utu.github.io/RPySCF/reference/gto_dyall_nuc_mod.md):

  Generate the nuclear charge distribution parameter zeta rho(r) =
  nuc_charge \* Norm \*...

- [`gto_expand_etb`](https://akihav-utu.github.io/RPySCF/reference/gto_expand_etb.md):

  Generate the exponents of even tempered basis for Mole\$basis.

- [`gto_expand_etbs`](https://akihav-utu.github.io/RPySCF/reference/gto_expand_etbs.md),
  [`gto_etbs`](https://akihav-utu.github.io/RPySCF/reference/gto_expand_etbs.md):

  Generate even tempered basis.

- [`gto_extract_pgto_params`](https://akihav-utu.github.io/RPySCF/reference/gto_extract_pgto_params.md):

  A helper function to extract exponents and contraction coefficients of
  the most...

- [`gto_fakemol_for_cgtf_charge`](https://akihav-utu.github.io/RPySCF/reference/gto_fakemol_for_cgtf_charge.md):

  Constructs a "fake" Mole object that has \*\*a Gaussian charge
  distribution\*\* at the...

- [`gto_fakemol_for_charges`](https://akihav-utu.github.io/RPySCF/reference/gto_fakemol_for_charges.md):

  Construct a fake Mole object representing charges located at the given
  coordinates.

- [`gto_filatov_nuc_mod`](https://akihav-utu.github.io/RPySCF/reference/gto_filatov_nuc_mod.md):

  Generate the nuclear charge distribution parameter zeta rho(r) =
  nuc_charge \* Norm \*...

- [`gto_format_basis`](https://akihav-utu.github.io/RPySCF/reference/gto_format_basis.md):

  Convert the input Mole\$basis to the internal data format.

- [`gto_format_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_format_ecp.md):

  Convert the input ecp (dict) to the internal data format::

- [`gto_format_pseudo`](https://akihav-utu.github.io/RPySCF/reference/gto_format_pseudo.md):

  Convert the input pseudo (dict) to the internal data format.

- [`gto_gaussian_int`](https://akihav-utu.github.io/RPySCF/reference/gto_gaussian_int.md):

  int_0^inf x^n exp(-alpha x^2) dx.

- [`gto_gto_norm`](https://akihav-utu.github.io/RPySCF/reference/gto_gto_norm.md):

  Normalized factor for GTO radial part g=r^l e^{-\alpha r^2}.

- [`gto_load`](https://akihav-utu.github.io/RPySCF/reference/gto_load.md):

  Convert the basis of the given symbol to internal format.

- [`gto_load_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_load_ecp.md):

  Parses ECP database file.

- [`gto_make_atm_env`](https://akihav-utu.github.io/RPySCF/reference/gto_make_atm_env.md):

  Convert the internal format Mole\$\`\_atom\` to the format required by
  libcint integrals.

- [`gto_make_bas_env`](https://akihav-utu.github.io/RPySCF/reference/gto_make_bas_env.md):

  Convert Mole\$basis to the argument bas for libcint integrals.

- [`gto_make_ecp_env`](https://akihav-utu.github.io/RPySCF/reference/gto_make_ecp_env.md):

  Generate the input arguments \_ecpbas for ECP integrals.

- [`gto_make_env`](https://akihav-utu.github.io/RPySCF/reference/gto_make_env.md):

  Generate the input arguments for libcint library based on internal
  format Mole\$\`\_atom\`...

- [`gto_most_diffuse_pgto`](https://akihav-utu.github.io/RPySCF/reference/gto_most_diffuse_pgto.md):

  Returns the exponent, normalization factor and angular momentum of the
  most diffuse...

- [`gto_parse`](https://akihav-utu.github.io/RPySCF/reference/gto_parse.md):

  Parse the basis text which is in NWChem format.

- [`gto_parse_ecp`](https://akihav-utu.github.io/RPySCF/reference/gto_parse_ecp.md):

  Parse ECP text which is in NWChem format.

- [`gto_same_basis_set`](https://akihav-utu.github.io/RPySCF/reference/gto_same_basis_set.md):

  Check whether two molecules use the same basis sets.

- [`gto_to_uncontracted_cartesian_basis`](https://akihav-utu.github.io/RPySCF/reference/gto_to_uncontracted_cartesian_basis.md):

  Decontract the basis of a Mole or a Cell.

- [`gto_uncontracted_basis`](https://akihav-utu.github.io/RPySCF/reference/gto_uncontracted_basis.md),
  [`gto_uncontract`](https://akihav-utu.github.io/RPySCF/reference/gto_uncontracted_basis.md):

  Uncontract internal format \_basis.

## Atomic orbitals

labels, counts and offsets:

- [`gto_ao_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_labels.md):

  Labels of AO basis functions.

- [`gto_ao_loc_2c`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_loc_2c.md):

  Offset of every shell in the spinor basis function spectrum.

- [`gto_ao_loc_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_loc_nr.md):

  Offset of every shell in the spherical basis function spectrum.

- [`gto_aoslice_by_atom`](https://akihav-utu.github.io/RPySCF/reference/gto_aoslice_by_atom.md),
  [`gto_offset_nr_by_atom`](https://akihav-utu.github.io/RPySCF/reference/gto_aoslice_by_atom.md):

  AO offsets for each atom.

- [`gto_cart_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_cart_labels.md):

  Labels of Cartesian GTO functions.

- [`gto_condense_to_shell`](https://akihav-utu.github.io/RPySCF/reference/gto_condense_to_shell.md):

  The given matrix is first partitioned to blocks, based on AO shell as
  delimiter.

- [`gto_get_overlap_cond`](https://akihav-utu.github.io/RPySCF/reference/gto_get_overlap_cond.md):

  Overlap magnitudes measured by -log(overlap) between two shells.

- [`gto_len_cart`](https://akihav-utu.github.io/RPySCF/reference/gto_len_cart.md):

  The number of Cartesian function associated with given angular
  momentum.

- [`gto_len_spinor`](https://akihav-utu.github.io/RPySCF/reference/gto_len_spinor.md):

  The number of spinor associated with given angular momentum and kappa.

- [`gto_nao_2c`](https://akihav-utu.github.io/RPySCF/reference/gto_nao_2c.md):

  Total number of contracted spinor GTOs for the given Mole object.

- [`gto_nao_2c_range`](https://akihav-utu.github.io/RPySCF/reference/gto_nao_2c_range.md):

  Lower and upper boundary of contracted spinor basis functions
  associated with the...

- [`gto_nao_cart`](https://akihav-utu.github.io/RPySCF/reference/gto_nao_cart.md):

  Total number of contracted cartesian GTOs for the given Mole object.

- [`gto_nao_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_nao_nr.md):

  Total number of contracted GTOs for the given Mole object.

- [`gto_nao_nr_range`](https://akihav-utu.github.io/RPySCF/reference/gto_nao_nr_range.md):

  Lower and upper boundary of contracted spherical basis functions
  associated with the...

- [`gto_npgto_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_npgto_nr.md):

  Total number of primitive spherical GTOs for the given Mole object.

- [`gto_offset_2c_by_atom`](https://akihav-utu.github.io/RPySCF/reference/gto_offset_2c_by_atom.md):

  2-component AO offset for each atom.

- [`gto_search_ao_label`](https://akihav-utu.github.io/RPySCF/reference/gto_search_ao_label.md):

  Find the index of the AO basis function based on the given ao_label.

- [`gto_search_ao_nr`](https://akihav-utu.github.io/RPySCF/reference/gto_search_ao_nr.md):

  Search the first basis function id (\*\*not\*\* the shell id) which
  matches the given...

- [`gto_search_ao_r`](https://akihav-utu.github.io/RPySCF/reference/gto_search_ao_r.md):

  Index of a spinor AO from atom, l, j, m and shell.

- [`gto_search_shell_id`](https://akihav-utu.github.io/RPySCF/reference/gto_search_shell_id.md):

  Search the first basis/shell id (\*\*not\*\* the basis function id)
  which matches the...

- [`gto_sph_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_sph_labels.md),
  [`gto_spheric_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_sph_labels.md),
  [`gto_spherical_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_sph_labels.md):

  Labels for spherical GTO functions.

- [`gto_spinor_labels`](https://akihav-utu.github.io/RPySCF/reference/gto_spinor_labels.md):

  Labels of spinor GTO functions.

- [`gto_time_reversal_map`](https://akihav-utu.github.io/RPySCF/reference/gto_time_reversal_map.md):

  The index to map the spinor functions and its time reversal
  counterpart.

## Integrals and orbital values on grids

- [`gto_eval_gto`](https://akihav-utu.github.io/RPySCF/reference/gto_eval_gto.md):

  Evaluate atomic orbitals on grid points.

- [`gto_getints`](https://akihav-utu.github.io/RPySCF/reference/gto_getints.md):

  1e and 2e integral generator.

- [`gto_getints_by_shell`](https://akihav-utu.github.io/RPySCF/reference/gto_getints_by_shell.md):

  For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e,
  2-center-2e or...

- [`gto_intor_cross`](https://akihav-utu.github.io/RPySCF/reference/gto_intor_cross.md):

  1-electron integrals from two molecules like.

## Angular-momentum transformations

- [`gto_ao_rotation_matrix`](https://akihav-utu.github.io/RPySCF/reference/gto_ao_rotation_matrix.md):

  Matrix u to rotate AO basis to a new orientation.

- [`gto_cart2sph`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2sph.md):

  Cartesian to real spherical transformation matrix.

- [`gto_cart2spinor_kappa`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2spinor_kappa.md),
  [`gto_cart2j_kappa`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2spinor_kappa.md):

  Cartesian to spinor transformation matrix for kappa.

- [`gto_cart2spinor_l`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2spinor_l.md),
  [`gto_cart2j_l`](https://akihav-utu.github.io/RPySCF/reference/gto_cart2spinor_l.md):

  Cartesian to spinor transformation matrix for angular moment l.

- [`gto_sph2spinor_kappa`](https://akihav-utu.github.io/RPySCF/reference/gto_sph2spinor_kappa.md):

  Real spherical to spinor transformation matrix for kappa.

- [`gto_sph2spinor_l`](https://akihav-utu.github.io/RPySCF/reference/gto_sph2spinor_l.md):

  Real spherical to spinor transformation matrix for angular moment l.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("gto.basis")`: `basis`, `cmd_args`, `ecp`, `ft_ao`,
`mole`, `moleintor`, `ppnl_velgauge`.

## Constants

Module-level constants, read as `gto$NAME`: `ANG_OF`, `ARGPARSE`,
`AS_ECPBAS_OFFSET`, `AS_NECPBAS`, `AS_RINV_ORIG_ATOM`, `ATM_SLOTS`,
`ATOM_OF`, `BASE`, `BAS_SLOTS`, `BSE_META`, `CHARGE_OF`, `CHECK_GEOM`,
`DISABLE_EVAL`, `DUMPINPUT`, `ELEMENTS`, `ELEMENTS_PROTON`, `KAPPA_OF`,
`NCTR_OF`, `NGRIDS`, `NORMALIZE_GTO`, `NPRIM_OF`, `NUC_ECP`,
`NUC_FRAC_CHARGE`, `NUC_GAUSS`, `NUC_MOD_OF`, `NUC_POINT`,
`NUMBERED_ATOM_LABEL`, `PTR_COEFF`, `PTR_COMMON_ORIG`, `PTR_COORD`,
`PTR_ENV_START`, `PTR_EXP`, `PTR_EXPCUTOFF`, `PTR_F12_ZETA`,
`PTR_FRAC_CHARGE`, `PTR_GRIDS`, `PTR_GTG_ZETA`, `PTR_RADIUS`,
`PTR_RANGE_OMEGA`, `PTR_RINV_ORIG`, `PTR_RINV_ZETA`, `PTR_ZETA`,
`RADI_POWER`, `SO_TYPE_OF`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).

## Examples

``` r
# the Python module, original names
mol <- gto$M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
             basis = "cc-pvdz", verbose = 0L)
# the generated wrapper (same object, R help page, int conversion)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
              basis = "cc-pvdz", verbose = 0)
gto_same_mol(mol, mol2)
#> [1] TRUE
head(gto_ao_labels(mol))
#> [1] "0 O 1s    " "0 O 2s    " "0 O 3s    " "0 O 2px   " "0 O 2py   "
#> [6] "0 O 2pz   "
gto$ANG_OF   # a module constant
#> [1] 1
```
