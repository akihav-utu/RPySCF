# Molecular structure (pyscf.gto)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module gto: molecular structure, basis sets and integrals
#'
#' \code{gto} is the Python module \code{pyscf.gto} itself. Any of its attributes is reached with \code{$} and its Python name, e.g. \code{gto$M(...)}. Molecules (\code{Mole} objects), basis sets, effective core potentials, atomic-orbital bookkeeping and integrals.
#'
#' Every public function and class of \code{pyscf.gto} has an R wrapper named \code{gto_<Python name>} (103 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{gto_M}} and \code{\link{gto_Mole}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @format A Python module object (class \code{python.builtin.module}).
#' @usage gto
#'
#' @section Building, copying and serializing molecules:
#' \describe{
#'   \item{\code{\link{gto_cart2zmat}}}{Convert Cartesian coordinates to a Z-matrix.}
#'   \item{\code{\link{gto_chiral_mol}}}{Detect whether the given molecule is chiral molecule or two molecules are chiral isomers.}
#'   \item{\code{\link{gto_conc_mol}}}{Concatenate two Mole objects.}
#'   \item{\code{\link{gto_copy}}}{Deepcopy of the given Mole object.}
#'   \item{\code{\link{gto_dumps}}}{Serialize Mole object to a JSON formatted str.}
#'   \item{\code{\link{gto_from_zmatrix}}, \code{\link{gto_zmat}}, \code{\link{gto_zmat2cart}}}{Convert a Z-matrix to Cartesian coordinates.}
#'   \item{\code{\link{gto_fromfile}}}{Read molecular geometry from a file (in testing).}
#'   \item{\code{\link{gto_fromstring}}}{Convert the string of the specified format to internal format (in testing).}
#'   \item{\code{\link{gto_loads}}}{Deserialize a str containing a JSON document to a Mole object.}
#'   \item{\code{\link{gto_M}}}{Build a molecule.}
#'   \item{\code{\link{gto_Mole}}}{Create a Mole object (not yet built).}
#'   \item{\code{\link{gto_pack}}}{Pack the input args of Mole to a dict.}
#'   \item{\code{\link{gto_same_mol}}, \code{\link{gto_is_same_mol}}}{Compare the two molecules whether they have the same structure.}
#'   \item{\code{\link{gto_tofile}}}{Write molecular geometry to a file of the required format.}
#'   \item{\code{\link{gto_tostring}}}{Convert molecular geometry to a string of the required format.}
#'   \item{\code{\link{gto_unpack}}}{Unpack a dict which is packed by pack, to generate the input arguments for Mole object.}
#'   \item{\code{\link{pyscf_M}}}{Build a molecule or, with lattice vectors a, a periodic cell.}
#' }
#'
#' @section Atoms, geometry and nuclear properties:
#' \describe{
#'   \item{\code{\link{gto_atom_mass_list}}}{A list of mass for all atoms in the molecule.}
#'   \item{\code{\link{gto_atom_types}}}{symmetry inequivalent atoms.}
#'   \item{\code{\link{gto_charge}}}{Nuclear charge of an element.}
#'   \item{\code{\link{gto_classical_coulomb_energy}}, \code{\link{gto_energy_nuc}}}{Compute nuclear repulsion energy (AU) or static Coulomb energy.}
#'   \item{\code{\link{gto_format_atom}}}{Convert the input Mole$atom to the internal data format.}
#'   \item{\code{\link{gto_inertia_moment}}}{Moment of inertia tensor.}
#'   \item{\code{\link{gto_inter_distance}}}{Inter-particle distance array.}
#'   \item{\code{\link{gto_is_au}}}{Return whether the unit is recognized as A.U.}
#'   \item{\code{\link{gto_is_ghost_atom}}}{Whether an atom symbol denotes a ghost atom.}
#'   \item{\code{\link{gto_tot_electrons}}}{Total number of electrons for the given molecule.}
#' }
#'
#' @section Basis sets, ECPs and nuclear models:
#' \describe{
#'   \item{\code{\link{gto_basis_load}}}{Convert the basis of the given symbol to internal format.}
#'   \item{\code{\link{gto_bse_predefined_ecp}}}{Find ECP names for a given list of atoms from BSE database.}
#'   \item{\code{\link{gto_classify_ecp_pseudo}}}{Check whether ecp keywords are presented in pp and whether pp keywords are presented...}
#'   \item{\code{\link{gto_conc_env}}}{Concatenate two Mole's integral parameters.}
#'   \item{\code{\link{gto_contract}}, \code{\link{gto_contracted_basis}}}{Segmented contracted basis -> general contracted basis.}
#'   \item{\code{\link{gto_core_configuration}}}{Core shells per angular momentum for a given number of core electrons.}
#'   \item{\code{\link{gto_decontract_basis}}}{Decontract the basis of a Mole or a Cell.}
#'   \item{\code{\link{gto_dyall_nuc_mod}}}{Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm *...}
#'   \item{\code{\link{gto_expand_etb}}}{Generate the exponents of even tempered basis for Mole$basis.}
#'   \item{\code{\link{gto_expand_etbs}}, \code{\link{gto_etbs}}}{Generate even tempered basis.}
#'   \item{\code{\link{gto_extract_pgto_params}}}{A helper function to extract exponents and contraction coefficients of the most...}
#'   \item{\code{\link{gto_fakemol_for_cgtf_charge}}}{Constructs a "fake" Mole object that has **a Gaussian charge distribution** at the...}
#'   \item{\code{\link{gto_fakemol_for_charges}}}{Construct a fake Mole object representing charges located at the given coordinates.}
#'   \item{\code{\link{gto_filatov_nuc_mod}}}{Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm *...}
#'   \item{\code{\link{gto_format_basis}}}{Convert the input Mole$basis to the internal data format.}
#'   \item{\code{\link{gto_format_ecp}}}{Convert the input ecp (dict) to the internal data format::}
#'   \item{\code{\link{gto_format_pseudo}}}{Convert the input pseudo (dict) to the internal data format.}
#'   \item{\code{\link{gto_gaussian_int}}}{int_0^inf x^n exp(-alpha x^2) dx.}
#'   \item{\code{\link{gto_gto_norm}}}{Normalized factor for GTO radial part   g=r^l e^\{-\\alpha r^2\}.}
#'   \item{\code{\link{gto_load}}}{Convert the basis of the given symbol to internal format.}
#'   \item{\code{\link{gto_load_ecp}}}{Parses ECP database file.}
#'   \item{\code{\link{gto_make_atm_env}}}{Convert the internal format Mole$`_atom` to the format required by libcint integrals.}
#'   \item{\code{\link{gto_make_bas_env}}}{Convert Mole$basis to the argument bas for libcint integrals.}
#'   \item{\code{\link{gto_make_ecp_env}}}{Generate the input arguments _ecpbas for ECP integrals.}
#'   \item{\code{\link{gto_make_env}}}{Generate the input arguments for libcint library based on internal format Mole$`_atom`...}
#'   \item{\code{\link{gto_most_diffuse_pgto}}}{Returns the exponent, normalization factor and angular momentum of the most diffuse...}
#'   \item{\code{\link{gto_parse}}}{Parse the basis text which is in NWChem format.}
#'   \item{\code{\link{gto_parse_ecp}}}{Parse ECP text which is in NWChem format.}
#'   \item{\code{\link{gto_same_basis_set}}}{Check whether two molecules use the same basis sets.}
#'   \item{\code{\link{gto_to_uncontracted_cartesian_basis}}}{Decontract the basis of a Mole or a Cell.}
#'   \item{\code{\link{gto_uncontracted_basis}}, \code{\link{gto_uncontract}}}{Uncontract internal format _basis.}
#' }
#'
#' @section Atomic orbitals: labels, counts and offsets:
#' \describe{
#'   \item{\code{\link{gto_ao_labels}}}{Labels of AO basis functions.}
#'   \item{\code{\link{gto_ao_loc_2c}}}{Offset of every shell in the spinor basis function spectrum.}
#'   \item{\code{\link{gto_ao_loc_nr}}}{Offset of every shell in the spherical basis function spectrum.}
#'   \item{\code{\link{gto_aoslice_by_atom}}, \code{\link{gto_offset_nr_by_atom}}}{AO offsets for each atom.}
#'   \item{\code{\link{gto_cart_labels}}}{Labels of Cartesian GTO functions.}
#'   \item{\code{\link{gto_condense_to_shell}}}{The given matrix is first partitioned to blocks, based on AO shell as delimiter.}
#'   \item{\code{\link{gto_get_overlap_cond}}}{Overlap magnitudes measured by -log(overlap) between two shells.}
#'   \item{\code{\link{gto_len_cart}}}{The number of Cartesian function associated with given angular momentum.}
#'   \item{\code{\link{gto_len_spinor}}}{The number of spinor associated with given angular momentum and kappa.}
#'   \item{\code{\link{gto_nao_2c}}}{Total number of contracted spinor GTOs for the given Mole object.}
#'   \item{\code{\link{gto_nao_2c_range}}}{Lower and upper boundary of contracted spinor basis functions associated with the...}
#'   \item{\code{\link{gto_nao_cart}}}{Total number of contracted cartesian GTOs for the given Mole object.}
#'   \item{\code{\link{gto_nao_nr}}}{Total number of contracted GTOs for the given Mole object.}
#'   \item{\code{\link{gto_nao_nr_range}}}{Lower and upper boundary of contracted spherical basis functions associated with the...}
#'   \item{\code{\link{gto_npgto_nr}}}{Total number of primitive spherical GTOs for the given Mole object.}
#'   \item{\code{\link{gto_offset_2c_by_atom}}}{2-component AO offset for each atom.}
#'   \item{\code{\link{gto_search_ao_label}}}{Find the index of the AO basis function based on the given ao_label.}
#'   \item{\code{\link{gto_search_ao_nr}}}{Search the first basis function id (**not** the shell id) which matches the given...}
#'   \item{\code{\link{gto_search_ao_r}}}{Index of a spinor AO from atom, l, j, m and shell.}
#'   \item{\code{\link{gto_search_shell_id}}}{Search the first basis/shell id (**not** the basis function id) which matches the...}
#'   \item{\code{\link{gto_sph_labels}}, \code{\link{gto_spheric_labels}}, \code{\link{gto_spherical_labels}}}{Labels for spherical GTO functions.}
#'   \item{\code{\link{gto_spinor_labels}}}{Labels of spinor GTO functions.}
#'   \item{\code{\link{gto_time_reversal_map}}}{The index to map the spinor functions and its time reversal counterpart.}
#' }
#'
#' @section Integrals and orbital values on grids:
#' \describe{
#'   \item{\code{\link{gto_eval_gto}}}{Evaluate atomic orbitals on grid points.}
#'   \item{\code{\link{gto_getints}}}{1e and 2e integral generator.}
#'   \item{\code{\link{gto_getints_by_shell}}}{For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e, 2-center-2e or...}
#'   \item{\code{\link{gto_intor_cross}}}{1-electron integrals from two molecules like.}
#' }
#'
#' @section Angular-momentum transformations:
#' \describe{
#'   \item{\code{\link{gto_ao_rotation_matrix}}}{Matrix u to rotate AO basis to a new orientation.}
#'   \item{\code{\link{gto_cart2sph}}}{Cartesian to real spherical transformation matrix.}
#'   \item{\code{\link{gto_cart2spinor_kappa}}, \code{\link{gto_cart2j_kappa}}}{Cartesian to spinor transformation matrix for kappa.}
#'   \item{\code{\link{gto_cart2spinor_l}}, \code{\link{gto_cart2j_l}}}{Cartesian to spinor transformation matrix for angular moment l.}
#'   \item{\code{\link{gto_sph2spinor_kappa}}}{Real spherical to spinor transformation matrix for kappa.}
#'   \item{\code{\link{gto_sph2spinor_l}}}{Real spherical to spinor transformation matrix for angular moment l.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("gto.basis")}: \code{basis}, \code{cmd_args}, \code{ecp}, \code{ft_ao}, \code{mole}, \code{moleintor}, \code{ppnl_velgauge}.
#'
#' @section Constants:
#' Module-level constants, read as \code{gto$NAME}: \code{ANG_OF}, \code{ARGPARSE}, \code{AS_ECPBAS_OFFSET}, \code{AS_NECPBAS}, \code{AS_RINV_ORIG_ATOM}, \code{ATM_SLOTS}, \code{ATOM_OF}, \code{BASE}, \code{BAS_SLOTS}, \code{BSE_META}, \code{CHARGE_OF}, \code{CHECK_GEOM}, \code{DISABLE_EVAL}, \code{DUMPINPUT}, \code{ELEMENTS}, \code{ELEMENTS_PROTON}, \code{KAPPA_OF}, \code{NCTR_OF}, \code{NGRIDS}, \code{NORMALIZE_GTO}, \code{NPRIM_OF}, \code{NUC_ECP}, \code{NUC_FRAC_CHARGE}, \code{NUC_GAUSS}, \code{NUC_MOD_OF}, \code{NUC_POINT}, \code{NUMBERED_ATOM_LABEL}, \code{PTR_COEFF}, \code{PTR_COMMON_ORIG}, \code{PTR_COORD}, \code{PTR_ENV_START}, \code{PTR_EXP}, \code{PTR_EXPCUTOFF}, \code{PTR_F12_ZETA}, \code{PTR_FRAC_CHARGE}, \code{PTR_GRIDS}, \code{PTR_GTG_ZETA}, \code{PTR_RADIUS}, \code{PTR_RANGE_OMEGA}, \code{PTR_RINV_ORIG}, \code{PTR_RINV_ZETA}, \code{PTR_ZETA}, \code{RADI_POWER}, \code{SO_TYPE_OF}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name gto
#' @aliases pyscf.gto
#' @noMd
#' @examplesIf RPySCF::pyscf_available()
#' # the Python module, original names
#' mol <- gto$M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "cc-pvdz", verbose = 0L)
#' # the generated wrapper (same object, R help page, int conversion)
#' mol2 <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'               basis = "cc-pvdz", verbose = 0)
#' gto_same_mol(mol, mol2)
#' head(gto_ao_labels(mol))
#' gto$ANG_OF   # a module constant
NULL

#' Build a molecule (\code{pyscf.gto.M})
#'
#' This is a shortcut to build up Mole object. R interface to the Python object \code{pyscf.gto.M}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.M} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{verbose}, \code{max_memory}, \code{charge}, \code{spin} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atom list or str. To define molecular structure. PySCF default: \code{NULL}.
#' @param basis dict or str. To define basis set. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{"sto-3g"}).
#' @param verbose int. Print level.  If given, overwrite \code{Mole$verbose}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{3L}).
#' @param output str or NULL. Output file.  If given, overwrite \code{Mole$output}. PySCF default: \code{NULL}.
#' @param max_memory int, float. Allowd memory in MB.  If given, overwrite \code{Mole$max_memory}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{4000L}).
#' @param unit PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{"angstrom"}).
#' @param nucmod dict or str. Nuclear model.  If given, overwrite \code{Mole$nucmod}. PySCF default: \code{NULL}.
#' @param ecp Effective core potentials (ECPs): one ECP name for all atoms (character, e.g. \code{"lanl2dz"}; atoms without that ECP keep all electrons), or a named list mapping element symbols (or atom labels) to ECP names or to ECP data in PySCF format (e.g. from \code{\link{gto_parse_ecp}}). The core electrons are removed from the molecule. A GTH pseudopotential name (e.g. \code{"gth-pade"}) is moved to \code{pseudo} only when \code{pseudo} is also given; otherwise it gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param pseudo GTH pseudopotentials: one name for all atoms (character, e.g. \code{"gth-pade"}, used with a GTH basis such as \code{"gth-szv"}), or a named list mapping element symbols to names or data. The nuclear charges become the valence charges. An ECP name given here (e.g. \code{"lanl2dz"}) is moved to \code{ecp}; defining the same element in both \code{ecp} and \code{pseudo} gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param charge int. Charge of molecule. It affects the electron numbers If given, overwrite \code{Mole$charge}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{0L}).
#' @param spin int. 2S, num. alpha electrons - num. beta electrons to control multiplicity. If setting spin = NULL , multiplicity will be guessed based on the neutral molecule. If given, overwrite \code{Mole$spin}. PySCF default: \code{0L}.
#' @param symmetry bool or str. Whether to use symmetry.  If given a string of point group name, the given point group symmetry will be used. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{FALSE}).
#' @param symmetry_subgroup Character. Point group (an Abelian subgroup of the detected symmetry, e.g. \code{"Cs"} or \code{"C2v"}) to use when \code{symmetry = TRUE}; it sets \code{mol$groupname}. It is ignored when \code{symmetry} is a group name or \code{FALSE}. A group that is not such a subgroup gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param cart PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{FALSE}).
#' @param magmom list. Collinear spin of each atom. Default is [0.0,]*natm. PySCF default: \code{NULL}.
#' @param ... Further keyword arguments for \code{Mole.build}, or \code{Mole} attributes.
#' @return A built PySCF \code{Mole} object (Python class \code{pyscf.gto.mole.Mole}).
#' @section Methods:
#' Methods of the returned \code{pyscf.gto.mole.Mole} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$build(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)}}{Setup molecule and initialize some control parameters}
#'   \item{\code{$intor(intor, comp = NULL, hermi = 0L, aosym = "s1", out = NULL, shls_slice = NULL, grids = NULL)}}{Integral generator}
#'   \item{\code{$intor_symmetric(intor, comp = NULL, grids = NULL)}}{One-electron integral generator}
#'   \item{\code{$ao_labels(fmt = TRUE, base = 0L)}}{Labels of AO basis functions}
#'   \item{\code{$nao_nr(cart = NULL)}}{Total number of contracted GTOs for the given \code{Mole} object}
#'   \item{\code{$energy_nuc(charges = NULL, coords = NULL)}}{Compute nuclear repulsion energy (AU) or static Coulomb energy}
#'   \item{\code{$atom_coords(unit = "Bohr")}}{do.call(rbind, lapply(seq_len(mol$natm) - 1L, function(i) mol$atom_coord(i)))}
#'   \item{\code{$atom_symbol(atm_id)}}{For the given atom id, return the input symbol (without striping special characters)}
#'   \item{\code{$atom_charges()}}{do.call(rbind, lapply(seq_len(mol$natm) - 1L, function(i) mol$atom_charge(i)))}
#'   \item{\code{$tot_electrons()}}{Total number of electrons for the given molecule}
#'   \item{\code{$search_ao_label(label)}}{Find the index of the AO basis function based on the given ao_label}
#'   \item{\code{$aoslice_by_atom(ao_loc = NULL)}}{AO offsets for each atom}
#'   \item{\code{$set_geom_(atoms_or_coords, unit = NULL, symmetry = NULL, inplace = TRUE)}}{Update geometry}
#'   \item{\code{$copy(deep = TRUE)}}{Deepcopy of the given \code{Mole} object}
#'   \item{\code{$tostring(format = "raw")}}{Convert molecular geometry to a string of the required format}
#'   \item{\code{$eval_gto(eval_name, coords, comp = NULL, shls_slice = NULL, non0tab = NULL, ao_loc = NULL, cutoff = NULL, out = NULL)}}{Evaluate AO function value on the given grids,}
#' }
#'
#' @section Properties:
#' Read-only values of the returned object, e.g. \code{x$natm}:
#' \describe{
#'   \item{\code{natm}}{Number of atoms.}
#'   \item{\code{nbas}}{Number of shells.}
#'   \item{\code{nao}}{Number of atomic orbitals (spherical or Cartesian, following cart).}
#'   \item{\code{nelec}}{Numbers of alpha and beta electrons (a list of two integers).}
#'   \item{\code{nelectron}}{Total number of electrons.}
#'   \item{\code{nao_cart}}{Number of Cartesian atomic orbitals.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.M} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' This is a shortcut to build up Mole object.
#'
#' Args: Same to Mole$build
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "6-31g")
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$M} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587",
#'              basis = "6-31g*", verbose = 0)
#' mol
#' mol$nao
#' S <- mol$intor("int1e_ovlp")
#' dim(S)
gto_M <- function(atom = NULL, basis = NULL, verbose = NULL, output = NULL,
                  max_memory = NULL, unit = NULL, nucmod = NULL, ecp = NULL,
                  pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL,
                  symmetry_subgroup = NULL, cart = NULL, magmom = NULL, ...) {
  .pyscf_call("pyscf.gto", "M", .supplied_args(),
              int_args = c("verbose", "max_memory", "charge", "spin"))
}

#' Build a molecule or, with lattice vectors a, a periodic cell (\code{pyscf.M})
#'
#' Main driver to create Molecule object (mol) or Material crystal object (cell) R interface to the Python object \code{pyscf.M}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.M} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{verbose}, \code{max_memory}, \code{charge}, \code{spin} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atom list or str. To define molecular structure. PySCF default: \code{NULL}.
#' @param basis dict or str. To define basis set. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{"sto-3g"}).
#' @param verbose int. Print level.  If given, overwrite \code{Mole$verbose}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{3L}).
#' @param output str or NULL. Output file.  If given, overwrite \code{Mole$output}. PySCF default: \code{NULL}.
#' @param max_memory int, float. Allowd memory in MB.  If given, overwrite \code{Mole$max_memory}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{4000L}).
#' @param unit PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{"angstrom"}).
#' @param nucmod dict or str. Nuclear model.  If given, overwrite \code{Mole$nucmod}. PySCF default: \code{NULL}.
#' @param ecp Effective core potentials (ECPs): one ECP name for all atoms (character, e.g. \code{"lanl2dz"}; atoms without that ECP keep all electrons), or a named list mapping element symbols (or atom labels) to ECP names or to ECP data in PySCF format (e.g. from \code{\link{gto_parse_ecp}}). The core electrons are removed from the molecule. A GTH pseudopotential name (e.g. \code{"gth-pade"}) is moved to \code{pseudo} only when \code{pseudo} is also given; otherwise it gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param pseudo GTH pseudopotentials: one name for all atoms (character, e.g. \code{"gth-pade"}, used with a GTH basis such as \code{"gth-szv"}), or a named list mapping element symbols to names or data. The nuclear charges become the valence charges. An ECP name given here (e.g. \code{"lanl2dz"}) is moved to \code{ecp}; defining the same element in both \code{ecp} and \code{pseudo} gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param charge int. Charge of molecule. It affects the electron numbers If given, overwrite \code{Mole$charge}. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{0L}).
#' @param spin int. 2S, num. alpha electrons - num. beta electrons to control multiplicity. If setting spin = NULL , multiplicity will be guessed based on the neutral molecule. If given, overwrite \code{Mole$spin}. PySCF default: \code{0L}.
#' @param symmetry bool or str. Whether to use symmetry.  If given a string of point group name, the given point group symmetry will be used. PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{FALSE}).
#' @param symmetry_subgroup Character. Point group (an Abelian subgroup of the detected symmetry, e.g. \code{"Cs"} or \code{"C2v"}) to use when \code{symmetry = TRUE}; it sets \code{mol$groupname}. It is ignored when \code{symmetry} is a group name or \code{FALSE}. A group that is not such a subgroup gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param cart PySCF default: \code{NULL}, i.e. keep the attribute of \code{Mole} (\code{FALSE}).
#' @param magmom list. Collinear spin of each atom. Default is [0.0,]*natm. PySCF default: \code{NULL}.
#' @param ... Further keyword arguments: \code{Mole.build} arguments or \code{Mole} attributes; for a periodic cell the lattice vectors \code{a} and other \code{pyscf.pbc.gto.Cell} attributes (e.g. \code{pseudo}, \code{mesh}, \code{ke_cutoff}).
#' @return A built PySCF \code{Mole} object, or a \code{pyscf.pbc.gto.cell.Cell} object if lattice vectors \code{a} are given. Python \code{pyscf.M} calls \code{pyscf.gto.M} or \code{pyscf.pbc.gto.M}; see \code{\link{gto_M}} for the methods of \code{Mole}.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.M} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Main driver to create Molecule object (mol) or Material crystal object (cell)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{pyscf$M} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- pyscf_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1, verbose = 0)
#' class(mol)[1]
#' cell <- pyscf_M(atom = "He 0 0 0", basis = "sto-3g", a = diag(3) * 4, verbose = 0)
#' class(cell)[1]
pyscf_M <- function(atom = NULL, basis = NULL, verbose = NULL, output = NULL,
                    max_memory = NULL, unit = NULL, nucmod = NULL, ecp = NULL,
                    pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL,
                    symmetry_subgroup = NULL, cart = NULL, magmom = NULL, ...) {
  .pyscf_call("pyscf", "M", .supplied_args(),
              int_args = c("verbose", "max_memory", "charge", "spin"))
}

#' Create a Mole object (not yet built) (\code{pyscf.gto.Mole})
#'
#' A Mole object to hold the basic information of a molecule. R interface to the Python object \code{pyscf.gto.Mole}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.Mole} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object and then sets the attributes given in \code{...}, the same as \code{gto$Mole()$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return An unbuilt PySCF \code{Mole} object; call \code{$build()} before use.
#' @section Methods:
#' Methods of the returned \code{pyscf.gto.mole.Mole} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$build(dump_input = TRUE, parse_arg = FALSE, verbose = NULL, output = NULL, max_memory = NULL, atom = NULL, basis = NULL, unit = NULL, nucmod = NULL, ecp = NULL, pseudo = NULL, charge = NULL, spin = 0L, symmetry = NULL, symmetry_subgroup = NULL, cart = NULL, magmom = NULL)}}{Setup molecule and initialize some control parameters}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{basis}}{(Installed default: \code{"sto-3g"}.)}
#'   \item{\code{cart}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{charge}}{(Installed default: \code{0}.)}
#'   \item{\code{groupname}}{(Installed default: \code{"C1"}.)}
#'   \item{\code{incore_anyway}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{irrep_id}}{(Installed default: \code{NULL}.)}
#'   \item{\code{irrep_name}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{output}}{(Installed default: \code{NULL}.)}
#'   \item{\code{pseudo}}{(Installed default: \code{NULL}.)}
#'   \item{\code{spin}}{(Installed default: \code{0}.)}
#'   \item{\code{symm_orb}}{(Installed default: \code{NULL}.)}
#'   \item{\code{symmetry}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{symmetry_subgroup}}{(Installed default: \code{NULL}.)}
#'   \item{\code{topgroup}}{(Installed default: \code{"C1"}.)}
#'   \item{\code{unit}}{(Installed default: \code{"angstrom"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{3}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.Mole} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' A Mole object to hold the basic information of a molecule.
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$Mole} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_Mole(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
#' mol$build()
#' mol$nelectron
gto_Mole <- function(...) {
  obj <- .pyscf_call("pyscf.gto", "Mole", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Convert the input Mole$atom to the internal data format (\code{pyscf.gto.format_atom})
#'
#' Convert the input \code{Mole$atom} to the internal data format. Including, changing the nuclear charge to atom symbol, converting the coordinates to AU, rotate and shift the molecule. If the \code{Mole$atom} is a string, it takes ";" and "\\n" for the mark to separate atoms;  "," and arbitrary length of blank space to separate the individual terms for an atom.  Blank line will be ignored. R interface to the Python object \code{pyscf.gto.format_atom}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.format_atom} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{origin} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms list or str. the same to \code{Mole$atom}
#' @param origin ndarray. new axis origin. PySCF default: \code{0L}.
#' @param axes ndarray. (new_x, new_y, new_z), new coordinates. PySCF default: \code{NULL}.
#' @param unit str or number. If unit is one of strings (B, b, Bohr, bohr, AU, au), the coordinates of the input atoms are the atomic unit;  If unit is one of strings (A, a, Angstrom, angstrom, Ang, ang), the coordinates are in the unit of angstrom;  If a number is given, the number are considered as the Bohr value (in angstrom), which should be around 0.53. Set unit=1 if wishing to preserve the unit of the coordinates. PySCF default: \code{"angstrom"}.
#' @return "atoms" in the internal format. The internal format is | atom = [[atom1, (x, y, z)], |         [atom2, (x, y, z)], |         ... |         [atomN, (x, y, z)]]
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.format_atom} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the input Mole$atom to the internal data format.
#' Including, changing the nuclear charge to atom symbol, converting the
#' coordinates to AU, rotate and shift the molecule.
#' If the Mole$atom is a string, it takes ";" and "\\n"
#' for the mark to separate atoms;  "," and arbitrary length of blank space
#' to separate the individual terms for an atom.  Blank line will be ignored.
#'
#' Args:
#'     atoms : list or str
#'         the same to Mole$atom
#'
#' Kwargs:
#'     origin : ndarray
#'         new axis origin.
#'     axes : ndarray
#'         (new_x, new_y, new_z), new coordinates
#'     unit : str or number
#'         If unit is one of strings (B, b, Bohr, bohr, AU, au), the coordinates
#'         of the input atoms are the atomic unit;  If unit is one of strings
#'         (A, a, Angstrom, angstrom, Ang, ang), the coordinates are in the
#'         unit of angstrom;  If a number is given, the number are considered
#'         as the Bohr value (in angstrom), which should be around 0.53.
#'         Set unit=1 if wishing to preserve the unit of the coordinates.
#'
#' Returns:
#'     "atoms" in the internal format. The internal format is
#'         | atom = [[atom1, (x, y, z)],
#'         |         [atom2, (x, y, z)],
#'         |         ...
#'         |         [atomN, (x, y, z)]]
#'
#' Examples:
#'
#' > gto_format_atom("9,0,0,0; h@@1 0 0 1", origin = c(1L, 1L, 1L))
#' [['F', [-1.0, -1.0, -1.0]], ['H@@1', [-1.0, -1.0, 0.0]]]
#' > gto_format_atom(list("9,0,0,0", list(1L, c(0L, 0L, 1L))), origin = c(1L, 1L, 1L))
#' [['F', [-1.0, -1.0, -1.0]], ['H', [-1, -1, 0]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$format_atom} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' gto_format_atom("O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", unit = "angstrom")
gto_format_atom <- function(atoms, origin = 0L, axes = NULL,
                            unit = "angstrom") {
  .pyscf_call("pyscf.gto", "format_atom", .supplied_args(),
              int_args = c("origin"))
}

#' Convert the input Mole$basis to the internal data format (\code{pyscf.gto.format_basis})
#'
#' Convert the input \code{Mole$basis} to the internal data format. R interface to the Python object \code{pyscf.gto.format_basis}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.format_basis} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param basis_tab dict. Similar to \code{Mole$basis}, it **cannot** be a str
#' @param sort_basis Logical. If \code{TRUE}, the shells of each element are sorted by angular momentum (s shells first, then p, d, ...), as needed e.g. for basis decontraction; if \code{FALSE} they keep their input order. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @return Formatted \code{Mole$basis}
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.format_basis} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the input Mole$basis to the internal data format.
#'
#' ``\{ atom: [(l, ((-exp, c_1, c_2, ..),
#'                 (-exp, c_1, c_2, ..))),
#'            (l, ((-exp, c_1, c_2, ..),
#'                 (-exp, c_1, c_2, ..)))], ... \}``
#'
#' Args:
#'     basis_tab : dict
#'         Similar to Mole$basis, it **cannot** be a str
#'
#' Returns:
#'     Formatted Mole$basis
#'
#' Examples:
#'
#' > gto_format_basis(list(H = "sto-3g", `H^2` = "3-21g"))
#' \{'H': [[0,
#'     [3.4252509099999999, 0.15432897000000001],
#'     [0.62391373000000006, 0.53532813999999995],
#'     [0.16885539999999999, 0.44463454000000002]]],
#'  'H^2': [[0,
#'     [5.4471780000000001, 0.15628500000000001],
#'     [0.82454700000000003, 0.90469100000000002]],
#'     [0, [0.18319199999999999, 1.0]]]\}
#'
#' > gto_format_basis(list(H = "gth-szv"))
#' \{'H': [[0,
#'     (8.3744350009, -0.0283380461),
#'     (1.8058681460, -0.1333810052),
#'     (0.4852528328, -0.3995676063),
#'     (0.1658236932, -0.5531027541)]]\}
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$format_basis} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' b <- gto_format_basis(list(H = "sto-3g"))
#' str(b$H)
gto_format_basis <- function(basis_tab, sort_basis = TRUE) {
  .pyscf_call("pyscf.gto", "format_basis", .supplied_args())
}

#' Convert the basis of the given symbol to internal format (\code{pyscf.gto.basis.load})
#'
#' Convert the basis of the given symbol to internal format R interface to the Python object \code{pyscf.gto.basis.load}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.basis.load} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param filename_or_basisname str. Case insensitive basis set name. Special characters will be removed. or a string of "path/to/file" which stores the basis functions
#' @param symb str. Atomic symbol, Special characters will be removed.
#' @param optimize Logical. Applies to basis sets read from a file or from basis text (NWChem or CP2K format). If \code{TRUE}, shells of the same angular momentum that are written as separate (segmented) contractions are merged into one generally contracted shell over their common primitive exponents; if \code{FALSE} each contraction stays a separate shell (primitives with zero coefficient are dropped). The basis functions are the same. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.basis.load} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the basis of the given symbol to internal format
#'
#' Args:
#'     filename_or_basisname : str
#'         Case insensitive basis set name. Special characters will be removed.
#'         or a string of "path/to/file" which stores the basis functions
#'     symb : str
#'         Atomic symbol, Special characters will be removed.
#'
#' Examples:
#'     Load STO 3G basis of carbon to oxygen atom
#'
#' > mol <- gto_Mole()
#' > mol$basis <- list(O = gto_basis_load("sto-3g", "C"))
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{pyscf_import("gto.basis")$load} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' str(gto_basis_load("sto-3g", "O"))
gto_basis_load <- function(filename_or_basisname, symb, optimize = FALSE) {
  .pyscf_call("pyscf.gto.basis", "load", .supplied_args())
}

#' Concatenate two Mole objects (\code{pyscf.gto.conc_mol})
#'
#' Concatenate two Mole objects. R interface to the Python object \code{pyscf.gto.conc_mol}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.conc_mol} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 The first molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 The second molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.conc_mol} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Concatenate two Mole objects.
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$conc_mol} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
#' he <- gto_M(atom = "He 0 0 5", verbose = 0)
#' gto_conc_mol(h2, he)$natm
gto_conc_mol <- function(mol1, mol2) {
  .pyscf_call("pyscf.gto", "conc_mol", .supplied_args())
}

#' Inter-particle distance array (\code{pyscf.gto.inter_distance})
#'
#' Inter-particle distance array R interface to the Python object \code{pyscf.gto.inter_distance}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.inter_distance} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param coords Numeric matrix of Cartesian coordinates, one row (x, y, z) per point. \code{NULL} uses the atom coordinates of \code{mol} in Bohr (\code{mol$atom_coords()}). The distances are in the unit of the coordinates. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.inter_distance} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Inter-particle distance array
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$inter_distance} for direct access to the Python object.
#' @noMd
#' @export
#' @examplesIf RPySCF::pyscf_available()
#' mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", verbose = 0)
#' gto_inter_distance(mol)  # bohr
gto_inter_distance <- function(mol, coords = NULL) {
  .pyscf_call("pyscf.gto", "inter_distance", .supplied_args())
}

#' Labels of AO basis functions (\code{pyscf.gto.ao_labels})
#'
#' Labels of AO basis functions R interface to the Python object \code{pyscf.gto.ao_labels}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.ao_labels} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param fmt str or bool. if fmt is boolean, it controls whether to format the labels and the default format is "\%d\%3s \%s\%-4s".  if fmt is string, the string will be used as the print format. PySCF default: \code{TRUE}.
#' @param base Integer added to the 0-based atom index in each label: \code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \code{1L} gives 1-based numbers. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return List of [(atom-id, symbol-str, nl-str, str-of-AO-notation)] or formatted strings based on the argument "fmt"
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.ao_labels} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Labels of AO basis functions
#'
#' Kwargs:
#'     fmt : str or bool
#'         if fmt is boolean, it controls whether to format the labels and the
#'         default format is "\%d\%3s \%s\%-4s".  if fmt is string, the string will
#'         be used as the print format.
#'
#' Returns:
#'     List of [(atom-id, symbol-str, nl-str, str-of-AO-notation)]
#'     or formatted strings based on the argument "fmt"
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$ao_labels} for direct access to the Python object.
#' @noMd
#' @export
gto_ao_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "ao_labels", .supplied_args(),
              int_args = c("base"))
}

#' Offset of every shell in the spinor basis function spectrum (\code{pyscf.gto.ao_loc_2c})
#'
#' Offset of every shell in the spinor basis function spectrum R interface to the Python object \code{pyscf.gto.ao_loc_2c}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.ao_loc_2c} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return list, each entry is the corresponding start id of spinor function
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.ao_loc_2c} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Offset of every shell in the spinor basis function spectrum
#'
#' Returns:
#'     list, each entry is the corresponding start id of spinor function
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; C 0 0 1", basis = "6-31g")
#' > gto_ao_loc_2c(mol)
#' [0, 2, 4, 6, 12, 18, 20, 22, 24, 30, 36]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$ao_loc_2c} for direct access to the Python object.
#' @noMd
#' @export
gto_ao_loc_2c <- function(mol) {
  .pyscf_call("pyscf.gto", "ao_loc_2c", .supplied_args())
}

#' Offset of every shell in the spherical basis function spectrum (\code{pyscf.gto.ao_loc_nr})
#'
#' Offset of every shell in the spherical basis function spectrum R interface to the Python object \code{pyscf.gto.ao_loc_nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.ao_loc_nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param cart Logical. \code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \code{NULL} uses \code{mol$cart}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return list, each entry is the corresponding start basis function id
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.ao_loc_nr} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Offset of every shell in the spherical basis function spectrum
#'
#' Returns:
#'     list, each entry is the corresponding start basis function id
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; C 0 0 1", basis = "6-31g")
#' > gto_ao_loc_nr(mol)
#' [0, 1, 2, 3, 6, 9, 10, 11, 12, 15, 18]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$ao_loc_nr} for direct access to the Python object.
#' @noMd
#' @export
gto_ao_loc_nr <- function(mol, cart = NULL) {
  .pyscf_call("pyscf.gto", "ao_loc_nr", .supplied_args())
}

#' Matrix u to rotate AO basis to a new orientation (\code{pyscf.gto.ao_rotation_matrix})
#'
#' Matrix u to rotate AO basis to a new orientation. R interface to the Python object \code{pyscf.gto.ao_rotation_matrix}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.ao_rotation_matrix} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param orientation Numeric 3 x 3 rotation matrix. For the rotated molecule with atom coordinates \code{mol$atom_coords() \%*\% orientation}, the returned matrix \code{u} transforms AO-basis quantities of \code{mol}: orbital coefficients become \code{u \%*\% C} and the overlap matrix \code{u \%*\% S \%*\% t(u)}. (For coordinates \code{mol$atom_coords() \%*\% t(orientation)} use \code{t(u) \%*\% C}.) [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.ao_rotation_matrix} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Matrix u to rotate AO basis to a new orientation.
#'
#' atom_new_coords = mol$atom_coords().dot(t(orientation))
#' new_AO = u * mol$AO
#' new_orbitals_coef = u \%*\% orbitals_coef
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$ao_rotation_matrix} for direct access to the Python object.
#' @noMd
#' @export
gto_ao_rotation_matrix <- function(mol, orientation) {
  .pyscf_call("pyscf.gto", "ao_rotation_matrix", .supplied_args())
}

#' AO offsets for each atom (\code{pyscf.gto.aoslice_by_atom})
#'
#' AO offsets for each atom.  Return a list, each item of the list gives (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id) R interface to the Python object \code{pyscf.gto.aoslice_by_atom}.
#' The same Python object is also available as \code{offset_nr_by_atom} (R: \code{gto_offset_nr_by_atom}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.aoslice_by_atom} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ao_loc Integer array of AO offsets of the shells (length \code{mol$nbas + 1}), as returned by \code{\link{gto_ao_loc_nr}}; e.g. Cartesian offsets give the AO ranges in the Cartesian basis. A numeric vector (e.g. \code{as.vector(gto_ao_loc_nr(mol))}) is sent to Python as an integer array. \code{NULL} uses the offsets of \code{mol} (spherical or Cartesian as \code{mol$cart}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.aoslice_by_atom} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' AO offsets for each atom.  Return a list, each item of the list gives
#' (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$aoslice_by_atom} for direct access to the Python object.
#' @noMd
#' @export
gto_aoslice_by_atom <- function(mol, ao_loc = NULL) {
  .pyscf_call("pyscf.gto", "aoslice_by_atom", .supplied_args())
}

#' @rdname gto_aoslice_by_atom
#' @export
gto_offset_nr_by_atom <- function(mol, ao_loc = NULL) {
  .pyscf_call("pyscf.gto", "offset_nr_by_atom", .supplied_args())
}

#' A list of mass for all atoms in the molecule (\code{pyscf.gto.atom_mass_list})
#'
#' A list of mass for all atoms in the molecule R interface to the Python object \code{pyscf.gto.atom_mass_list}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.atom_mass_list} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param isotope_avg boolean. Whether to use the isotope average mass as the atomic mass. PySCF default: \code{FALSE}.
#' @param mass_table Numeric vector of atomic masses (amu) indexed by nuclear charge: the value at R position Z + 1 (0-based PySCF index Z) is used for an atom with charge Z. It replaces the table of main-isotope (or, with \code{isotope_avg = TRUE}, isotope-averaged) masses; masses given in \code{mol$nucprop} still take precedence. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.atom_mass_list} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' A list of mass for all atoms in the molecule
#'
#' Kwargs:
#'     isotope_avg : boolean
#'         Whether to use the isotope average mass as the atomic mass
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$atom_mass_list} for direct access to the Python object.
#' @noMd
#' @export
gto_atom_mass_list <- function(mol, isotope_avg = FALSE, mass_table = NULL) {
  .pyscf_call("pyscf.gto", "atom_mass_list", .supplied_args())
}

#' symmetry inequivalent atoms (\code{pyscf.gto.atom_types})
#'
#' symmetry inequivalent atoms R interface to the Python object \code{pyscf.gto.atom_types}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.atom_types} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms List of atoms in PySCF internal format, one \code{list(symbol, c(x, y, z))} per atom, e.g. \code{mol$`_atom`}. The atoms are grouped by their symbol or label; the result is a named list of 0-based atom indices per group (labels such as \code{"H1"} form their own group unless \code{basis} merges them). [Reconstructed based on pyscf source code, tested to work.]
#' @param basis Named list mapping element symbols or atom labels to basis sets (e.g. \code{mol$`_basis`} or \code{list(H = "sto-3g", H1 = "sto-3g")}). If given, a labelled atom such as \code{"H1"} is put in the group of its element when both have the same basis, and stays in its own group when the basis differs; unlabelled atoms are grouped by element symbol. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param magmom Numeric vector with one value per atom, each -1, 0 or 1 (spin direction of the atom). A group whose atoms have different values is split into subgroups named with the suffix \code{"_d"} (-1), \code{"_o"} (0) or \code{"_u"} (1); a group with a single value keeps its name. Other values give an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.atom_types} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' symmetry inequivalent atoms
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$atom_types} for direct access to the Python object.
#' @noMd
#' @export
gto_atom_types <- function(atoms, basis = NULL, magmom = NULL) {
  .pyscf_call("pyscf.gto", "atom_types", .supplied_args())
}

#' Find ECP names for a given list of atoms from BSE database (\code{pyscf.gto.bse_predefined_ecp})
#'
#' Find ECP names for a given list of atoms from BSE database R interface to the Python object \code{pyscf.gto.bse_predefined_ecp}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.bse_predefined_ecp} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param basis_name Character. Name of a basis set from the Basis Set Exchange (BSE) that defines ECPs for some elements, e.g. \code{"def2-svp"}. Anything other than a string gives \code{list(NULL, NULL)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param elements Element symbols or nuclear charges (one value or a vector), e.g. \code{c("I", "H")}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.bse_predefined_ecp} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Find ECP names for a given list of atoms from BSE database
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$bse_predefined_ecp} for direct access to the Python object.
#' @noMd
#' @export
gto_bse_predefined_ecp <- function(basis_name, elements) {
  .pyscf_call("pyscf.gto", "bse_predefined_ecp", .supplied_args())
}

#' Cartesian to real spherical transformation matrix (\code{pyscf.gto.cart2sph})
#'
#' Cartesian to real spherical transformation matrix R interface to the Python object \code{pyscf.gto.cart2sph}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.cart2sph} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param c_tensor Numeric matrix with (l + 1)(l + 2)/2 columns, one per Cartesian component (in PySCF order, e.g. xx, xy, xz, yy, yz, zz for d). The result is \code{c_tensor \%*\% gto_cart2sph(l)}, i.e. the rows are transformed to the real spherical basis. \code{NULL} means the identity matrix (the plain transformation matrix). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param normalized How the Cartesian GTOs are normalized.  'sp' means the s and p functions are normalized (this is the convention used by libcint library). PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.cart2sph} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Cartesian to real spherical transformation matrix
#'
#' Kwargs:
#'     normalized :
#'         How the Cartesian GTOs are normalized.  'sp' means the s and p
#'         functions are normalized (this is the convention used by libcint
#'         library).
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$cart2sph} for direct access to the Python object.
#' @noMd
#' @export
gto_cart2sph <- function(l, c_tensor = NULL, normalized = NULL) {
  .pyscf_call("pyscf.gto", "cart2sph", .supplied_args(),
              int_args = c("l"))
}

#' Cartesian to spinor transformation matrix for kappa (\code{pyscf.gto.cart2spinor_kappa})
#'
#' Cartesian to spinor transformation matrix for kappa R interface to the Python object \code{pyscf.gto.cart2spinor_kappa}.
#' The same Python object is also available as \code{cart2j_kappa} (R: \code{gto_cart2j_kappa}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.cart2spinor_kappa} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{kappa}, \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param kappa Integer. Relativistic quantum number kappa of the spinor shell: 0 for both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2 only, a positive value for j = l - 1/2 only. [Reconstructed based on pyscf source code, tested to work.]
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param normalized How the Cartesian GTOs are normalized.  'sp' means the s and p functions are normalized (this is the convention used by libcint library). PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.cart2spinor_kappa} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Cartesian to spinor transformation matrix for kappa
#'
#' Kwargs:
#'     normalized :
#'         How the Cartesian GTOs are normalized.  'sp' means the s and p
#'         functions are normalized (this is the convention used by libcint
#'         library).
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$cart2spinor_kappa} for direct access to the Python object.
#' @noMd
#' @export
gto_cart2spinor_kappa <- function(kappa, l = NULL, normalized = NULL) {
  .pyscf_call("pyscf.gto", "cart2spinor_kappa", .supplied_args(),
              int_args = c("kappa", "l"))
}

#' @rdname gto_cart2spinor_kappa
#' @export
gto_cart2j_kappa <- function(kappa, l = NULL, normalized = NULL) {
  .pyscf_call("pyscf.gto", "cart2j_kappa", .supplied_args(),
              int_args = c("kappa", "l"))
}

#' Cartesian to spinor transformation matrix for angular moment l (\code{pyscf.gto.cart2spinor_l})
#'
#' Cartesian to spinor transformation matrix for angular moment l R interface to the Python object \code{pyscf.gto.cart2spinor_l}.
#' The same Python object is also available as \code{cart2j_l} (R: \code{gto_cart2j_l}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.cart2spinor_l} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param normalized How the Cartesian GTOs are normalized.  'sp' means the s and p functions are normalized (this is the convention used by libcint library). PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.cart2spinor_l} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Cartesian to spinor transformation matrix for angular moment l
#'
#' Kwargs:
#'     normalized :
#'         How the Cartesian GTOs are normalized.  'sp' means the s and p
#'         functions are normalized (this is the convention used by libcint
#'         library).
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$cart2spinor_l} for direct access to the Python object.
#' @noMd
#' @export
gto_cart2spinor_l <- function(l, normalized = NULL) {
  .pyscf_call("pyscf.gto", "cart2spinor_l", .supplied_args(),
              int_args = c("l"))
}

#' @rdname gto_cart2spinor_l
#' @export
gto_cart2j_l <- function(l, normalized = NULL) {
  .pyscf_call("pyscf.gto", "cart2j_l", .supplied_args(),
              int_args = c("l"))
}

#' Convert Cartesian coordinates to a Z-matrix (\code{pyscf.gto.cart2zmat})
#'
#' Converts Cartesian coordinates to a Z-matrix: \code{coord} is a matrix with one row (x, y, z) per atom, and the result is a single string with one line per atom and no atom symbols. The first line is \code{1}; the next lines give, with 1-based atom numbers, the reference atom and distance, then the reference atom and angle (degrees), then the reference atom and dihedral angle (degrees). Distances are in the units of \code{coord}. Prefix each line with an atom symbol to get a Z-matrix that \code{\link{gto_from_zmatrix}} or the \code{atom} argument of \code{\link{gto_M}} accepts. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.cart2zmat}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.cart2zmat} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coord Numeric matrix of Cartesian coordinates, one row (x, y, z) per atom. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.cart2zmat} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' > c <- rbind(c(0.0, 1.889726124565, 0.0), c(0.0, 0.0, -1.889726124565),
#' +     c(1.889726124565, -1.889726124565, 0.0), c(1.889726124565, 0.0, 1.133835674739))
#' > print(gto_cart2zmat(c))
#' 1
#' 1 2.67247631453057
#' 1 4.22555607338457 2 50.7684795164077
#' 1 2.90305235726773 2 79.3904651036893 3 6.20854462618583
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$cart2zmat} for direct access to the Python object.
#' @noMd
#' @export
gto_cart2zmat <- function(coord) {
  .pyscf_call("pyscf.gto", "cart2zmat", .supplied_args())
}

#' Labels of Cartesian GTO functions (\code{pyscf.gto.cart_labels})
#'
#' Labels of Cartesian GTO functions R interface to the Python object \code{pyscf.gto.cart_labels}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.cart_labels} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param fmt str or bool. PySCF default: \code{TRUE}.
#' @param base Integer added to the 0-based atom index in each label: \code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \code{1L} gives 1-based numbers. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return List of [(atom-id, symbol-str, nl-str, str-of-xyz-notation)] or formatted strings based on the argument "fmt"
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.cart_labels} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Labels of Cartesian GTO functions
#'
#' Kwargs:
#'     fmt : str or bool
#'     if fmt is boolean, it controls whether to format the labels and the
#'     default format is "\%d\%3s \%s\%-4s".  if fmt is string, the string will
#'     be used as the print format.
#'
#' Returns:
#'     List of [(atom-id, symbol-str, nl-str, str-of-xyz-notation)]
#'     or formatted strings based on the argument "fmt"
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$cart_labels} for direct access to the Python object.
#' @noMd
#' @export
gto_cart_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "cart_labels", .supplied_args(),
              int_args = c("base"))
}

#' Nuclear charge of an element (\code{pyscf.gto.charge})
#'
#' Returns the nuclear charge (atomic number) of an element given by its symbol, e.g. \code{"O"} gives 8; ghost atoms (symbols starting with \code{"GHOST"} or \code{"X"}, except \code{"Xe"}) give 0. A number given as input is returned unchanged. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.charge}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gto.charge}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param symb_or_chg An element symbol (character, e.g. \code{"O"}, \code{"Ghost-O"} or \code{"X"}) or a nuclear charge (number). A number is returned unchanged. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$charge} for direct access to the Python object.
#' @noMd
#' @export
gto_charge <- function(symb_or_chg) {
  .pyscf_call("pyscf.gto", "charge", .supplied_args())
}

#' Detect whether the given molecule is chiral molecule or two molecules are chiral isomers (\code{pyscf.gto.chiral_mol})
#'
#' Detect whether the given molecule is chiral molecule or two molecules are chiral isomers. R interface to the Python object \code{pyscf.gto.chiral_mol}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.chiral_mol} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 The first molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 The second molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.chiral_mol} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Detect whether the given molecule is chiral molecule or two molecules
#' are chiral isomers.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$chiral_mol} for direct access to the Python object.
#' @noMd
#' @export
gto_chiral_mol <- function(mol1, mol2 = NULL) {
  .pyscf_call("pyscf.gto", "chiral_mol", .supplied_args())
}

#' Compute nuclear repulsion energy (AU) or static Coulomb energy (\code{pyscf.gto.classical_coulomb_energy})
#'
#' Compute nuclear repulsion energy (AU) or static Coulomb energy R interface to the Python object \code{pyscf.gto.classical_coulomb_energy}.
#' The same Python object is also available as \code{energy_nuc} (R: \code{gto_energy_nuc}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.classical_coulomb_energy} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param charges Numeric vector of point charges, one per atom (or per row of \code{coords}). \code{NULL} uses \code{mol$atom_charges()} (nuclear charges, reduced by ECP core electrons). The result is the sum over pairs of q_i q_j / r_ij in Hartree (0 for a molecule with a single atom). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param coords Numeric matrix of positions in Bohr, one row (x, y, z) per charge. \code{NULL} uses the atom coordinates \code{mol$atom_coords()}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return float
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.classical_coulomb_energy} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Compute nuclear repulsion energy (AU) or static Coulomb energy
#'
#' Returns
#'     float
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$classical_coulomb_energy} for direct access to the Python object.
#' @noMd
#' @export
gto_classical_coulomb_energy <- function(mol, charges = NULL, coords = NULL) {
  .pyscf_call("pyscf.gto", "classical_coulomb_energy", .supplied_args())
}

#' @rdname gto_classical_coulomb_energy
#' @export
gto_energy_nuc <- function(mol, charges = NULL, coords = NULL) {
  .pyscf_call("pyscf.gto", "energy_nuc", .supplied_args())
}

#' Check whether ecp keywords are presented in pp and whether pp keywords are presented... (\code{pyscf.gto.classify_ecp_pseudo})
#'
#' Check whether ecp keywords are presented in pp and whether pp keywords are presented in ecp.  The return (ecp, pp) should have only the ecp keywords and pp keywords in each dict. The "misplaced" ecp/pp keywords have the lowest priority. E.g., if an atom is defined in ecp, the same ecp atom found in pp does NOT replace the definition in ecp, and vise versa. R interface to the Python object \code{pyscf.gto.classify_ecp_pseudo}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.classify_ecp_pseudo} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ecp ECP input as for \code{mol$ecp}: one name (character) or a named list mapping element symbols to ECP names or data. Entries that are GTH pseudopotential names (e.g. \code{"gth-pade"}) are moved to the returned pseudopotential part (a single name becomes \code{list(default = name)}). A moved entry does not replace an element that \code{pp} already defines. [Taken from pyscf help prose]
#' @param pp Pseudopotential input as for \code{mol$pseudo}: one name (character) or a named list mapping element symbols to names or data. Entries that are ECP names (e.g. \code{"lanl2dz"}) are moved to the returned ECP part; a moved entry does not replace an element that \code{ecp} already defines. The result is \code{list(ecp, pp)}. [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.classify_ecp_pseudo} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Check whether ecp keywords are presented in pp and whether pp keywords are
#' presented in ecp.  The return (ecp, pp) should have only the ecp keywords and
#' pp keywords in each dict.
#' The "misplaced" ecp/pp keywords have the lowest priority. E.g., if an atom
#' is defined in ecp, the same ecp atom found in pp does NOT replace the
#' definition in ecp, and vise versa.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$classify_ecp_pseudo} for direct access to the Python object.
#' @noMd
#' @export
gto_classify_ecp_pseudo <- function(mol, ecp, pp) {
  .pyscf_call("pyscf.gto", "classify_ecp_pseudo", .supplied_args())
}

#' Concatenate two Mole's integral parameters (\code{pyscf.gto.conc_env})
#'
#' Concatenate two Mole's integral parameters.  This function can be used to construct the environment for cross integrals like R interface to the Python object \code{pyscf.gto.conc_env}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.conc_env} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atm1 Integer matrix \code{_atm} (atom data for libcint) of the first molecule, \code{mol1$`_atm`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param bas1 Integer matrix \code{_bas} (shell data) of the first molecule, \code{mol1$`_bas`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param env1 Numeric vector \code{_env} (coordinates, exponents, coefficients) of the first molecule, \code{mol1$`_env`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param atm2 Integer matrix \code{_atm} of the second molecule, \code{mol2$`_atm`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param bas2 Integer matrix \code{_bas} of the second molecule, \code{mol2$`_bas`}. [Reconstructed based on pyscf source code, tested to work.]
#' @param env2 Numeric vector \code{_env} of the second molecule, \code{mol2$`_env`}. [Reconstructed based on pyscf source code, tested to work.]
#' @return Concatenated atm, bas, env
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.conc_env} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Concatenate two Mole's integral parameters.  This function can be used
#' to construct the environment for cross integrals like
#'
#' .. math::
#'
#'     \\langle \\mu | \\nu \\rangle, \\mu \\in mol1, \\nu \\in mol2
#'
#' Returns:
#'     Concatenated atm, bas, env
#'
#' Examples:
#'     Compute the overlap between H2 molecule and O atom
#'
#' > mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto3g")
#' > mol2 <- gto_M(atom = "O 0 0 0", basis = "sto3g")
#' > res <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`,
#' +     mol2$`_bas`, mol2$`_env`)
#' > atm3 <- res[[1]]
#' > bas3 <- res[[2]]
#' > env3 <- res[[3]]
#' > gto_getints("int1e_ovlp_sph", atm3, bas3, env3, 0:1, 2:4)
#' [[ 0.04875181  0.44714688  0.          0.37820346  0.        ]
#'  [ 0.04875181  0.44714688  0.          0.          0.37820346]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$conc_env} for direct access to the Python object.
#' @noMd
#' @export
gto_conc_env <- function(atm1, bas1, env1, atm2, bas2, env2) {
  .pyscf_call("pyscf.gto", "conc_env", .supplied_args())
}

#' The given matrix is first partitioned to blocks, based on AO shell as delimiter (\code{pyscf.gto.condense_to_shell})
#'
#' The given matrix is first partitioned to blocks, based on AO shell as delimiter. Then call compressor function to abstract each block. R interface to the Python object \code{pyscf.gto.condense_to_shell}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.condense_to_shell} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mat Numeric square matrix in the AO basis of \code{mol} (\code{mol$nao_nr()} rows and columns). It is split into blocks of shell pairs (AO ranges from \code{\link{gto_ao_loc_nr}}) and each block is reduced to one number by \code{compressor}, giving a \code{mol$nbas} x \code{mol$nbas} matrix. [Reconstructed based on pyscf source code, tested to work.]
#' @param compressor string or function. if compressor is a string, its value can be  sum, max, min, abssum, absmax, absmin, norm. PySCF default: \code{"max"}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.condense_to_shell} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The given matrix is first partitioned to blocks, based on AO shell as
#' delimiter. Then call compressor function to abstract each block.
#'
#' Args:
#'     compressor: string or function
#'         if compressor is a string, its value can be  sum, max, min, abssum,
#'         absmax, absmin, norm
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$condense_to_shell} for direct access to the Python object.
#' @noMd
#' @export
gto_condense_to_shell <- function(mol, mat, compressor = "max") {
  .pyscf_call("pyscf.gto", "condense_to_shell", .supplied_args())
}

#' Segmented contracted basis -> general contracted basis (\code{pyscf.gto.contract})
#'
#' Segmented contracted basis -> general contracted basis. R interface to the Python object \code{pyscf.gto.contract}.
#' The same Python object is also available as \code{contracted_basis} (R: \code{gto_contracted_basis}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.contract} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param basis A basis set in PySCF's internal format (a list of shells, each \code{list(l, c(exponent, coefficients...), ...)} with integer \code{l}, e.g. \code{0L}), e.g. from \code{\link{gto_load}} or \code{\link{gto_uncontract}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.contract} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Segmented contracted basis -> general contracted basis.
#'
#' Combine multiple basis segments to one segment for each angular moment
#' section.
#'
#' Examples:
#'
#' > gto_contract(gto_uncontract(gto_load("sto3g", "He")))
#' [[0, [6.36242139, 1.0, 0.0, 0.0], [1.158923, 0.0, 1.0, 0.0], [0.31364979, 0.0, 0.0, 1.0]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$contract} for direct access to the Python object.
#' @noMd
#' @export
gto_contract <- function(basis) {
  .pyscf_call("pyscf.gto", "contract", .supplied_args())
}

#' @rdname gto_contract
#' @export
gto_contracted_basis <- function(basis) {
  .pyscf_call("pyscf.gto", "contracted_basis", .supplied_args())
}

#' Deepcopy of the given Mole object (\code{pyscf.gto.copy})
#'
#' Deepcopy of the given \code{Mole} object R interface to the Python object \code{pyscf.gto.copy}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.copy} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param deep Logical. \code{TRUE} copies the integral arrays (\code{_atm}, \code{_bas}, \code{_env}, \code{_ecpbas}) and the atom, basis, ECP and pseudopotential data, so the copy is independent of \code{mol}. \code{FALSE} returns a new Mole object that shares these data with \code{mol}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.copy} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Deepcopy of the given Mole object
#'
#' Some attributes are shared between the original and copied objects.
#' Deepcopy is utilized here to ensure that operations on the copied object do
#' not affect the original object.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$copy} for direct access to the Python object.
#' @noMd
#' @export
gto_copy <- function(mol, deep = TRUE) {
  .pyscf_call("pyscf.gto", "copy", .supplied_args())
}

#' Core shells per angular momentum for a given number of core electrons (\code{pyscf.gto.core_configuration})
#'
#' Returns the number of core shells of s, p, d and f type (an integer vector of length 4) that correspond to a given number of core electrons replaced by an ECP. An error is raised if no core configuration is tabulated for that number of electrons. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.core_configuration}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gto.core_configuration}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{nelec_core} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nelec_core Integer. Number of core electrons replaced by the ECP (e.g. 2, 10, 18, 28, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param atom_symbol Character. Element symbol of the atom, e.g. \code{"Ce"}. For the lanthanides La to Yb and the actinides Ac to No (Lu and Lr are not included) it enables the f-in-core ECP core configurations (47-58 and 79-90 core electrons, respectively). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$core_configuration} for direct access to the Python object.
#' @noMd
#' @export
gto_core_configuration <- function(nelec_core, atom_symbol = NULL) {
  .pyscf_call("pyscf.gto", "core_configuration", .supplied_args(),
              int_args = c("nelec_core"))
}

#' Decontract the basis of a Mole or a Cell (\code{pyscf.gto.decontract_basis})
#'
#' Decontract the basis of a Mole or a Cell.  Returns a Mole (Cell) object with the uncontracted basis environment and a list of coefficients that transform the uncontracted basis to the original basis. Each element in the coefficients list corresponds to one shell of the original Mole (Cell). R interface to the Python object \code{pyscf.gto.decontract_basis}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.decontract_basis} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atoms list or str. Atoms on which the basis to be decontracted. By default, all basis are decontracted. PySCF default: \code{NULL}.
#' @param to_cart bool. Decontract basis and transfer to Cartesian basis. PySCF default: \code{FALSE}.
#' @param aggregate bool. Whether to aggregate the transformation coefficients into a giant transformation matrix. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.decontract_basis} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Decontract the basis of a Mole or a Cell.  Returns a Mole (Cell) object
#' with the uncontracted basis environment and a list of coefficients that
#' transform the uncontracted basis to the original basis. Each element in
#' the coefficients list corresponds to one shell of the original Mole (Cell).
#'
#' Kwargs:
#'     atoms: list or str
#'         Atoms on which the basis to be decontracted. By default, all basis
#'         are decontracted
#'     to_cart: bool
#'         Decontract basis and transfer to Cartesian basis
#'     aggregate: bool
#'         Whether to aggregate the transformation coefficients into a giant
#'         transformation matrix
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "Ne", basis = "ccpvdz")
#' > res <- mol$decontract_basis()
#' > pmol <- res[[1]]
#' > ctr_coeff <- res[[2]]
#' > c <- as.matrix(Matrix::bdiag(ctr_coeff))
#' > s <- t(c) \%*\% pmol$intor("int1e_ovlp") \%*\% c
#' > max(abs(s - mol$intor("int1e_ovlp")))
#' 0.0
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$decontract_basis} for direct access to the Python object.
#' @noMd
#' @export
gto_decontract_basis <- function(mol, atoms = NULL, to_cart = FALSE,
                                 aggregate = FALSE) {
  .pyscf_call("pyscf.gto", "decontract_basis", .supplied_args())
}

#' Serialize Mole object to a JSON formatted str (\code{pyscf.gto.dumps})
#'
#' Serialize Mole object to a JSON formatted str. R interface to the Python object \code{pyscf.gto.dumps}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.dumps} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.dumps} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Serialize Mole object to a JSON formatted str.
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$dumps} for direct access to the Python object.
#' @noMd
#' @export
gto_dumps <- function(mol) {
  .pyscf_call("pyscf.gto", "dumps", .supplied_args())
}

#' Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm *... (\code{pyscf.gto.dyall_nuc_mod})
#'
#' Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm * exp(-zeta * r^2) R interface to the Python object \code{pyscf.gto.dyall_nuc_mod}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.dyall_nuc_mod} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nuc_charge Integer nuclear charge Z (e.g. \code{8L}; a non-integer value gives an error) of the nucleus with charge distribution rho(r) = Z N exp(-zeta r^2). It selects the mass of the most abundant isotope, from which the nuclear radius and zeta (in Bohr^-2) are computed, unless \code{nucprop} gives a mass. [Reconstructed based on pyscf source code, tested to work.]
#' @param nucprop Named list of nuclear properties; only the element \code{mass} (in amu) is used, replacing the main-isotope mass in the nuclear radius, e.g. \code{list(mass = 2.014)} for deuterium. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.dyall_nuc_mod} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate the nuclear charge distribution parameter zeta
#' rho(r) = nuc_charge * Norm * exp(-zeta * r^2)
#'
#' Ref. L. Visscher and K. Dyall, At. Data Nucl. Data Tables, 67, 207 (1997)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$dyall_nuc_mod} for direct access to the Python object.
#' @noMd
#' @export
gto_dyall_nuc_mod <- function(nuc_charge, nucprop = NULL) {
  .pyscf_call("pyscf.gto", "dyall_nuc_mod", .supplied_args())
}

#' Evaluate atomic orbitals on grid points (\code{pyscf.gto.eval_gto})
#'
#' Evaluate AO function value on the given grids, R interface to the Python object \code{pyscf.gto.eval_gto}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.eval_gto} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{comp} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param eval_name str. The possible values are listed in a table in section 'PySCF documentation'.
#' @param coords 2D array, shape (N,3). The coordinates of the grids.
#' @param comp int. Number of the components of the operator. PySCF default: \code{NULL}.
#' @param shls_slice 2-element list. (shl_start, shl_end). If given, only part of AOs (shl_start <= shell_id < shl_end) are evaluated.  By default, all shells defined in mol will be evaluated. PySCF default: \code{NULL}.
#' @param non0tab 2D bool array. mask array to indicate whether the AO values are zero.  The mask array can be obtained by calling \code{dft$gen_grid$make_mask}. PySCF default: \code{NULL}.
#' @param ao_loc Integer vector of AO offsets of the shells, as from \code{mol$ao_loc_nr()} (or \code{mol$ao_loc_2c()} for spinors). \code{NULL}: computed from \code{mol} and \code{eval_name}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param cutoff float. AO values smaller than cutoff will be set to zero. The default cutoff threshold is ~1e-22 (defined in gto/grid_ao_drv.h). PySCF default: \code{NULL}.
#' @param out ndarray. If provided, results are written into this array. PySCF default: \code{NULL}.
#' @return An 2D to 4D array for AO values on grids. If eval_name is scalar functions, such as GTOval and GTOval_ip_cart, the shape of the return is (N,nao) for GTOval, and (*,N,nao) for other functions. If eval_name is spinor functions, such as GTOval_spinor and GTOval_sp_spinor, the shape of the return is (2,N,nao) for GTOval_spinor, and (2,*,N,nao) for other functions. The leading dimension 2 represents the spin-up and spin-down components of the spinor basis.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.eval_gto} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Evaluate AO function value on the given grids,
#'
#' Args:
#'     eval_name : str
#'
#'         ========================  ======  =======================
#'         Function                  comp    Expression
#'         ========================  ======  =======================
#'         "GTOval_sph"              1       |AO>
#'         "GTOval_ip_sph"           3       nabla |AO>
#'         "GTOval_ig_sph"           3       (#C(0 1) g) |AO>
#'         "GTOval_ipig_sph"         9       (#C(0 1) nabla g) |AO>
#'         "GTOval_cart"             1       |AO>
#'         "GTOval_ip_cart"          3       nabla |AO>
#'         "GTOval_ig_cart"          3       (#C(0 1) g)|AO>
#'         "GTOval_sph_deriv1"       4       GTO value and 1st order GTO values
#'         "GTOval_sph_deriv2"       10      All derivatives up to 2nd order
#'         "GTOval_sph_deriv3"       20      All derivatives up to 3rd order
#'         "GTOval_sph_deriv4"       35      All derivatives up to 4th order
#'         "GTOval_sp_spinor"        1       sigma dot p |AO> (spinor basis)
#'         "GTOval_ipsp_spinor"      3       nabla sigma dot p |AO> (spinor basis)
#'         "GTOval_ipipsp_spinor"    9       nabla nabla sigma dot p |AO> (spinor basis)
#'         ========================  ======  =======================
#'
#'     atm : int32 ndarray
#'         libcint integral function argument
#'     bas : int32 ndarray
#'         libcint integral function argument
#'     env : float64 ndarray
#'         libcint integral function argument
#'
#'     coords : 2D array, shape (N,3)
#'         The coordinates of the grids.
#'
#' Kwargs:
#'     comp : int
#'         Number of the components of the operator
#'     shls_slice : 2-element list
#'         (shl_start, shl_end).
#'         If given, only part of AOs (shl_start <= shell_id < shl_end) are
#'         evaluated.  By default, all shells defined in mol will be evaluated.
#'     non0tab : 2D bool array
#'         mask array to indicate whether the AO values are zero.  The mask
#'         array can be obtained by calling dft$gen_grid$make_mask
#'     cutoff : float
#'         AO values smaller than cutoff will be set to zero. The default
#'         cutoff threshold is ~1e-22 (defined in gto/grid_ao_drv.h)
#'     out : ndarray
#'         If provided, results are written into this array.
#'
#' Returns:
#'     An 2D to 4D array for AO values on grids.
#'     If eval_name is scalar functions, such as GTOval and GTOval_ip_cart,
#'     the shape of the return is (N,nao) for GTOval, and (*,N,nao) for other
#'     functions.
#'     If eval_name is spinor functions, such as GTOval_spinor and GTOval_sp_spinor,
#'     the shape of the return is (2,N,nao) for GTOval_spinor, and (2,*,N,nao)
#'     for other functions. The leading dimension 2 represents the spin-up and
#'     spin-down components of the spinor basis.
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz")
#' > coords <- matrix(runif(100 * 3), 100, 3)  # 100 random points
#' > ao_value <- mol$eval_gto("GTOval_sph", coords)
#' > print(dim(ao_value))
#' (100, 24)
#' > ao_value <- mol$eval_gto("GTOval_ig_sph", coords)
#' > print(dim(ao_value))
#' (3, 100, 24)
#' > res <- mol$eval_gto("GTOval_spinor", coords)
#' > ao_a <- res[[1]]
#' > ao_b <- res[[2]]
#' > print(dim(ao_a))
#' (100, 24)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$eval_gto} for direct access to the Python object.
#' @noMd
#' @export
gto_eval_gto <- function(mol, eval_name, coords, comp = NULL, shls_slice = NULL,
                         non0tab = NULL, ao_loc = NULL, cutoff = NULL,
                         out = NULL) {
  .pyscf_call("pyscf.gto", "eval_gto", .supplied_args(),
              int_args = c("comp"))
}

#' Generate the exponents of even tempered basis for Mole$basis (\code{pyscf.gto.expand_etb})
#'
#' Generate the exponents of even tempered basis for \code{Mole$basis}. .. math:: R interface to the Python object \code{pyscf.gto.expand_etb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.expand_etb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l}, \code{n} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l int. Angular momentum
#' @param n int. Number of GTOs
#' @param alpha Numeric. Smallest exponent (Bohr^-2) of the even-tempered series: the exponents are alpha * beta^(i - 1) for i = 1, ..., n, returned from the largest to the smallest, each as an uncontracted shell. [Reconstructed based on pyscf source code, tested to work.]
#' @param beta Numeric. Ratio between successive exponents of the even-tempered series (exponents alpha * beta^(i - 1), i = 1, ..., n); values greater than 1 give distinct, increasing exponents. [Reconstructed based on pyscf source code, tested to work.]
#' @return Formatted \code{Mole$basis}
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.expand_etb} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Generate the exponents of even tempered basis for Mole$basis.
#' .. math::
#'
#'     e = e^\{-\\alpha * \\beta^\{i-1\}\} for i = 1 .. n
#'
#' Args:
#'     l : int
#'         Angular momentum
#'     n : int
#'         Number of GTOs
#'
#' Returns:
#'     Formatted Mole$basis
#'
#' Examples:
#'
#' > gto_expand_etb(1L, 3L, 1.5, 2L)
#' [[1, [6.0, 1]], [1, [3.0, 1]], [1, [1.5, 1]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$expand_etb} for direct access to the Python object.
#' @noMd
#' @export
gto_expand_etb <- function(l, n, alpha, beta) {
  .pyscf_call("pyscf.gto", "expand_etb", .supplied_args(),
              int_args = c("l", "n"))
}

#' Generate even tempered basis (\code{pyscf.gto.expand_etbs})
#'
#' Generate even tempered basis.  See also \code{expand_etb} R interface to the Python object \code{pyscf.gto.expand_etbs}.
#' The same Python object is also available as \code{etbs} (R: \code{gto_etbs}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.expand_etbs} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param etbs A list of even-tempered basis specifications, each \code{list(l, n, alpha, beta)}: angular momentum, number of functions (both integers, e.g. \code{list(0L, 2L, 1.5, 2)}), smallest exponent and ratio (exponents alpha * beta^i, i = 0, ..., n - 1); see \code{\link{gto_expand_etb}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return Formatted \code{Mole$basis}
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.expand_etbs} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Generate even tempered basis.  See also expand_etb
#'
#' Args:
#'     etbs = [(l, n, alpha, beta), (l, n, alpha, beta),...]
#'
#' Returns:
#'     Formatted Mole$basis
#'
#' Examples:
#'
#' > gto_expand_etbs(list(list(0L, 2L, 1.5, 2.0), list(1L, 2L, 1L, 2.0)))
#' [[0, [6.0, 1]], [0, [3.0, 1]], [1, [1., 1]], [1, [2., 1]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$expand_etbs} for direct access to the Python object.
#' @noMd
#' @export
gto_expand_etbs <- function(etbs) {
  .pyscf_call("pyscf.gto", "expand_etbs", .supplied_args())
}

#' @rdname gto_expand_etbs
#' @export
gto_etbs <- function(etbs) {
  .pyscf_call("pyscf.gto", "etbs", .supplied_args())
}

#' A helper function to extract exponents and contraction coefficients of the most... (\code{pyscf.gto.extract_pgto_params})
#'
#' A helper function to extract exponents and contraction coefficients of the most diffuse or compact primitive GTOs for each shell. These exponents and coefficients are typically used in estimating rcut and Ecut for PBC methods. R interface to the Python object \code{pyscf.gto.extract_pgto_params}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.extract_pgto_params} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param op Character, \code{"diffuse"} or \code{"compact"}. For each shell, the exponent and coefficient of the primitive GTO that extends furthest in space (\code{"diffuse"}, used to estimate real-space cutoffs) or that needs the highest plane-wave energy cutoff (\code{"compact"}) is returned. Only the first 7 characters are compared (so \code{"diffused"} is accepted); other values give an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{"diffuse"}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.extract_pgto_params} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' A helper function to extract exponents and contraction coefficients of
#' the most diffuse or compact primitive GTOs for each shell. These exponents
#' and coefficients are typically used in estimating rcut and Ecut for PBC
#' methods.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$extract_pgto_params} for direct access to the Python object.
#' @noMd
#' @export
gto_extract_pgto_params <- function(mol, op = "diffuse") {
  .pyscf_call("pyscf.gto", "extract_pgto_params", .supplied_args())
}

#' Constructs a "fake" Mole object that has **a Gaussian charge distribution** at the... (\code{pyscf.gto.fakemol_for_cgtf_charge})
#'
#' Constructs a "fake" Mole object that has **a Gaussian charge distribution** at the specified coordinate (coord). The charge can be given as a linear combination of Gaussians with exponents (expnt) and contraction coefficients (contr_coeff). Note, every Gaussian within the cgtf is normalized to 1: \\int N \\exp(-\\mathrm\{expnt\}\\, r^2)\\, d^3r = 1 R interface to the Python object \code{pyscf.gto.fakemol_for_cgtf_charge}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.fakemol_for_cgtf_charge} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{contr_coeff} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coord Numeric matrix with exactly one row (x, y, z): position of the Gaussian charge distribution, in Bohr. A plain vector is not accepted. [Taken from pyscf help prose]
#' @param expnt float or ndarray. If an array is provided, it specifies exponents for multiple Gaussians. PySCF default: \code{1e+16}.
#' @param contr_coeff float or ndarray. The contraction coefficients. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.fakemol_for_cgtf_charge} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Constructs a "fake" Mole object that has **a Gaussian charge distribution**
#' at the specified coordinate (coord). The charge can be given as a linear
#' combination of Gaussians with exponents (expnt) and contraction coefficients
#' (contr_coeff). Note, every Gaussian within the cgtf is normalized to 1:
#'     \\int N \\exp(-\\mathrm\{expnt\}\\, r^2)\\, d^3r = 1
#'
#' Args:
#'     coords : ndarray (3,)
#'         Cartesian coordinates of the charges.
#'     expnt : float or ndarray
#'         If an array is provided, it specifies exponents for multiple
#'         Gaussians
#'     contr_coeff : float or ndarray
#'         The contraction coefficients
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$fakemol_for_cgtf_charge} for direct access to the Python object.
#' @noMd
#' @export
gto_fakemol_for_cgtf_charge <- function(coord, expnt = 1e+16,
                                        contr_coeff = 1L) {
  .pyscf_call("pyscf.gto", "fakemol_for_cgtf_charge", .supplied_args(),
              int_args = c("contr_coeff"))
}

#' Construct a fake Mole object representing charges located at the given coordinates (\code{pyscf.gto.fakemol_for_charges})
#'
#' Construct a fake Mole object representing charges located at the given coordinates. R interface to the Python object \code{pyscf.gto.fakemol_for_charges}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.fakemol_for_charges} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param coords ndarray (N, 3). Cartesian coordinates of the charges.
#' @param expnt float or ndarray. If a scalar is given, the same exponent is used for all charges. If an array is provided, it specifies exponents for each charge. PySCF default: \code{1e+16}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.fakemol_for_charges} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Construct a fake Mole object representing charges located at the given
#' coordinates.
#'
#' Each charge is modeled as an s-type Gaussian with exponent (expnt) centered
#' at the corresponding coordinate. The s-type Gaussian functions in the Mole
#' object are normalized to 1:
#'     \\int N \\exp(-\\mathrm\{expnt\}\\, r^2)\\, d^3r = 1
#'
#' Args:
#'     coords : ndarray (N, 3)
#'         Cartesian coordinates of the charges.
#'     expnt : float or ndarray
#'         If a scalar is given, the same exponent is used for all charges.
#'         If an array is provided, it specifies exponents for each charge.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$fakemol_for_charges} for direct access to the Python object.
#' @noMd
#' @export
gto_fakemol_for_charges <- function(coords, expnt = 1e+16) {
  .pyscf_call("pyscf.gto", "fakemol_for_charges", .supplied_args())
}

#' Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm *... (\code{pyscf.gto.filatov_nuc_mod})
#'
#' Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge * Norm * exp(-zeta * r^2) R interface to the Python object \code{pyscf.gto.filatov_nuc_mod}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.filatov_nuc_mod} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param nuc_charge Nuclear charge Z (a number) or element symbol (character, e.g. \code{"O"}) of the nucleus with charge distribution rho(r) = Z N exp(-zeta r^2); zeta (in Bohr^-2) is computed from Z only. [Reconstructed based on pyscf source code, tested to work.]
#' @param nucprop Named list of nuclear properties. It is not used by this model (accepted for a common interface with \code{\link{gto_dyall_nuc_mod}}); the result depends on \code{nuc_charge} only. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.filatov_nuc_mod} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate the nuclear charge distribution parameter zeta
#' rho(r) = nuc_charge * Norm * exp(-zeta * r^2)
#'
#' Ref. M. Filatov and D. Cremer, Theor. Chem. Acc. 108, 168 (2002)
#'      M. Filatov and D. Cremer, Chem. Phys. Lett. 351, 259 (2002)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$filatov_nuc_mod} for direct access to the Python object.
#' @noMd
#' @export
gto_filatov_nuc_mod <- function(nuc_charge, nucprop = NULL) {
  .pyscf_call("pyscf.gto", "filatov_nuc_mod", .supplied_args())
}

#' Convert the input ecp (dict) to the internal data format:: (\code{pyscf.gto.format_ecp})
#'
#' Convert the input \code{ecp} (dict) to the internal data format:: R interface to the Python object \code{pyscf.gto.format_ecp}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.format_ecp} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param ecp_tab A named list with one entry per element (or atom label): either the name of an ECP (e.g. \code{"lanl2dz"}) or the ECP in internal format, as given to \code{mol$ecp}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.format_ecp} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the input ecp (dict) to the internal data format::
#'
#'   \{ atom: (nelec,  # core electrons
#'            ((l,  # l=-1 for UL, l>=0 for Ul to indicate |l><l|
#'              (((exp_1, c_1),  # for r^0
#'                (exp_2, c_2),
#'                ...),
#'               ((exp_1, c_1),  # for r^1
#'                (exp_2, c_2),
#'                ...),
#'               ((exp_1, c_1),  # for r^2
#'                ...))))),
#'    ...\}
#'
#' For the scalar ECP, l=-1 denotes the local (UL) potential; l>=0 denotes a
#' semilocal channel with angular projector \\sum_m |lm><lm|.
#'
#' Relativistic ECPs may also include the spin-orbit operator
#'
#' H^\{\\mathrm\{SO\}\} = \\hat\{\\mathbf\{s\}\} \\cdot \\sum_l
#'     2/(2l+1) U_SO(r) \\sum_\{mm'\} |lm><lm|\\hat\{\\mathbf\{l\}\} |lm'><lm'|
#'
#' See more details in NWChem ECP overview (https://nwchemgit.github.io/ECP.html#overview).
#' The radial SOC potential, 2/(2l+1) U_SO(r), is fit into Gaussians.
#' These fitting coefficients are stored in the third column of each Gaussian
#' term, alongside the scalar coefficient::
#'
#'     \{atom: (nelec,
#'             ((l, (((exp_1, c_1, c_soc_1), ...),  # r^0
#'                   ((exp_1, c_1, c_soc_1), ...),  # r^1
#'                   ((exp_1, c_1, c_soc_1), ...),  # r^2
#'                   ...)),
#'
#' The scalar and SOC coefficients share the exponent and radial order.
#' c_soc already includes the factor 2/(2*l+1).
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$format_ecp} for direct access to the Python object.
#' @noMd
#' @export
gto_format_ecp <- function(ecp_tab) {
  .pyscf_call("pyscf.gto", "format_ecp", .supplied_args())
}

#' Convert the input pseudo (dict) to the internal data format (\code{pyscf.gto.format_pseudo})
#'
#' Convert the input \code{pseudo} (dict) to the internal data format. The scalar potential is structured as:: R interface to the Python object \code{pyscf.gto.format_pseudo}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.format_pseudo} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param pseudo_tab dict. Similar to \code{pseudo} (a dict), it **cannot** be a str
#' @return Formatted \code{pseudo}
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.format_pseudo} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the input pseudo (dict) to the internal data format. The
#' scalar potential is structured as::
#'
#'    \{ atom: ( (nelec_s, nele_p, nelec_d, ...),
#'             rloc, nexp, (cexp_1, cexp_2, ..., cexp_nexp),
#'             nproj_types,
#'             (r1, nproj1, ( (hproj1[1,1], hproj1[1,2], ..., hproj1[1,nproj1]),
#'                            (hproj1[2,1], hproj1[2,2], ..., hproj1[2,nproj1]),
#'                            ...
#'                            (hproj1[nproj1,1], hproj1[nproj1,2], ...        ) )),
#'             (r2, nproj2, ( (hproj2[1,1], hproj2[1,2], ..., hproj2[1,nproj1]),
#'             ... ) )
#'             )
#'     ... \}
#'
#' GTH potentials with spin-orbit coupling (SOC) data use a two-item header
#' (nproj_types, 'SOC') at index 4 and append a SOC matrix kproj to each
#' angular-momentum channel::
#'
#'    \{ atom: ( (nelec_s, nele_p, nelec_d, ...),
#'             rloc, nexp, (cexp_1, cexp_2, ..., cexp_nexp),
#'             (nproj_types, 'SOC'),
#'             (r1, nproj1, ( (hproj1[1,1], hproj1[1,2], ..., hproj1[1,nproj1]),
#'                            (hproj1[2,1], hproj1[2,2], ..., hproj1[2,nproj1]),
#'                            ...
#'                            (hproj1[nproj1,1], hproj1[nproj1,2], ...        ) ),
#'                          ( (kproj1[1,1], kproj1[1,2], ..., kproj1[1,nproj1]),
#'                            (kproj1[2,1], kproj1[2,2], ..., kproj1[2,nproj1]),
#'                            ...
#'                            (kproj1[nproj1,1], kproj1[nproj1,2], ...        ) )),
#'             ... ) )
#'             )
#'     ... \}
#'
#' Each kproj is a symmetric matrix, with the same shape as hproj in the same channel.
#'
#' Args:
#'     pseudo_tab : dict
#'         Similar to pseudo (a dict), it **cannot** be a str
#'
#' Returns:
#'     Formatted pseudo
#'
#' Examples:
#'
#' > gto_format_pseudo(list(H = "gth-blyp", He = "gth-pade"))
#' \{'H': [[1],
#'     0.2, 2, [-4.19596147, 0.73049821], 0],
#'  'He': [[2],
#'     0.2, 2, [-9.1120234, 1.69836797], 0]\}
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$format_pseudo} for direct access to the Python object.
#' @noMd
#' @export
gto_format_pseudo <- function(pseudo_tab) {
  .pyscf_call("pyscf.gto", "format_pseudo", .supplied_args())
}

#' Convert a Z-matrix to Cartesian coordinates (\code{pyscf.gto.from_zmatrix})
#'
#' Converts a Z-matrix string to Cartesian coordinates: returns a list with one \code{list(symbol, c(x, y, z))} per atom. Each line (lines separated by newlines or \code{;}) has an atom symbol followed by up to three pairs of (1-based reference atom, value): distance, angle (degrees) and dihedral angle (degrees). The first atom is put at the origin, the second on the x axis and the third in the xz plane; coordinates are in the units of the distances. \code{\link{gto_M}} also accepts a Z-matrix directly as \code{atom}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.from_zmatrix}.
#' The same Python object is also available as \code{zmat}, \code{zmat2cart} (R: \code{gto_zmat}, \code{gto_zmat2cart}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.from_zmatrix} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atomstr Character. A Z-matrix, one atom per line (or separated by \code{;}): symbol, then (atom, distance), (atom, angle) and (atom, dihedral) with 1-based atom numbers; angles in degrees. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.from_zmatrix} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' > a <- "H
#' + H 1 2.67247631453057
#' + H 1 4.22555607338457 2 50.7684795164077
#' + H 1 2.90305235726773 2 79.3904651036893 3 6.20854462618583"
#' > for (x in gto_zmat2cart(a)) \{
#' +   print(x)
#' + \}
#' ['H', array([ 0.,  0.,  0.])]
#' ['H', array([ 2.67247631,  0.        ,  0.        ])]
#' ['H', array([ 2.67247631,  0.        ,  3.27310166])]
#' ['H', array([ 0.53449526,  0.30859098,  2.83668811])]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$from_zmatrix} for direct access to the Python object.
#' @noMd
#' @export
gto_from_zmatrix <- function(atomstr) {
  .pyscf_call("pyscf.gto", "from_zmatrix", .supplied_args())
}

#' @rdname gto_from_zmatrix
#' @export
gto_zmat <- function(atomstr) {
  .pyscf_call("pyscf.gto", "zmat", .supplied_args())
}

#' @rdname gto_from_zmatrix
#' @export
gto_zmat2cart <- function(atomstr) {
  .pyscf_call("pyscf.gto", "zmat2cart", .supplied_args())
}

#' Read molecular geometry from a file (in testing) (\code{pyscf.gto.fromfile})
#'
#' Read molecular geometry from a file (in testing) R interface to the Python object \code{pyscf.gto.fromfile}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.fromfile} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param filename Character. Path of the geometry file to read. Its extension selects the format when \code{format} is \code{NULL}. The result is the geometry as a character string that can be used as \code{atom} in \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param format Character: \code{"xyz"} (XYZ Cartesian coordinates: atom count, title line, then one line per atom), \code{"zmat"} (Z-matrix), \code{"sdf"}, or \code{"raw"} (each line \code{symbol x y z}). \code{NULL} guesses it from the file extension (\code{.xyz}, \code{.zmat}, \code{.sdf}); other extensions are read as \code{"raw"}. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.fromfile} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Read molecular geometry from a file
#' (in testing)
#'
#' Supported formats:
#'     | raw: Each line is  <symbol> <x> <y> <z>
#'     | xyz: XYZ cartesian coordinates format
#'     | zmat: Z-matrix format
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$fromfile} for direct access to the Python object.
#' @noMd
#' @export
gto_fromfile <- function(filename, format = NULL) {
  .pyscf_call("pyscf.gto", "fromfile", .supplied_args())
}

#' Convert the string of the specified format to internal format (in testing) (\code{pyscf.gto.fromstring})
#'
#' Convert the string of the specified format to internal format (in testing) R interface to the Python object \code{pyscf.gto.fromstring}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.fromstring} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param string Character string with the molecular geometry in the given \code{format}; for \code{"xyz"} the first line is the number of atoms, the second a title, then one line \code{symbol x y z} per atom. The result is a string usable as \code{atom} in \code{\link{gto_M}}. [Taken from pyscf help prose]
#' @param format Character, case-insensitive: \code{"xyz"} (XYZ Cartesian coordinates), \code{"zmat"} (Z-matrix) or \code{"raw"} (lines \code{symbol x y z}; both returned unchanged), or \code{"sdf"} (atom block of an MDL molfile). Other values give an error. [Taken from pyscf help prose]. PySCF default: \code{"xyz"}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.fromstring} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the string of the specified format to internal format
#' (in testing)
#'
#' Supported formats:
#'     | raw: Each line is  <symbol> <x> <y> <z>
#'     | xyz: XYZ cartesian coordinates format
#'     | zmat: Z-matrix format
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$fromstring} for direct access to the Python object.
#' @noMd
#' @export
gto_fromstring <- function(string, format = "xyz") {
  .pyscf_call("pyscf.gto", "fromstring", .supplied_args())
}

#' int_0^inf x^n exp(-alpha x^2) dx (\code{pyscf.gto.gaussian_int})
#'
#' int_0^inf x^n exp(-alpha x^2) dx R interface to the Python object \code{pyscf.gto.gaussian_int}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.gaussian_int} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{n} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param n Power n of x in the integrand x^n exp(-alpha x^2). [Taken from pyscf help prose]
#' @param alpha Positive number. Gaussian exponent alpha. [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.gaussian_int} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' int_0^inf x^n exp(-alpha x^2) dx
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$gaussian_int} for direct access to the Python object.
#' @noMd
#' @export
gto_gaussian_int <- function(n, alpha) {
  .pyscf_call("pyscf.gto", "gaussian_int", .supplied_args(),
              int_args = c("n"))
}

#' Overlap magnitudes measured by -log(overlap) between two shells (\code{pyscf.gto.get_overlap_cond})
#'
#' Overlap magnitudes measured by -log(overlap) between two shells R interface to the Python object \code{pyscf.gto.get_overlap_cond}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.get_overlap_cond} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param shls_slice Integer vector \code{c(ish0, ish1, jsh0, jsh1)}: 0-based start and end (exclusive) shell indices of the bra and ket ranges; only that block of shell pairs is computed. Note that the block values are stored row by row at the start of the returned \code{mol$nbas} x \code{mol$nbas} matrix (the other entries are 0), not at their shell positions. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return 2D mask array of shape (nbas,nbas)
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.get_overlap_cond} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Overlap magnitudes measured by -log(overlap) between two shells
#'
#' Args:
#'     mol : an instance of Mole
#'
#' Returns:
#'     2D mask array of shape (nbas,nbas)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$get_overlap_cond} for direct access to the Python object.
#' @noMd
#' @export
gto_get_overlap_cond <- function(mol, shls_slice = NULL) {
  .pyscf_call("pyscf.gto", "get_overlap_cond", .supplied_args())
}

#' 1e and 2e integral generator (\code{pyscf.gto.getints})
#'
#' 1e and 2e integral generator. R interface to the Python object \code{pyscf.gto.getints}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.getints} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{comp}, \code{hermi} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param intor_name str. The possible values are listed in a table in section 'PySCF documentation'.
#' @param atm int32 ndarray. libcint integral function argument
#' @param bas int32 ndarray. libcint integral function argument
#' @param env float64 ndarray. libcint integral function argument
#' @param shls_slice 8-element list. (ish_start, ish_end, jsh_start, jsh_end, ksh_start, ksh_end, lsh_start, lsh_end). PySCF default: \code{NULL}.
#' @param comp int. Components of the integrals, e.g. int1e_ipovlp has 3 components. PySCF default: \code{NULL}.
#' @param hermi int (1e integral only). Symmetry of the 1e integrals | 0 : no symmetry assumed (default) | 1 : hermitian | 2 : anti-hermitian. PySCF default: \code{0L}.
#' @param aosym str (2e integral only). Symmetry of the 2e integrals | 4 or '4' or 's4': 4-fold symmetry (default) | '2ij' or 's2ij' : symmetry between i, j in (ij|kl) | '2kl' or 's2kl' : symmetry between k, l in (ij|kl) | 1 or '1' or 's1': no symmetry. PySCF default: \code{"s1"}.
#' @param ao_loc Integer array of AO offsets of the shells (length \code{nrow(bas) + 1}) matching the basis type of \code{intor_name}, e.g. from \code{\link{gto_ao_loc_nr}}. A numeric vector (e.g. \code{as.vector(gto_ao_loc_nr(mol))}) is sent to Python as an integer array. \code{NULL} derives the offsets from \code{bas} and the suffix of \code{intor_name} (\code{_sph}, \code{_cart}, \code{_spinor}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param cintopt Precomputed libcint optimizer for \code{intor_name} with these \code{atm}, \code{bas}, \code{env} (a Python object made by \code{make_cintopt(atm, bas, env, intor_name)} of the Python module \code{pyscf.gto.moleintor}, e.g. via \code{reticulate::import}). It only saves setup time in repeated calls; \code{NULL} builds one for this call. The integrals do not depend on it. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param out ndarray (2e integral only). array to store the 2e AO integrals. PySCF default: \code{NULL}.
#' @return ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending on comp
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.getints} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' 1e and 2e integral generator.
#'
#' Args:
#'     intor_name : str
#'
#'         ================================  =============
#'         Function                          Expression
#'         ================================  =============
#'         "int1e_ovlp"                      ( \\| \\)
#'         "int1e_nuc"                       ( \\| nuc \\| \\)
#'         "int1e_kin"                       (.5 \\| p dot p\\)
#'         "int1e_ia01p"                     (#C(0 1) \\| nabla-rinv \\| cross p\\)
#'         "int1e_giao_irjxp"                (#C(0 1) \\| r cross p\\)
#'         "int1e_cg_irxp"                   (#C(0 1) \\| rc cross p\\)
#'         "int1e_giao_a11part"              (-.5 \\| nabla-rinv \\| r\\)
#'         "int1e_cg_a11part"                (-.5 \\| nabla-rinv \\| rc\\)
#'         "int1e_a01gp"                     (g \\| nabla-rinv cross p \\|\\)
#'         "int1e_igkin"                     (#C(0 .5) g \\| p dot p\\)
#'         "int1e_igovlp"                    (#C(0 1) g \\|\\)
#'         "int1e_ignuc"                     (#C(0 1) g \\| nuc \\|\\)
#'         "int1e_z"                         ( \\| zc \\| \\)
#'         "int1e_zz"                        ( \\| zc zc \\| \\)
#'         "int1e_r"                         ( \\| rc \\| \\)
#'         "int1e_r2"                        ( \\| rc dot rc \\| \\)
#'         "int1e_rr"                        ( \\| rc rc \\| \\)
#'         "int1e_rrr"                       ( \\| rc rc rc \\| \\)
#'         "int1e_rrrr"                      ( \\| rc rc rc rc \\| \\)
#'         "int1e_pnucp"                     (p* \\| nuc dot p \\| \\)
#'         "int1e_prinvxp"                   (p* \\| rinv cross p \\| \\)
#'         "int1e_ipovlp"                    (nabla \\|\\)
#'         "int1e_ipkin"                     (.5 nabla \\| p dot p\\)
#'         "int1e_ipnuc"                     (nabla \\| nuc \\|\\)
#'         "int1e_iprinv"                    (nabla \\| rinv \\|\\)
#'         "int1e_rinv"                      (\\| rinv \\|\\)
#'         "int1e_pnucxp"                    (p* \\| nuc cross p \\| \\)
#'         "int1e_irp"                       ( \\| rc nabla \\| \\)
#'         "int1e_irrp"                      ( \\| rc rc nabla \\| \\)
#'         "int1e_irpr"                      ( \\| rc nabla rc \\| \\)
#'         "int1e_ggovlp"                    ( \\| g g \\| \\)
#'         "int1e_ggkin"                     (.5 \\| g g p dot p \\| \\)
#'         "int1e_ggnuc"                     ( \\| g g nuc \\| \\)
#'         "int1e_grjxp"                     ( \\| g r cross p \\| \\)
#'         "ECPscalar"                       AREP ECP integrals, similar to int1e_nuc
#'         "ECPscalar_ipnuc"                 (nabla i | ECP | ), similar to int1e_ipnuc
#'         "ECPscalar_iprinv"                similar to int1e_iprinv for a specific atom
#'         "ECPscalar_ignuc"                 similar to int1e_ignuc
#'         "ECPscalar_iprinvip"              similar to int1e_iprinvip
#'         "ECPso"                           < | Spin-orbit ECP | >
#'         "int1e_ovlp_spinor"               ( \\| \\)
#'         "int1e_nuc_spinor"                ( \\| nuc \\|\\)
#'         "int1e_srsr_spinor"               (sigma dot r \\| sigma dot r\\)
#'         "int1e_sr_spinor"                 (sigma dot r \\|\\)
#'         "int1e_srsp_spinor"               (sigma dot r \\| sigma dot p\\)
#'         "int1e_spsp_spinor"               (sigma dot p \\| sigma dot p\\)
#'         "int1e_sp_spinor"                 (sigma dot p \\|\\)
#'         "int1e_spnucsp_spinor"            (sigma dot p \\| nuc \\| sigma dot p\\)
#'         "int1e_srnucsr_spinor"            (sigma dot r \\| nuc \\| sigma dot r\\)
#'         "int1e_govlp_spinor"              (g \\|\\)
#'         "int1e_gnuc_spinor"               (g \\| nuc \\|\\)
#'         "int1e_cg_sa10sa01_spinor"        (.5 sigma cross rc \\| sigma cross nabla-rinv \\|\\)
#'         "int1e_cg_sa10sp_spinor"          (.5 rc cross sigma \\| sigma dot p\\)
#'         "int1e_cg_sa10nucsp_spinor"       (.5 rc cross sigma \\| nuc \\| sigma dot p\\)
#'         "int1e_giao_sa10sa01_spinor"      (.5 sigma cross r \\| sigma cross nabla-rinv \\|\\)
#'         "int1e_giao_sa10sp_spinor"        (.5 r cross sigma \\| sigma dot p\\)
#'         "int1e_giao_sa10nucsp_spinor"     (.5 r cross sigma \\| nuc \\| sigma dot p\\)
#'         "int1e_sa01sp_spinor"             (\\| nabla-rinv cross sigma \\| sigma dot p\\)
#'         "int1e_spgsp_spinor"              (g sigma dot p \\| sigma dot p\\)
#'         "int1e_spgnucsp_spinor"           (g sigma dot p \\| nuc \\| sigma dot p\\)
#'         "int1e_spgsa01_spinor"            (g sigma dot p \\| nabla-rinv cross sigma \\|\\)
#'         "int1e_spspsp_spinor"             (sigma dot p \\| sigma dot p sigma dot p\\)
#'         "int1e_spnuc_spinor"              (sigma dot p \\| nuc \\|\\)
#'         "int1e_ipovlp_spinor"             (nabla \\|\\)
#'         "int1e_ipkin_spinor"              (.5 nabla \\| p dot p\\)
#'         "int1e_ipnuc_spinor"              (nabla \\| nuc \\|\\)
#'         "int1e_iprinv_spinor"             (nabla \\| rinv \\|\\)
#'         "int1e_ipspnucsp_spinor"          (nabla sigma dot p \\| nuc \\| sigma dot p\\)
#'         "int1e_ipsprinvsp_spinor"         (nabla sigma dot p \\| rinv \\| sigma dot p\\)
#'         "int1e_grids"                     ( \\| 1/r_grids \\| \\)
#'         "int1e_grids_spinor"              ( \\| 1/r_grids \\| \\)
#'         "int1e_grids_ip"                  (nabla \\| 1/r_grids \\| \\)
#'         "int1e_grids_ip_spinor"           (nabla \\| 1/r_grids \\| \\)
#'         "int1e_grids_spvsp_spinor"        (sigma dot p \\| 1/r_grids \\| sigma dot p\\)
#'         "int2e"                           ( \\, \\| \\, \\)
#'         "int2e_ig1"                       (#C(0 1) g \\, \\| \\, \\)
#'         "int2e_gg1"                       (g g \\, \\| \\, \\)
#'         "int2e_g1g2"                      (g \\, \\| g \\, \\)
#'         "int2e_p1vxp1"                    ( p* \\, cross p \\| \\, \\) ; SSO
#'         "int2e_spinor"                    (, \\| \\, \\)
#'         "int2e_spsp1_spinor"              (sigma dot p \\, sigma dot p \\| \\, \\)
#'         "int2e_spsp1spsp2_spinor"         (sigma dot p \\, sigma dot p \\| sigma dot p \\, sigma dot p \\)
#'         "int2e_srsr1_spinor"              (sigma dot r \\, sigma dot r \\| \\,\\)
#'         "int2e_srsr1srsr2_spinor"         (sigma dot r \\, sigma dot r \\| sigma dot r \\, sigma dot r\\)
#'         "int2e_cg_sa10sp1_spinor"         (.5 rc cross sigma \\, sigma dot p \\| \\,\\)
#'         "int2e_cg_sa10sp1spsp2_spinor"    (.5 rc cross sigma \\, sigma dot p \\| sigma dot p \\, sigma dot p \\)
#'         "int2e_giao_sa10sp1_spinor"       (.5 r cross sigma \\, sigma dot p \\| \\,\\)
#'         "int2e_giao_sa10sp1spsp2_spinor"  (.5 r cross sigma \\, sigma dot p \\| sigma dot p \\, sigma dot p \\)
#'         "int2e_g1_spinor"                 (g \\, \\| \\,\\)
#'         "int2e_spgsp1_spinor"             (g sigma dot p \\, sigma dot p \\| \\,\\)
#'         "int2e_g1spsp2_spinor"            (g \\, \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_spgsp1spsp2_spinor"        (g sigma dot p \\, sigma dot p \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_spv1_spinor"               (sigma dot p \\, \\| \\,\\)
#'         "int2e_vsp1_spinor"               (\\, sigma dot p \\| \\,\\)
#'         "int2e_spsp2_spinor"              (\\, \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_spv1spv2_spinor"           (sigma dot p \\, \\| sigma dot p \\,\\)
#'         "int2e_vsp1spv2_spinor"           (\\, sigma dot p \\| sigma dot p \\,\\)
#'         "int2e_spv1vsp2_spinor"           (sigma dot p \\, \\| \\, sigma dot p\\)
#'         "int2e_vsp1vsp2_spinor"           (\\, sigma dot p \\| \\, sigma dot p\\)
#'         "int2e_spv1spsp2_spinor"          (sigma dot p \\, \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_vsp1spsp2_spinor"          (\\, sigma dot p \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_ig1"                       (#C(0 1) g \\, \\| \\, \\)
#'         "int2e_ip1"                       (nabla \\, \\| \\,\\)
#'         "int2e_ip1_spinor"                (nabla \\, \\| \\,\\)
#'         "int2e_ipspsp1_spinor"            (nabla sigma dot p \\, sigma dot p \\| \\,\\)
#'         "int2e_ip1spsp2_spinor"           (nabla \\, \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_ipspsp1spsp2_spinor"       (nabla sigma dot p \\, sigma dot p \\| sigma dot p \\, sigma dot p\\)
#'         "int2e_ipsrsr1_spinor"            (nabla sigma dot r \\, sigma dot r \\| \\,\\)
#'         "int2e_ip1srsr2_spinor"           (nabla \\, \\| sigma dot r \\, sigma dot r\\)
#'         "int2e_ipsrsr1srsr2_spinor"       (nabla sigma dot r \\, sigma dot r \\| sigma dot r \\, sigma dot r\\)
#'         "int2e_ip1"                       (nabla \\, \\| \\,\\)
#'         "int2e_ssp1ssp2_spinor"           ( \\, sigma dot p \\| gaunt \\| \\, sigma dot p\\)
#'         "int2e_cg_ssa10ssp2_spinor"       (rc cross sigma \\, \\| gaunt \\| \\, sigma dot p\\)
#'         "int2e_giao_ssa10ssp2_spinor"     (r cross sigma  \\, \\| gaunt \\| \\, sigma dot p\\)
#'         "int2e_gssp1ssp2_spinor"          (g \\, sigma dot p  \\| gaunt \\| \\, sigma dot p\\)
#'         "int2e_ipip1"                     ( nabla nabla \\, \\| \\, \\)
#'         "int2e_ipvip1"                    ( nabla \\, nabla \\| \\, \\)
#'         "int2e_ip1ip2"                    ( nabla \\, \\| nabla \\, \\)
#'         "int3c2e_ip1"                     (nabla \\, \\| \\)
#'         "int3c2e_ip2"                     ( \\, \\| nabla\\)
#'         "int2c2e_ip1"                     (nabla \\| r12 \\| \\)
#'         "int3c2e_spinor"                  (nabla \\, \\| \\)
#'         "int3c2e_spsp1_spinor"            (nabla \\, \\| \\)
#'         "int3c2e_ip1_spinor"              (nabla \\, \\| \\)
#'         "int3c2e_ip2_spinor"              ( \\, \\| nabla\\)
#'         "int3c2e_ipspsp1_spinor"          (nabla sigma dot p \\, sigma dot p \\| \\)
#'         "int3c2e_spsp1ip2_spinor"         (sigma dot p \\, sigma dot p \\| nabla \\)
#'         "ECPscalar_spinor"                AREP ECP integrals, similar to int1e_nuc
#'         "ECPscalar_ipnuc_spinor"          (nabla i | ECP | ), similar to int1e_ipnuc
#'         "ECPscalar_iprinv_spinor"         similar to int1e_iprinv for a specific atom
#'         "ECPscalar_ignuc_spinor"          similar to int1e_ignuc
#'         "ECPscalar_iprinvip_spinor"       similar to int1e_iprinvip
#'         "ECPso_spinor"                    < | sigam dot Spin-orbit ECP | >
#'         ================================  =============
#'
#'         ==========   =============
#'         Symbol       Meaning
#'         ==========   =============
#'         p            -i \\nabla
#'         ip           \\nabla
#'         r0           \\vec\{r\} - (0,0,0)
#'         rc           \\vec\{r\} - \\vec\{R\}_\{(\\texttt\{env[PTR_COMMON_ORIG]\})\}
#'         ri           \\vec\{r\} - \\vec\{R\}_i
#'         rj           \\vec\{r\} - \\vec\{R\}_j
#'         rk           \\vec\{r\} - \\vec\{R\}_k
#'         rl           \\vec\{r\} - \\vec\{R\}_l
#'         r            can be ri/rj/rk/rl; associate with the basis it operates
#'         g            (i/2) (\\vec\{R\}_\{bra\} - \\vec\{R\}_\{ket\}) \\times \\vec\{r\}
#'         sigma        three pauli matrices
#'         dot, cross   can be used to combine operator-bra or operator-ket
#'         rinv         |\\vec\{r\} - \\vec\{R\}_\{(\\texttt\{env[PTR_RINV_ORIG]\})\}|^\{-1\}
#'         nuc          \\sum_N Z_N |\\vec\{r\} - \\vec\{R\}_N|^\{-1\}
#'         nabla-rinv   \\nabla |\\vec\{r\} - \\vec\{R\}_\{(\\texttt\{env[PTR_RINV_ORIG]\})\}|^\{-1\}
#'         gaunt        \\alpha_i \\cdot \\alpha_j  / |\\vec\{r\}_i - \\vec\{r\}_j|, \\
#'                      note the minus sign in Gaunt is not included
#'         breit        :math:`-(\\alpha_i \\cdot \\alpha_j)/(2 |\\vec\{r\}_i - \\vec\{r\}_j|) \\
#'                      - ((\\alpha_i \\cdot r_\{ij\})  (\\alpha_j \\cdot r_\{ij\})) / \\
#'                      (2|\\vec\{r\}_i - \\vec\{r\}_j|^3)`
#'         ==========   =============
#'
#'     atm : int32 ndarray
#'         libcint integral function argument
#'     bas : int32 ndarray
#'         libcint integral function argument
#'     env : float64 ndarray
#'         libcint integral function argument
#'
#' Kwargs:
#'     shls_slice : 8-element list
#'         (ish_start, ish_end, jsh_start, jsh_end, ksh_start, ksh_end, lsh_start, lsh_end)
#'     comp : int
#'         Components of the integrals, e.g. int1e_ipovlp has 3 components.
#'     hermi : int (1e integral only)
#'         Symmetry of the 1e integrals
#'
#'         | 0 : no symmetry assumed (default)
#'         | 1 : hermitian
#'         | 2 : anti-hermitian
#'
#'     aosym : str (2e integral only)
#'         Symmetry of the 2e integrals
#'
#'         | 4 or '4' or 's4': 4-fold symmetry (default)
#'         | '2ij' or 's2ij' : symmetry between i, j in (ij|kl)
#'         | '2kl' or 's2kl' : symmetry between k, l in (ij|kl)
#'         | 1 or '1' or 's1': no symmetry
#'
#'     out : ndarray (2e integral only)
#'         array to store the 2e AO integrals
#'
#' Returns:
#'     ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending on comp
#'
#' Examples:
#'
#' > mol$build(atom = "H 0 0 0; H 0 0 1.1", basis = "sto-3g")
#' > gto_getints("int1e_ipnuc_sph", mol$`_atm`, mol$`_bas`, mol$`_env`, comp = 3L)  # <nabla i | V_nuc | j>
#' [[[ 0.          0.        ]
#'   [ 0.          0.        ]]
#'  [[ 0.          0.        ]
#'   [ 0.          0.        ]]
#'  [[ 0.10289944  0.48176097]
#'   [-0.48176097 -0.10289944]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$getints} for direct access to the Python object.
#' @noMd
#' @export
gto_getints <- function(intor_name, atm, bas, env, shls_slice = NULL,
                        comp = NULL, hermi = 0L, aosym = "s1", ao_loc = NULL,
                        cintopt = NULL, out = NULL) {
  .pyscf_call("pyscf.gto", "getints", .supplied_args(),
              int_args = c("comp", "hermi"))
}

#' For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e, 2-center-2e or... (\code{pyscf.gto.getints_by_shell})
#'
#' For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e, 2-center-2e or 3-center-2e integrals R interface to the Python object \code{pyscf.gto.getints_by_shell}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.getints_by_shell} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{comp} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param intor_name str. See also \code{getints} for the supported intor_name
#' @param shls list of int. The AO shell-ids of the integrals
#' @param atm int32 ndarray. libcint integral function argument
#' @param bas int32 ndarray. libcint integral function argument
#' @param env float64 ndarray. libcint integral function argument
#' @param comp int. Components of the integrals, e.g. int1e_ipovlp has 3 components. PySCF default: \code{1L}.
#' @return ndarray of 2-dim to 5-dim, depending on the integral type (1e, 2e, 3c-2e, 2c2e) and the value of comp
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.getints_by_shell} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e,
#' 2-center-2e or 3-center-2e integrals
#'
#' Args:
#'     intor_name : str
#'         See also getints for the supported intor_name
#'     shls : list of int
#'         The AO shell-ids of the integrals
#'     atm : int32 ndarray
#'         libcint integral function argument
#'     bas : int32 ndarray
#'         libcint integral function argument
#'     env : float64 ndarray
#'         libcint integral function argument
#'
#' Kwargs:
#'     comp : int
#'         Components of the integrals, e.g. int1e_ipovlp has 3 components.
#'
#' Returns:
#'     ndarray of 2-dim to 5-dim, depending on the integral type (1e,
#'     2e, 3c-2e, 2c2e) and the value of comp
#'
#' Examples:
#'     The gradients of the spherical 2e integrals
#'
#' > mol$build(atom = "H 0 0 0; H 0 0 1.1", basis = "sto-3g")
#' > gto_getints_by_shell("int2e_ip1_sph", c(0L, 1L, 0L, 1L), mol$`_atm`,
#' +     mol$`_bas`, mol$`_env`, comp = 3L)
#' [[[[[-0.        ]]]]
#'   [[[[-0.        ]]]]
#'   [[[[-0.08760462]]]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$getints_by_shell} for direct access to the Python object.
#' @noMd
#' @export
gto_getints_by_shell <- function(intor_name, shls, atm, bas, env, comp = 1L) {
  .pyscf_call("pyscf.gto", "getints_by_shell", .supplied_args(),
              int_args = c("comp"))
}

#' Normalized factor for GTO radial part   g=r^l e^\{-\\alpha r^2\} (\code{pyscf.gto.gto_norm})
#'
#' Normalized factor for GTO radial part   \code{g=r^l e^\{-\\alpha r^2\}} R interface to the Python object \code{pyscf.gto.gto_norm}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.gto_norm} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l int. angular momentum
#' @param expnt exponent \code{\\alpha}
#' @return normalization factor
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.gto_norm} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Normalized factor for GTO radial part   g=r^l e^\{-\\alpha r^2\}
#'
#' .. math::
#'
#'     \\frac\{1\}\{\\sqrt\{\\int g^2 r^2 dr\}\}
#'     = \\sqrt\{\\frac\{2^\{2l+3\} (l+1)! (2a)^\{l+1.5\}\}\{(2l+2)!\\sqrt\{\\pi\}\}\}
#'
#' Ref: H. B. Schlegel and M. J. Frisch, Int. J. Quant.  Chem., 54(1995), 83-87.
#'
#' Args:
#'     l (int):
#'         angular momentum
#'     expnt :
#'         exponent \\alpha
#'
#' Returns:
#'     normalization factor
#'
#' Examples:
#'
#' > print(gto_gto_norm(0L, 1L))
#' 2.5264751109842591
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$gto_norm} for direct access to the Python object.
#' @noMd
#' @export
gto_gto_norm <- function(l, expnt) {
  .pyscf_call("pyscf.gto", "gto_norm", .supplied_args(),
              int_args = c("l"))
}

#' Moment of inertia tensor (\code{pyscf.gto.inertia_moment})
#'
#' Computes the 3 x 3 moment of inertia tensor of the molecule with respect to its center of mass. With the default masses (atomic mass units) and coordinates (Bohr), the result is in amu Bohr^2. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.inertia_moment}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gto.inertia_moment}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mass Atomic masses, one per atom, as a one-dimensional array, e.g. \code{array(c(16, 2, 2))} (a plain numeric vector is passed to Python as a list and gives an error); if NULL the masses from \code{mol$atom_mass_list()} (atomic mass units) are used. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param coords Numeric matrix of atomic coordinates (one row per atom, x/y/z columns); if NULL, \code{mol$atom_coords()} (Bohr) is used. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$inertia_moment} for direct access to the Python object.
#' @noMd
#' @export
gto_inertia_moment <- function(mol, mass = NULL, coords = NULL) {
  .pyscf_call("pyscf.gto", "inertia_moment", .supplied_args())
}

#' 1-electron integrals from two molecules like (\code{pyscf.gto.intor_cross})
#'
#' 1-electron integrals from two molecules like R interface to the Python object \code{pyscf.gto.intor_cross}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.intor_cross} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{comp} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param intor str. Name of the 1-electron integral, such as int1e_ovlp_sph (spherical overlap), int1e_nuc_cart (cartesian nuclear attraction), int1e_ipovlp_spinor (spinor overlap gradients), etc.  Ref to \code{getints} for the full list of available 1-electron integral names
#' @param mol1 The first molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 The second molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param comp int. Components of the integrals, e.g. int1e_ipovlp_sph has 3 components. PySCF default: \code{NULL}.
#' @param grids ndarray. Coordinates of grids for the int1e_grids integrals. PySCF default: \code{NULL}.
#' @return ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending on comp
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.intor_cross} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' 1-electron integrals from two molecules like
#'
#' .. math::
#'
#'     \\langle \\mu | intor | \\nu \\rangle, \\mu \\in mol1, \\nu \\in mol2
#'
#' Args:
#'     intor : str
#'         Name of the 1-electron integral, such as int1e_ovlp_sph (spherical overlap),
#'         int1e_nuc_cart (cartesian nuclear attraction), int1e_ipovlp_spinor
#'         (spinor overlap gradients), etc.  Ref to getints for the
#'         full list of available 1-electron integral names
#'     mol1, mol2:
#'         Mole objects
#'
#' Kwargs:
#'     comp : int
#'         Components of the integrals, e.g. int1e_ipovlp_sph has 3 components
#'     grids : ndarray
#'         Coordinates of grids for the int1e_grids integrals
#'
#' Returns:
#'     ndarray of 1-electron integrals, can be either 2-dim or 3-dim, depending on comp
#'
#' Examples:
#'     Compute the overlap between H2 molecule and O atom
#'
#' > mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto3g")
#' > mol2 <- gto_M(atom = "O 0 0 0", basis = "sto3g")
#' > gto_intor_cross("int1e_ovlp_sph", mol1, mol2)
#' [[ 0.04875181  0.44714688  0.          0.37820346  0.        ]
#'  [ 0.04875181  0.44714688  0.          0.          0.37820346]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$intor_cross} for direct access to the Python object.
#' @noMd
#' @export
gto_intor_cross <- function(intor, mol1, mol2, comp = NULL, grids = NULL) {
  .pyscf_call("pyscf.gto", "intor_cross", .supplied_args(),
              int_args = c("comp"))
}

#' Return whether the unit is recognized as A.U (\code{pyscf.gto.is_au})
#'
#' Return whether the unit is recognized as A.U. or not R interface to the Python object \code{pyscf.gto.is_au}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.is_au} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param unit Character. A length unit, e.g. \code{"Bohr"}, \code{"AU"} (both atomic units) or \code{"Angstrom"}; matched case-insensitively. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.is_au} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Return whether the unit is recognized as A.U. or not
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$is_au} for direct access to the Python object.
#' @noMd
#' @export
gto_is_au <- function(unit) {
  .pyscf_call("pyscf.gto", "is_au", .supplied_args())
}

#' Whether an atom symbol denotes a ghost atom (\code{pyscf.gto.is_ghost_atom})
#'
#' Tests whether an atom is a ghost atom: returns TRUE for an integer charge of 0 (e.g. \code{0L}), for a symbol containing \code{"GHOST"} (in any case), or for a symbol starting with upper-case \code{"X"} (except \code{"Xe"} and \code{"XE"}), FALSE otherwise. A charge given as a double (e.g. \code{0}) gives an error. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.is_ghost_atom}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gto.is_ghost_atom}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param symb_or_chg An element symbol (character, e.g. \code{"O"}, \code{"Ghost-O"} or \code{"X"}) or a nuclear charge given as an integer (e.g. \code{0L}; a double such as \code{0} gives an error). An integer charge of 0 counts as a ghost atom. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$is_ghost_atom} for direct access to the Python object.
#' @noMd
#' @export
gto_is_ghost_atom <- function(symb_or_chg) {
  .pyscf_call("pyscf.gto", "is_ghost_atom", .supplied_args())
}

#' The number of Cartesian function associated with given angular momentum (\code{pyscf.gto.len_cart})
#'
#' The number of Cartesian function associated with given angular momentum. R interface to the Python object \code{pyscf.gto.len_cart}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.len_cart} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.len_cart} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The number of Cartesian function associated with given angular momentum.
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$len_cart} for direct access to the Python object.
#' @noMd
#' @export
gto_len_cart <- function(l) {
  .pyscf_call("pyscf.gto", "len_cart", .supplied_args(),
              int_args = c("l"))
}

#' The number of spinor associated with given angular momentum and kappa (\code{pyscf.gto.len_spinor})
#'
#' The number of spinor associated with given angular momentum and kappa.  If kappa is 0, return 4l+2 R interface to the Python object \code{pyscf.gto.len_spinor}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.len_spinor} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l}, \code{kappa} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param kappa Integer. Relativistic quantum number kappa of the spinor shell: 0 for both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2 only, a positive value for j = l - 1/2 only. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.len_spinor} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The number of spinor associated with given angular momentum and kappa.  If kappa is 0,
#' return 4l+2
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$len_spinor} for direct access to the Python object.
#' @noMd
#' @export
gto_len_spinor <- function(l, kappa) {
  .pyscf_call("pyscf.gto", "len_spinor", .supplied_args(),
              int_args = c("l", "kappa"))
}

#' Convert the basis of the given symbol to internal format (\code{pyscf.gto.load})
#'
#' Convert the basis of the given symbol to internal format R interface to the Python object \code{pyscf.gto.load}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.load} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param filename_or_basisname str. Case insensitive basis set name. Special characters will be removed. or a string of "path/to/file" which stores the basis functions
#' @param symb str. Atomic symbol, Special characters will be removed.
#' @param optimize Logical. Applies to basis sets read from a file or from basis text (NWChem or CP2K format). If \code{TRUE}, shells of the same angular momentum that are written as separate (segmented) contractions are merged into one generally contracted shell over their common primitive exponents; if \code{FALSE} each contraction stays a separate shell (primitives with zero coefficient are dropped). The basis functions are the same. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.load} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Convert the basis of the given symbol to internal format
#'
#' Args:
#'     filename_or_basisname : str
#'         Case insensitive basis set name. Special characters will be removed.
#'         or a string of "path/to/file" which stores the basis functions
#'     symb : str
#'         Atomic symbol, Special characters will be removed.
#'
#' Examples:
#'     Load STO 3G basis of carbon to oxygen atom
#'
#' > mol <- gto_Mole()
#' > mol$basis <- list(O = gto_load("sto-3g", "C"))
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$load} for direct access to the Python object.
#' @noMd
#' @export
gto_load <- function(filename_or_basisname, symb, optimize = FALSE) {
  .pyscf_call("pyscf.gto", "load", .supplied_args())
}

#' Parses ECP database file (\code{pyscf.gto.load_ecp})
#'
#' Parses ECP database file R interface to the Python object \code{pyscf.gto.load_ecp}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.load_ecp} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param filename_or_basisname Character. Name of an ECP or basis set with ECPs (e.g. \code{"lanl2dz"}), or the path of a file with ECPs in NWChem format. [Reconstructed based on pyscf source code, tested to work.]
#' @param symb Character. Element symbol, e.g. \code{"I"}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.load_ecp} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Parses ECP database file
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$load_ecp} for direct access to the Python object.
#' @noMd
#' @export
gto_load_ecp <- function(filename_or_basisname, symb) {
  .pyscf_call("pyscf.gto", "load_ecp", .supplied_args())
}

#' Deserialize a str containing a JSON document to a Mole object (\code{pyscf.gto.loads})
#'
#' Deserialize a str containing a JSON document to a Mole object. R interface to the Python object \code{pyscf.gto.loads}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.loads} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param molstr Character. A JSON string written by \code{mol$dumps()}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.loads} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Deserialize a str containing a JSON document to a Mole object.
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$loads} for direct access to the Python object.
#' @noMd
#' @export
gto_loads <- function(molstr) {
  .pyscf_call("pyscf.gto", "loads", .supplied_args())
}

#' Convert the internal format Mole$`_atom` to the format required by libcint integrals (\code{pyscf.gto.make_atm_env})
#'
#' Convert the internal format \code{Mole$`_atom`} to the format required by \code{libcint} integrals R interface to the Python object \code{pyscf.gto.make_atm_env}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.make_atm_env} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{ptr}, \code{nuclear_model} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atom One atom in PySCF internal format, \code{list(symbol, c(x, y, z))} with coordinates in Bohr (an element of \code{mol$`_atom`}). The result is \code{list(atm, env)}: the 6 integers of the atom's \code{_atm} row (charge, coordinate pointer, nuclear model, zeta pointer, ...) and \code{c(x, y, z, zeta)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ptr Integer. 0-based position in the full \code{_env} vector where this atom's coordinates will be stored; it becomes the coordinate pointer of the \code{_atm} row, and \code{ptr + 3} the zeta pointer. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param nuclear_model Nuclear charge model: \code{1} (point nucleus, zeta = 0), \code{2} (Gaussian nucleus with the zeta of \code{\link{gto_dyall_nuc_mod}}), or an R function \code{function(nuc_charge, nucprop)} returning zeta (the model is then set to 2). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1L}.
#' @param nucprop Named list of nuclear properties passed to the zeta function of the Gaussian model, e.g. \code{list(mass = 2.014)} (the mass in amu changes the zeta of \code{\link{gto_dyall_nuc_mod}}); not used for a point nucleus. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.make_atm_env} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert the internal format Mole$`_atom` to the format required
#' by libcint integrals
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$make_atm_env} for direct access to the Python object.
#' @noMd
#' @export
gto_make_atm_env <- function(atom, ptr = 0L, nuclear_model = 1L,
                             nucprop = NULL) {
  .pyscf_call("pyscf.gto", "make_atm_env", .supplied_args(),
              int_args = c("ptr", "nuclear_model"))
}

#' Convert Mole$basis to the argument bas for libcint integrals (\code{pyscf.gto.make_bas_env})
#'
#' Convert \code{Mole$basis} to the argument \code{bas} for \code{libcint} integrals R interface to the Python object \code{pyscf.gto.make_bas_env}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.make_bas_env} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{atom_id}, \code{ptr} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param basis_add Basis of one element in PySCF internal format: a list of shells, each \code{list(l, c(exponent, coefficients...), ...)} (e.g. \code{mol$`_basis`$H} or the result of \code{\link{gto_load}}). The result is \code{list(bas, env)}: one 8-integer \code{_bas} row per shell (atom, l, number of primitives, number of contractions, kappa, exponent pointer, coefficient pointer, 0) and the exponents and normalized coefficients. [Reconstructed based on pyscf source code, tested to work.]
#' @param atom_id Integer. 0-based index of the atom the shells belong to (first column of the returned \code{_bas} rows). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param ptr Integer. 0-based position in the full \code{_env} vector where the first exponent will be stored; the exponent and coefficient pointers of the \code{_bas} rows are offset by it. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.make_bas_env} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert Mole$basis to the argument bas for libcint integrals
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$make_bas_env} for direct access to the Python object.
#' @noMd
#' @export
gto_make_bas_env <- function(basis_add, atom_id = 0L, ptr = 0L) {
  .pyscf_call("pyscf.gto", "make_bas_env", .supplied_args(),
              int_args = c("atom_id", "ptr"))
}

#' Generate the input arguments _ecpbas for ECP integrals (\code{pyscf.gto.make_ecp_env})
#'
#' Generate the input arguments _ecpbas for ECP integrals R interface to the Python object \code{pyscf.gto.make_ecp_env}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.make_ecp_env} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atm_ Integer matrix \code{_atm} of the molecule (\code{mol$`_atm`}). A modified copy is returned in which each atom with an ECP has its charge reduced by the ECP core electrons and its nuclear model set to 4 (ECP). The result is \code{list(atm, ecpbas, env)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ecp ECPs in PySCF internal format: a named list per element symbol (or atom label) of \code{list(number of core electrons, channels)}, as in \code{mol$`_ecp`} or from \code{\link{gto_format_ecp}}. Atoms of \code{mol} without an entry are unchanged; an empty list gives an empty \code{ecpbas} and returns \code{pre_env} unchanged. [Reconstructed based on pyscf source code, tested to work.]
#' @param pre_env Numeric vector of existing \code{_env} data (e.g. \code{mol$`_env`}; length > 1). The ECP exponents and coefficients are appended to it, and the pointers in the returned \code{ecpbas} are 0-based positions after it. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.make_ecp_env} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate the input arguments _ecpbas for ECP integrals
#'
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$make_ecp_env} for direct access to the Python object.
#' @noMd
#' @export
gto_make_ecp_env <- function(mol, atm_, ecp, pre_env = NULL) {
  args <- .supplied_args()
  names(args)[names(args) == "atm_"] <- "_atm"
  .pyscf_call("pyscf.gto", "make_ecp_env", args)
}

#' Generate the input arguments for libcint library based on internal format Mole$`_atom`... (\code{pyscf.gto.make_env})
#'
#' Generate the input arguments for \code{libcint} library based on internal format \code{Mole$`_atom`} and \code{Mole$`_basis`} R interface to the Python object \code{pyscf.gto.make_env}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.make_env} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param atoms List of atoms in PySCF internal format, one \code{list(symbol, c(x, y, z))} per atom with coordinates in Bohr (e.g. \code{mol$`_atom`}). The result is \code{list(atm, bas, env)}, the libcint arrays \code{_atm}, \code{_bas}, \code{_env}. [Reconstructed based on pyscf source code, tested to work.]
#' @param basis Named list mapping element symbols (or atom labels) to basis sets in PySCF internal format (e.g. \code{mol$`_basis`}); one \code{_bas} row per shell of each atom. Atoms without an entry get no shells (a warning is printed). [Reconstructed based on pyscf source code, tested to work.]
#' @param pre_env Numeric vector placed at the start of \code{env} (e.g. the 20 reserved slots, \code{mol$`_env`[1:20]}); all pointers in \code{atm} and \code{bas} are 0-based positions offset by its length. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @param nucmod Nuclear charge model: \code{NULL} or \code{0L} (point nuclei), \code{1L} or a string starting with \code{"G"} (Gaussian nuclei for all atoms), or a named list mapping element symbols to such values (other atoms keep point nuclei). Use integers: a non-integer number gives an error. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @param nucprop Named list mapping element symbols (or atom labels) to lists of nuclear properties, e.g. \code{list(H = list(mass = 2.014))}; used for the Gaussian nuclear model (the mass changes zeta). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list()}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.make_env} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Generate the input arguments for libcint library based on internal
#' format Mole$`_atom` and Mole$`_basis`
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$make_env} for direct access to the Python object.
#' @noMd
#' @export
gto_make_env <- function(atoms, basis, pre_env = NULL, nucmod = NULL,
                         nucprop = NULL) {
  .pyscf_call("pyscf.gto", "make_env", .supplied_args())
}

#' Returns the exponent, normalization factor and angular momentum of the most diffuse... (\code{pyscf.gto.most_diffuse_pgto})
#'
#' Returns the exponent, normalization factor and angular momentum of the most diffuse primitive GTO R interface to the Python object \code{pyscf.gto.most_diffuse_pgto}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.most_diffuse_pgto} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.most_diffuse_pgto} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Returns the exponent, normalization factor and angular momentum of the most
#' diffuse primitive GTO
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$most_diffuse_pgto} for direct access to the Python object.
#' @noMd
#' @export
gto_most_diffuse_pgto <- function(mol) {
  .pyscf_call("pyscf.gto", "most_diffuse_pgto", .supplied_args())
}

#' Total number of contracted spinor GTOs for the given Mole object (\code{pyscf.gto.nao_2c})
#'
#' Total number of contracted spinor GTOs for the given \code{Mole} object R interface to the Python object \code{pyscf.gto.nao_2c}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.nao_2c} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.nao_2c} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Total number of contracted spinor GTOs for the given Mole object
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$nao_2c} for direct access to the Python object.
#' @noMd
#' @export
gto_nao_2c <- function(mol) {
  .pyscf_call("pyscf.gto", "nao_2c", .supplied_args())
}

#' Lower and upper boundary of contracted spinor basis functions associated with the... (\code{pyscf.gto.nao_2c_range})
#'
#' Lower and upper boundary of contracted spinor basis functions associated with the given shell range R interface to the Python object \code{pyscf.gto.nao_2c_range}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.nao_2c_range} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{bas_id0}, \code{bas_id1} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param bas_id0 int. start shell id, 0-based
#' @param bas_id1 int. stop shell id, 0-based
#' @return tuple of start basis function id and the stop function id
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.nao_2c_range} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Lower and upper boundary of contracted spinor basis functions associated
#' with the given shell range
#'
#' Args:
#'     mol :
#'         Mole object
#'     bas_id0 : int
#'         start shell id, 0-based
#'     bas_id1 : int
#'         stop shell id, 0-based
#'
#' Returns:
#'     tuple of start basis function id and the stop function id
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; C 0 0 1", basis = "6-31g")
#' > gto_nao_2c_range(mol, 2L, 4L)
#' (4, 12)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$nao_2c_range} for direct access to the Python object.
#' @noMd
#' @export
gto_nao_2c_range <- function(mol, bas_id0, bas_id1) {
  .pyscf_call("pyscf.gto", "nao_2c_range", .supplied_args(),
              int_args = c("bas_id0", "bas_id1"))
}

#' Total number of contracted cartesian GTOs for the given Mole object (\code{pyscf.gto.nao_cart})
#'
#' Total number of contracted cartesian GTOs for the given \code{Mole} object R interface to the Python object \code{pyscf.gto.nao_cart}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.nao_cart} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.nao_cart} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Total number of contracted cartesian GTOs for the given Mole object
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$nao_cart} for direct access to the Python object.
#' @noMd
#' @export
gto_nao_cart <- function(mol) {
  .pyscf_call("pyscf.gto", "nao_cart", .supplied_args())
}

#' Total number of contracted GTOs for the given Mole object (\code{pyscf.gto.nao_nr})
#'
#' Total number of contracted GTOs for the given \code{Mole} object R interface to the Python object \code{pyscf.gto.nao_nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.nao_nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param cart Logical. \code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \code{NULL} uses \code{mol$cart}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.nao_nr} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Total number of contracted GTOs for the given Mole object
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$nao_nr} for direct access to the Python object.
#' @noMd
#' @export
gto_nao_nr <- function(mol, cart = NULL) {
  .pyscf_call("pyscf.gto", "nao_nr", .supplied_args())
}

#' Lower and upper boundary of contracted spherical basis functions associated with the... (\code{pyscf.gto.nao_nr_range})
#'
#' Lower and upper boundary of contracted spherical basis functions associated with the given shell range R interface to the Python object \code{pyscf.gto.nao_nr_range}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.nao_nr_range} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{bas_id0}, \code{bas_id1} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param bas_id0 int. start shell id
#' @param bas_id1 int. stop shell id
#' @return tuple of start basis function id and the stop function id
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.nao_nr_range} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Lower and upper boundary of contracted spherical basis functions associated
#' with the given shell range
#'
#' Args:
#'     mol :
#'         Mole object
#'     bas_id0 : int
#'         start shell id
#'     bas_id1 : int
#'         stop shell id
#'
#' Returns:
#'     tuple of start basis function id and the stop function id
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "O 0 0 0; C 0 0 1", basis = "6-31g")
#' > gto_nao_nr_range(mol, 2L, 4L)
#' (2, 6)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$nao_nr_range} for direct access to the Python object.
#' @noMd
#' @export
gto_nao_nr_range <- function(mol, bas_id0, bas_id1) {
  .pyscf_call("pyscf.gto", "nao_nr_range", .supplied_args(),
              int_args = c("bas_id0", "bas_id1"))
}

#' Total number of primitive spherical GTOs for the given Mole object (\code{pyscf.gto.npgto_nr})
#'
#' Total number of primitive spherical GTOs for the given \code{Mole} object R interface to the Python object \code{pyscf.gto.npgto_nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.npgto_nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param cart Logical. \code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \code{NULL} uses \code{mol$cart}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.npgto_nr} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Total number of primitive spherical GTOs for the given Mole object
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$npgto_nr} for direct access to the Python object.
#' @noMd
#' @export
gto_npgto_nr <- function(mol, cart = NULL) {
  .pyscf_call("pyscf.gto", "npgto_nr", .supplied_args())
}

#' 2-component AO offset for each atom (\code{pyscf.gto.offset_2c_by_atom})
#'
#' 2-component AO offset for each atom.  Return a list, each item of the list gives (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id) R interface to the Python object \code{pyscf.gto.offset_2c_by_atom}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.offset_2c_by_atom} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.offset_2c_by_atom} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' 2-component AO offset for each atom.  Return a list, each item
#' of the list gives (start-shell-id, stop-shell-id, start-AO-id, stop-AO-id)
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$offset_2c_by_atom} for direct access to the Python object.
#' @noMd
#' @export
gto_offset_2c_by_atom <- function(mol) {
  .pyscf_call("pyscf.gto", "offset_2c_by_atom", .supplied_args())
}

#' Pack the input args of Mole to a dict (\code{pyscf.gto.pack})
#'
#' Pack the input args of \code{Mole} to a dict. R interface to the Python object \code{pyscf.gto.pack}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.pack} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.pack} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Pack the input args of Mole to a dict.
#'
#' Note this function only pack the input arguments (not the entire Mole
#' class).  Modifications to mol$`_atm`, mol$`_bas`, mol$`_env` are not tracked.
#' Use dumps to serialize the entire Mole object.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$pack} for direct access to the Python object.
#' @noMd
#' @export
gto_pack <- function(mol) {
  .pyscf_call("pyscf.gto", "pack", .supplied_args())
}

#' Parse the basis text which is in NWChem format (\code{pyscf.gto.parse})
#'
#' Parse the basis text which is in NWChem format. Return an internal basis format which can be assigned to attribute \code{Mole$basis} Empty lines, or the lines started with #, or the lines of "BASIS SET" and "END" will be ignored are ignored. R interface to the Python object \code{pyscf.gto.parse}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.parse} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param string A string in NWChem basis format. Empty links and the lines of
#' @param symb Character. Element symbol that selects one block of a basis text made of several blocks separated by lines \code{"END"} or \code{"#BASIS SET..."} (as in NWChem basis files): the block whose first line starts with this symbol is parsed, and an error is raised if there is none. Without such separators the whole text is one block. \code{NULL} parses all shells of the text as one basis. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param optimize Optimize basis contraction.  Convert the segment contracted. basis to the general contracted basis. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.parse} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Parse the basis text which is in NWChem format. Return an internal
#' basis format which can be assigned to attribute Mole$basis
#' Empty lines, or the lines started with #, or the lines of "BASIS SET" and
#' "END" will be ignored are ignored.
#'
#' Args:
#'     string : A string in NWChem basis format. Empty links and the lines of
#'     "BASIS SET" and "END" will be ignored
#'
#' Kwargs:
#'     optimize : Optimize basis contraction.  Convert the segment contracted
#'         basis to the general contracted basis.
#'
#' Examples:
#'
#' > mol <- gto_Mole()
#' > mol$basis <- list(O = gto_parse("
#' + #BASIS SET: (6s,3p) -> [2s,1p]
#' + C    S
#' +      71.6168370              0.15432897
#' +      13.0450960              0.53532814
#' +       3.5305122              0.44463454
#' + C    SP
#' +       2.9412494             -0.09996723             0.15591627
#' +       0.6834831              0.39951283             0.60768372
#' +       0.2222899              0.70011547             0.39195739
#' + "))
#'
#' > gto_parse("
#' + He    S
#' +      13.6267000              0.1752300
#' +       1.9993500              0.8934830
#' +       0.3829930              0.0000000
#' + He    S
#' +      13.6267000              0.0000000
#' +       1.9993500              0.0000000
#' +       0.3829930              1.0000000
#' + ", optimize = TRUE)
#' [[0, [13.6267, 0.17523, 0.0], [1.99935, 0.893483, 0.0], [0.382993, 0.0, 1.0]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$parse} for direct access to the Python object.
#' @noMd
#' @export
gto_parse <- function(string, symb = NULL, optimize = FALSE) {
  .pyscf_call("pyscf.gto", "parse", .supplied_args())
}

#' Parse ECP text which is in NWChem format (\code{pyscf.gto.parse_ecp})
#'
#' Parse ECP text which is in NWChem format. Return an internal basis format which can be assigned to attribute \code{Mole$ecp} Empty lines, or the lines started with #, or the lines of "BASIS SET" and "END" will be ignored are ignored. R interface to the Python object \code{pyscf.gto.parse_ecp}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.parse_ecp} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param string Character. ECP text in NWChem format (lines \code{symbol nelec n}, \code{symbol ul}, \code{symbol S}, ... followed by lines of r-power, exponent and coefficient); lines starting with \code{END} or \code{ECP} and text after \code{#} are ignored. The result is the ECP in PySCF format, \code{list(number of core electrons, channels)}, usable in the \code{ecp} argument of \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param symb Character. Element symbol whose ECP block is taken from a text that contains several elements; an error is raised if it is not found. \code{NULL} parses the whole text as one ECP. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.parse_ecp} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Parse ECP text which is in NWChem format. Return an internal
#' basis format which can be assigned to attribute Mole$ecp
#' Empty lines, or the lines started with #, or the lines of "BASIS SET" and
#' "END" will be ignored are ignored.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$parse_ecp} for direct access to the Python object.
#' @noMd
#' @export
gto_parse_ecp <- function(string, symb = NULL) {
  .pyscf_call("pyscf.gto", "parse_ecp", .supplied_args())
}

#' Check whether two molecules use the same basis sets (\code{pyscf.gto.same_basis_set})
#'
#' Check whether two molecules use the same basis sets. The two molecules can have different geometry. R interface to the Python object \code{pyscf.gto.same_basis_set}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.same_basis_set} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 The first molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 The second molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.same_basis_set} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Check whether two molecules use the same basis sets.
#' The two molecules can have different geometry.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$same_basis_set} for direct access to the Python object.
#' @noMd
#' @export
gto_same_basis_set <- function(mol1, mol2) {
  .pyscf_call("pyscf.gto", "same_basis_set", .supplied_args())
}

#' Compare the two molecules whether they have the same structure (\code{pyscf.gto.same_mol})
#'
#' Compare the two molecules whether they have the same structure. R interface to the Python object \code{pyscf.gto.same_mol}.
#' The same Python object is also available as \code{is_same_mol} (R: \code{gto_is_same_mol}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.same_mol} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol1 The first molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mol2 The second molecule: A PySCF \code{Mole} object (molecule with atoms and basis set), e.g. from \code{\link{gto_M}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param tol float. In Bohr. PySCF default: \code{1e-05}.
#' @param cmp_basis bool. Whether to compare basis functions for the two molecules. PySCF default: \code{TRUE}.
#' @param ignore_chiral Logical. If \code{TRUE}, a molecule and its mirror image (enantiomers) are also reported as the same; if \code{FALSE} they are different. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.same_mol} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Compare the two molecules whether they have the same structure.
#'
#' Kwargs:
#'     tol : float
#'         In Bohr
#'     cmp_basis : bool
#'         Whether to compare basis functions for the two molecules
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$same_mol} for direct access to the Python object.
#' @noMd
#' @export
gto_same_mol <- function(mol1, mol2, tol = 1e-05, cmp_basis = TRUE,
                         ignore_chiral = FALSE) {
  .pyscf_call("pyscf.gto", "same_mol", .supplied_args())
}

#' @rdname gto_same_mol
#' @export
gto_is_same_mol <- function(mol1, mol2, tol = 1e-05, cmp_basis = TRUE,
                            ignore_chiral = FALSE) {
  .pyscf_call("pyscf.gto", "is_same_mol", .supplied_args())
}

#' Find the index of the AO basis function based on the given ao_label (\code{pyscf.gto.search_ao_label})
#'
#' Find the index of the AO basis function based on the given ao_label R interface to the Python object \code{pyscf.gto.search_ao_label}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.search_ao_label} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param label AO label pattern: a character string (regular expression matched against the formatted labels of \code{\link{gto_ao_labels}}, e.g. \code{"O 2p"} or \code{"H.*s"}), a character vector of such patterns (an AO matching any of them is selected), or an R function that takes a label and returns \code{TRUE}/\code{FALSE}. The result holds the 0-based indices of the matching AOs. [Reconstructed based on pyscf source code, tested to work.]
#' @return A list of index for the AOs that matches the given ao_label RE pattern
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.search_ao_label} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Find the index of the AO basis function based on the given ao_label
#'
#' Args:
#'     ao_label : string or a list of strings
#'         The regular expression pattern to match the orbital labels
#'         returned by mol$ao_labels()
#'
#' Returns:
#'     A list of index for the AOs that matches the given ao_label RE pattern
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "ccpvtz")
#' > mol$search_ao_label("Cl.*p")
#' [19 20 21 22 23 24 25 26 27 28 29 30]
#' > mol$search_ao_label("Cl 2p")
#' [19 20 21]
#' > mol$search_ao_label(c("Cl.*d", "Cl 4p"))
#' [25 26 27 31 32 33 34 35 36 37 38 39 40]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$search_ao_label} for direct access to the Python object.
#' @noMd
#' @export
gto_search_ao_label <- function(mol, label) {
  .pyscf_call("pyscf.gto", "search_ao_label", .supplied_args())
}

#' Search the first basis function id (**not** the shell id) which matches the given... (\code{pyscf.gto.search_ao_nr})
#'
#' Search the first basis function id (**not** the shell id) which matches the given atom-id, angular momentum magnetic angular momentum, principal shell. R interface to the Python object \code{pyscf.gto.search_ao_nr}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.search_ao_nr} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{atm_id}, \code{l}, \code{m}, \code{atmshell} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atm_id int. atom id, 0-based
#' @param l int. angular momentum
#' @param m int. magnetic angular momentum
#' @param atmshell int. principal quantum number
#' @return basis function id, 0-based.  If not found, return NULL
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.search_ao_nr} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Search the first basis function id (**not** the shell id) which matches
#' the given atom-id, angular momentum magnetic angular momentum, principal shell.
#'
#' Args:
#'     atm_id : int
#'         atom id, 0-based
#'     l : int
#'         angular momentum
#'     m : int
#'         magnetic angular momentum
#'     atmshell : int
#'         principal quantum number
#'
#' Returns:
#'     basis function id, 0-based.  If not found, return NULL
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
#' > mol$search_ao_nr(1L, 1L, -1L, 3L)  # Cl 3px
#' 7
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$search_ao_nr} for direct access to the Python object.
#' @noMd
#' @export
gto_search_ao_nr <- function(mol, atm_id, l, m, atmshell) {
  .pyscf_call("pyscf.gto", "search_ao_nr", .supplied_args(),
              int_args = c("atm_id", "l", "m", "atmshell"))
}

#' Index of a spinor AO from atom, l, j, m and shell (\code{pyscf.gto.search_ao_r})
#'
#' Placeholder for searching the index of a relativistic (spinor) AO; in PySCF 2.15.0 it is not implemented and always raises an error (\code{RuntimeError: TODO}). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.gto.search_ao_r}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.gto.search_ao_r}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{atm_id}, \code{l}, \code{atmshell} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atm_id Integer. Atom index (0-based). Not used: the function is not implemented in PySCF 2.15.0. [Reconstructed based on pyscf source code, tested to work.]
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @param j Total angular momentum quantum number j of the spinor. Not used: the function is not implemented in PySCF 2.15.0. [Reconstructed based on pyscf source code, tested to work.]
#' @param m Magnetic quantum number of the spinor. Not used: the function is not implemented in PySCF 2.15.0. [Reconstructed based on pyscf source code, tested to work.]
#' @param atmshell Integer. Principal quantum number of the shell (as in \code{mol$search_ao_nr()}). Not used: the function is not implemented in PySCF 2.15.0. [Taken from pyscf help prose]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$search_ao_r} for direct access to the Python object.
#' @noMd
#' @export
gto_search_ao_r <- function(mol, atm_id, l, j, m, atmshell) {
  .pyscf_call("pyscf.gto", "search_ao_r", .supplied_args(),
              int_args = c("atm_id", "l", "atmshell"))
}

#' Search the first basis/shell id (**not** the basis function id) which matches the... (\code{pyscf.gto.search_shell_id})
#'
#' Search the first basis/shell id (**not** the basis function id) which matches the given atom-id and angular momentum R interface to the Python object \code{pyscf.gto.search_shell_id}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.search_shell_id} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{atm_id}, \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atm_id int. atom id, 0-based
#' @param l int. angular momentum
#' @return basis id, 0-based.  If not found, return NULL
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.search_shell_id} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Search the first basis/shell id (**not** the basis function id) which
#' matches the given atom-id and angular momentum
#'
#' Args:
#'     atm_id : int
#'         atom id, 0-based
#'     l : int
#'         angular momentum
#'
#' Returns:
#'     basis id, 0-based.  If not found, return NULL
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
#' > mol$search_shell_id(1L, 1L)  # Cl p shell
#' 4
#' > mol$search_shell_id(1L, 2L)  # Cl d shell
#' None
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$search_shell_id} for direct access to the Python object.
#' @noMd
#' @export
gto_search_shell_id <- function(mol, atm_id, l) {
  .pyscf_call("pyscf.gto", "search_shell_id", .supplied_args(),
              int_args = c("atm_id", "l"))
}

#' Real spherical to spinor transformation matrix for kappa (\code{pyscf.gto.sph2spinor_kappa})
#'
#' Real spherical to spinor transformation matrix for kappa R interface to the Python object \code{pyscf.gto.sph2spinor_kappa}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.sph2spinor_kappa} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{kappa}, \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param kappa Integer. Relativistic quantum number kappa of the spinor shell: 0 for both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2 only, a positive value for j = l - 1/2 only. [Reconstructed based on pyscf source code, tested to work.]
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.sph2spinor_kappa} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Real spherical to spinor transformation matrix for kappa
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$sph2spinor_kappa} for direct access to the Python object.
#' @noMd
#' @export
gto_sph2spinor_kappa <- function(kappa, l = NULL) {
  .pyscf_call("pyscf.gto", "sph2spinor_kappa", .supplied_args(),
              int_args = c("kappa", "l"))
}

#' Real spherical to spinor transformation matrix for angular moment l (\code{pyscf.gto.sph2spinor_l})
#'
#' Real spherical to spinor transformation matrix for angular moment l R interface to the Python object \code{pyscf.gto.sph2spinor_l}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.sph2spinor_l} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{l} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param l Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.sph2spinor_l} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Real spherical to spinor transformation matrix for angular moment l
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$sph2spinor_l} for direct access to the Python object.
#' @noMd
#' @export
gto_sph2spinor_l <- function(l) {
  .pyscf_call("pyscf.gto", "sph2spinor_l", .supplied_args(),
              int_args = c("l"))
}

#' Labels for spherical GTO functions (\code{pyscf.gto.sph_labels})
#'
#' Labels for spherical GTO functions R interface to the Python object \code{pyscf.gto.sph_labels}.
#' The same Python object is also available as \code{spheric_labels}, \code{spherical_labels} (R: \code{gto_spheric_labels}, \code{gto_spherical_labels}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.sph_labels} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param fmt str or bool. PySCF default: \code{TRUE}.
#' @param base Integer added to the 0-based atom index in each label: \code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \code{1L} gives 1-based numbers. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return List of [(atom-id, symbol-str, nl-str, str-of-real-spherical-notation] or formatted strings based on the argument "fmt"
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.sph_labels} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Labels for spherical GTO functions
#'
#' Kwargs:
#'     fmt : str or bool
#'     if fmt is boolean, it controls whether to format the labels and the
#'     default format is "\%d\%3s \%s\%-4s".  if fmt is string, the string will
#'     be used as the print format.
#'
#' Returns:
#'     List of [(atom-id, symbol-str, nl-str, str-of-real-spherical-notation]
#'     or formatted strings based on the argument "fmt"
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 0 0; Cl 0 0 1", basis = "sto-3g")
#' > gto_sph_labels(mol)
#' [(0, 'H', '1s', ''), (1, 'Cl', '1s', ''), (1, 'Cl', '2s', ''), (1, 'Cl', '3s', ''),
#'  (1, 'Cl', '2p', 'x'), (1, 'Cl', '2p', 'y'), (1, 'Cl', '2p', 'z'), (1, 'Cl', '3p', 'x'),
#'  (1, 'Cl', '3p', 'y'), (1, 'Cl', '3p', 'z')]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$sph_labels} for direct access to the Python object.
#' @noMd
#' @export
gto_sph_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "sph_labels", .supplied_args(),
              int_args = c("base"))
}

#' @rdname gto_sph_labels
#' @export
gto_spheric_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "spheric_labels", .supplied_args(),
              int_args = c("base"))
}

#' @rdname gto_sph_labels
#' @export
gto_spherical_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "spherical_labels", .supplied_args(),
              int_args = c("base"))
}

#' Labels of spinor GTO functions (\code{pyscf.gto.spinor_labels})
#'
#' Labels of spinor GTO functions R interface to the Python object \code{pyscf.gto.spinor_labels}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.spinor_labels} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{base} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param fmt \code{TRUE}: character vector of formatted labels such as \code{"0 H 1s1/2,-1/2"}; a character string: a \code{sprintf}-style format applied to the four fields of each label (atom index, atom symbol, shell such as \code{"2p3/2"}, and m_j such as \code{"-3/2"}), e.g. \code{"\%d \%s \%s \%s"}; \code{FALSE}: a list with these four fields for each spinor. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{TRUE}.
#' @param base Integer added to the 0-based atom index in each label: \code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \code{1L} gives 1-based numbers. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.spinor_labels} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Labels of spinor GTO functions
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$spinor_labels} for direct access to the Python object.
#' @noMd
#' @export
gto_spinor_labels <- function(mol, fmt = TRUE, base = 0L) {
  .pyscf_call("pyscf.gto", "spinor_labels", .supplied_args(),
              int_args = c("base"))
}

#' The index to map the spinor functions and its time reversal counterpart (\code{pyscf.gto.time_reversal_map})
#'
#' The index to map the spinor functions and its time reversal counterpart. The returned indices have positive or negative values.  For the i-th basis function, if the returned j = idx[i] < 0, it means \code{T|i\\rangle = -|j\\rangle}, otherwise \code{T|i\\rangle = |j\\rangle} R interface to the Python object \code{pyscf.gto.time_reversal_map}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.time_reversal_map} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.time_reversal_map} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The index to map the spinor functions and its time reversal counterpart.
#' The returned indices have positive or negative values.  For the i-th basis function,
#' if the returned j = idx[i] < 0, it means T|i\\rangle = -|j\\rangle,
#' otherwise T|i\\rangle = |j\\rangle
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$time_reversal_map} for direct access to the Python object.
#' @noMd
#' @export
gto_time_reversal_map <- function(mol) {
  .pyscf_call("pyscf.gto", "time_reversal_map", .supplied_args())
}

#' Decontract the basis of a Mole or a Cell (\code{pyscf.gto.to_uncontracted_cartesian_basis})
#'
#' Decontract the basis of a Mole or a Cell.  Returns a Mole (Cell) object with uncontracted Cartesian basis and a list of coefficients that transform the uncontracted basis to the original basis. Each element in the coefficients list corresponds to one shell of the original Mole (Cell). R interface to the Python object \code{pyscf.gto.to_uncontracted_cartesian_basis}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.to_uncontracted_cartesian_basis} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.to_uncontracted_cartesian_basis} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Decontract the basis of a Mole or a Cell.  Returns a Mole (Cell) object
#' with uncontracted Cartesian basis and a list of coefficients that
#' transform the uncontracted basis to the original basis. Each element in
#' the coefficients list corresponds to one shell of the original Mole (Cell).
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "Ne", basis = "ccpvdz")
#' > res <- mol$to_uncontracted_cartesian_basis()
#' > pmol <- res[[1]]
#' > ctr_coeff <- res[[2]]
#' > c <- as.matrix(Matrix::bdiag(ctr_coeff))
#' > s <- t(c) \%*\% pmol$intor("int1e_ovlp") \%*\% c
#' > max(abs(s - mol$intor("int1e_ovlp")))
#' 0.0
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$to_uncontracted_cartesian_basis} for direct access to the Python object.
#' @noMd
#' @export
gto_to_uncontracted_cartesian_basis <- function(mol) {
  .pyscf_call("pyscf.gto", "to_uncontracted_cartesian_basis", .supplied_args())
}

#' Write molecular geometry to a file of the required format (\code{pyscf.gto.tofile})
#'
#' Write molecular geometry to a file of the required format. R interface to the Python object \code{pyscf.gto.tofile}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.tofile} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param filename Character. Path of the file to write (overwritten if it exists). The geometry string (in Angstrom) plus a final newline is written and also returned; its extension selects the format when \code{format} is \code{NULL}. [Reconstructed based on pyscf source code, tested to work.]
#' @param format Character: \code{"raw"} (one line \code{symbol x y z} per atom), \code{"xyz"} (XYZ format: atom count, title line, then the raw lines) or \code{"zmat"} (Z-matrix); coordinates in Angstrom. \code{NULL} takes the format from the file extension; an unsupported format or extension gives an error. [Taken from pyscf help prose]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.tofile} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Write molecular geometry to a file of the required format.
#'
#' Supported output formats:
#'     | raw: Each line is  <symbol> <x> <y> <z>
#'     | xyz: XYZ cartesian coordinates format
#'     | zmat: Z-matrix format
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$tofile} for direct access to the Python object.
#' @noMd
#' @export
gto_tofile <- function(mol, filename, format = NULL) {
  .pyscf_call("pyscf.gto", "tofile", .supplied_args())
}

#' Convert molecular geometry to a string of the required format (\code{pyscf.gto.tostring})
#'
#' Convert molecular geometry to a string of the required format. R interface to the Python object \code{pyscf.gto.tostring}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.tostring} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param format Character, case-insensitive: \code{"raw"} (one line \code{symbol x y z} per atom), \code{"xyz"} (XYZ format: atom count, title line, then the raw lines) or \code{"zmat"} (Z-matrix); coordinates in Angstrom. Other values give an error. [Taken from pyscf help prose]. PySCF default: \code{"raw"}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.tostring} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convert molecular geometry to a string of the required format.
#'
#' Supported output formats:
#'     | raw: Each line is  <symbol> <x> <y> <z>
#'     | xyz: XYZ cartesian coordinates format
#'     | zmat: Z-matrix format
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$tostring} for direct access to the Python object.
#' @noMd
#' @export
gto_tostring <- function(mol, format = "raw") {
  .pyscf_call("pyscf.gto", "tostring", .supplied_args())
}

#' Total number of electrons for the given molecule (\code{pyscf.gto.tot_electrons})
#'
#' Total number of electrons for the given molecule R interface to the Python object \code{pyscf.gto.tot_electrons}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.tot_electrons} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @return electron number in integer
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.tot_electrons} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Total number of electrons for the given molecule
#'
#' Returns:
#'     electron number in integer
#'
#' Examples:
#'
#' > mol <- gto_M(atom = "H 0 1 0; C 0 0 1", charge = 1L)
#' > mol$tot_electrons()
#' 6
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$tot_electrons} for direct access to the Python object.
#' @noMd
#' @export
gto_tot_electrons <- function(mol) {
  .pyscf_call("pyscf.gto", "tot_electrons", .supplied_args())
}

#' Uncontract internal format _basis (\code{pyscf.gto.uncontracted_basis})
#'
#' Uncontract internal format _basis R interface to the Python object \code{pyscf.gto.uncontracted_basis}.
#' The same Python object is also available as \code{uncontract} (R: \code{gto_uncontract}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.uncontracted_basis} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param basis_ A basis set in PySCF's internal format (a list of shells), e.g. \code{mol$`_basis`[["He"]]} or from \code{\link{gto_load}}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.uncontracted_basis} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Uncontract internal format _basis
#'
#' Examples:
#'
#' > gto_uncontract(gto_load("sto3g", "He"))
#' [[0, [6.36242139, 1]], [0, [1.158923, 1]], [0, [0.31364979, 1]]]
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$uncontracted_basis} for direct access to the Python object.
#' @noMd
#' @export
gto_uncontracted_basis <- function(basis_) {
  args <- .supplied_args()
  names(args)[names(args) == "basis_"] <- "_basis"
  .pyscf_call("pyscf.gto", "uncontracted_basis", args)
}

#' @rdname gto_uncontracted_basis
#' @export
gto_uncontract <- function(basis_) {
  args <- .supplied_args()
  names(args)[names(args) == "basis_"] <- "_basis"
  .pyscf_call("pyscf.gto", "uncontract", args)
}

#' Unpack a dict which is packed by pack, to generate the input arguments for Mole object (\code{pyscf.gto.unpack})
#'
#' Unpack a dict which is packed by \code{pack}, to generate the input arguments for \code{Mole} object. R interface to the Python object \code{pyscf.gto.unpack}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.gto.unpack} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param moldic A named list of \code{Mole} attributes, as produced by \code{mol$pack()}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.gto.unpack} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unpack a dict which is packed by pack, to generate the input
#' arguments for Mole object.
#' }
#' @seealso \code{\link{gto}} for an overview of all \code{gto} wrappers; \code{gto$unpack} for direct access to the Python object.
#' @noMd
#' @export
gto_unpack <- function(moldic) {
  .pyscf_call("pyscf.gto", "unpack", .supplied_args())
}
