"""Tested R help texts for arguments that PySCF 2.15.0 does not document
(group: gto / symm; R package RPySCF).

TEXTS[python path][arg]: Rd text (roxygen @noMd), reconstructed from the PySCF
    2.15.0 source (or PySCF help prose, see BASIS) and checked by the R test in
    TESTS[python path][arg] (all tests pass; combined script args_tests_gto.R).
UNTESTED[python path][arg]: (Rd text, reason) for claims that could not be tested.
BASIS[python path][arg]: "prose" (taken from PySCF help text) or "source"
    (reconstructed from the source code). Covers TEXTS and UNTESTED.
"""

TEXTS = {
    'pyscf.gto.M': {
        'ecp':
            'Effective core potentials (ECPs): one ECP name for all atoms (character, e.g. \\code{"lanl2dz"}; atoms without that ECP keep all electrons), or a named list mapping element symbols (or atom labels) to ECP names or to ECP data in PySCF format (e.g. from \\code{\\link{gto_parse_ecp}}). The core electrons are removed from the molecule. A GTH pseudopotential name (e.g. \\code{"gth-pade"}) is moved to \\code{pseudo} only when \\code{pseudo} is also given; otherwise it gives an error.',
        'pseudo':
            'GTH pseudopotentials: one name for all atoms (character, e.g. \\code{"gth-pade"}, used with a GTH basis such as \\code{"gth-szv"}), or a named list mapping element symbols to names or data. The nuclear charges become the valence charges. An ECP name given here (e.g. \\code{"lanl2dz"}) is moved to \\code{ecp}; defining the same element in both \\code{ecp} and \\code{pseudo} gives an error.',
        'symmetry_subgroup':
            'Character. Point group (an Abelian subgroup of the detected symmetry, e.g. \\code{"Cs"} or \\code{"C2v"}) to use when \\code{symmetry = TRUE}; it sets \\code{mol$groupname}. It is ignored when \\code{symmetry} is a group name or \\code{FALSE}. A group that is not such a subgroup gives an error.',
    },
    'pyscf.M': {
        'ecp':
            'Effective core potentials (ECPs): one ECP name for all atoms (character, e.g. \\code{"lanl2dz"}; atoms without that ECP keep all electrons), or a named list mapping element symbols (or atom labels) to ECP names or to ECP data in PySCF format (e.g. from \\code{\\link{gto_parse_ecp}}). The core electrons are removed from the molecule. A GTH pseudopotential name (e.g. \\code{"gth-pade"}) is moved to \\code{pseudo} only when \\code{pseudo} is also given; otherwise it gives an error.',
        'pseudo':
            'GTH pseudopotentials: one name for all atoms (character, e.g. \\code{"gth-pade"}, used with a GTH basis such as \\code{"gth-szv"}), or a named list mapping element symbols to names or data. The nuclear charges become the valence charges. An ECP name given here (e.g. \\code{"lanl2dz"}) is moved to \\code{ecp}; defining the same element in both \\code{ecp} and \\code{pseudo} gives an error.',
        'symmetry_subgroup':
            'Character. Point group (an Abelian subgroup of the detected symmetry, e.g. \\code{"Cs"} or \\code{"C2v"}) to use when \\code{symmetry = TRUE}; it sets \\code{mol$groupname}. It is ignored when \\code{symmetry} is a group name or \\code{FALSE}. A group that is not such a subgroup gives an error.',
    },
    'pyscf.gto.format_basis': {
        'sort_basis':
            'Logical. If \\code{TRUE}, the shells of each element are sorted by angular momentum (s shells first, then p, d, ...), as needed e.g. for basis decontraction; if \\code{FALSE} they keep their input order.',
    },
    'pyscf.gto.basis.load': {
        'optimize':
            'Logical. Applies to basis sets read from a file or from basis text (NWChem or CP2K format). If \\code{TRUE}, shells of the same angular momentum that are written as separate (segmented) contractions are merged into one generally contracted shell over their common primitive exponents; if \\code{FALSE} each contraction stays a separate shell (primitives with zero coefficient are dropped). The basis functions are the same.',
    },
    'pyscf.gto.load': {
        'optimize':
            'Logical. Applies to basis sets read from a file or from basis text (NWChem or CP2K format). If \\code{TRUE}, shells of the same angular momentum that are written as separate (segmented) contractions are merged into one generally contracted shell over their common primitive exponents; if \\code{FALSE} each contraction stays a separate shell (primitives with zero coefficient are dropped). The basis functions are the same.',
    },
    'pyscf.gto.inter_distance': {
        'coords':
            'Numeric matrix of Cartesian coordinates, one row (x, y, z) per point. \\code{NULL} uses the atom coordinates of \\code{mol} in Bohr (\\code{mol$atom_coords()}). The distances are in the unit of the coordinates.',
    },
    'pyscf.gto.ao_labels': {
        'base':
            'Integer added to the 0-based atom index in each label: \\code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \\code{1L} gives 1-based numbers.',
    },
    'pyscf.gto.cart_labels': {
        'base':
            'Integer added to the 0-based atom index in each label: \\code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \\code{1L} gives 1-based numbers.',
    },
    'pyscf.gto.sph_labels': {
        'base':
            'Integer added to the 0-based atom index in each label: \\code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \\code{1L} gives 1-based numbers.',
    },
    'pyscf.gto.spinor_labels': {
        'base':
            'Integer added to the 0-based atom index in each label: \\code{0L} gives 0-based atom numbers (as elsewhere in PySCF and RPySCF), \\code{1L} gives 1-based numbers.',
        'fmt':
            '\\code{TRUE}: character vector of formatted labels such as \\code{"0 H 1s1/2,-1/2"}; a character string: a \\code{sprintf}-style format applied to the four fields of each label (atom index, atom symbol, shell such as \\code{"2p3/2"}, and m_j such as \\code{"-3/2"}), e.g. \\code{"\\%d \\%s \\%s \\%s"}; \\code{FALSE}: a list with these four fields for each spinor.',
    },
    'pyscf.gto.ao_loc_nr': {
        'cart':
            'Logical. \\code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \\code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \\code{NULL} uses \\code{mol$cart}.',
    },
    'pyscf.gto.nao_nr': {
        'cart':
            'Logical. \\code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \\code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \\code{NULL} uses \\code{mol$cart}.',
    },
    'pyscf.gto.npgto_nr': {
        'cart':
            'Logical. \\code{TRUE} counts Cartesian GTOs (6 d, 10 f functions, ...), \\code{FALSE} spherical (real solid harmonic) GTOs (5 d, 7 f, ...); \\code{NULL} uses \\code{mol$cart}.',
    },
    'pyscf.gto.ao_rotation_matrix': {
        'orientation':
            'Numeric 3 x 3 rotation matrix. For the rotated molecule with atom coordinates \\code{mol$atom_coords() \\%*\\% orientation}, the returned matrix \\code{u} transforms AO-basis quantities of \\code{mol}: orbital coefficients become \\code{u \\%*\\% C} and the overlap matrix \\code{u \\%*\\% S \\%*\\% t(u)}. (For coordinates \\code{mol$atom_coords() \\%*\\% t(orientation)} use \\code{t(u) \\%*\\% C}.)',
    },
    'pyscf.gto.aoslice_by_atom': {
        'ao_loc':
            'Integer array of AO offsets of the shells (length \\code{mol$nbas + 1}), as returned by \\code{\\link{gto_ao_loc_nr}}; e.g. Cartesian offsets give the AO ranges in the Cartesian basis. A numeric vector (e.g. \\code{as.vector(gto_ao_loc_nr(mol))}) is sent to Python as an integer array. \\code{NULL} uses the offsets of \\code{mol} (spherical or Cartesian as \\code{mol$cart}).',
    },
    'pyscf.gto.atom_mass_list': {
        'mass_table':
            'Numeric vector of atomic masses (amu) indexed by nuclear charge: the value at R position Z + 1 (0-based PySCF index Z) is used for an atom with charge Z. It replaces the table of main-isotope (or, with \\code{isotope_avg = TRUE}, isotope-averaged) masses; masses given in \\code{mol$nucprop} still take precedence.',
    },
    'pyscf.gto.atom_types': {
        'atoms':
            'List of atoms in PySCF internal format, one \\code{list(symbol, c(x, y, z))} per atom, e.g. \\code{mol$`_atom`}. The atoms are grouped by their symbol or label; the result is a named list of 0-based atom indices per group (labels such as \\code{"H1"} form their own group unless \\code{basis} merges them).',
        'basis':
            'Named list mapping element symbols or atom labels to basis sets (e.g. \\code{mol$`_basis`} or \\code{list(H = "sto-3g", H1 = "sto-3g")}). If given, a labelled atom such as \\code{"H1"} is put in the group of its element when both have the same basis, and stays in its own group when the basis differs; unlabelled atoms are grouped by element symbol.',
        'magmom':
            'Numeric vector with one value per atom, each -1, 0 or 1 (spin direction of the atom). A group whose atoms have different values is split into subgroups named with the suffix \\code{"_d"} (-1), \\code{"_o"} (0) or \\code{"_u"} (1); a group with a single value keeps its name. Other values give an error.',
    },
    'pyscf.gto.cart2sph': {
        'c_tensor':
            'Numeric matrix with (l + 1)(l + 2)/2 columns, one per Cartesian component (in PySCF order, e.g. xx, xy, xz, yy, yz, zz for d). The result is \\code{c_tensor \\%*\\% gto_cart2sph(l)}, i.e. the rows are transformed to the real spherical basis. \\code{NULL} means the identity matrix (the plain transformation matrix).',
    },
    'pyscf.gto.classical_coulomb_energy': {
        'charges':
            'Numeric vector of point charges, one per atom (or per row of \\code{coords}). \\code{NULL} uses \\code{mol$atom_charges()} (nuclear charges, reduced by ECP core electrons). The result is the sum over pairs of q_i q_j / r_ij in Hartree (0 for a molecule with a single atom).',
        'coords':
            'Numeric matrix of positions in Bohr, one row (x, y, z) per charge. \\code{NULL} uses the atom coordinates \\code{mol$atom_coords()}.',
    },
    'pyscf.gto.classify_ecp_pseudo': {
        'ecp':
            'ECP input as for \\code{mol$ecp}: one name (character) or a named list mapping element symbols to ECP names or data. Entries that are GTH pseudopotential names (e.g. \\code{"gth-pade"}) are moved to the returned pseudopotential part (a single name becomes \\code{list(default = name)}). A moved entry does not replace an element that \\code{pp} already defines.',
        'pp':
            'Pseudopotential input as for \\code{mol$pseudo}: one name (character) or a named list mapping element symbols to names or data. Entries that are ECP names (e.g. \\code{"lanl2dz"}) are moved to the returned ECP part; a moved entry does not replace an element that \\code{ecp} already defines. The result is \\code{list(ecp, pp)}.',
    },
    'pyscf.gto.condense_to_shell': {
        'mat':
            'Numeric square matrix in the AO basis of \\code{mol} (\\code{mol$nao_nr()} rows and columns). It is split into blocks of shell pairs (AO ranges from \\code{\\link{gto_ao_loc_nr}}) and each block is reduced to one number by \\code{compressor}, giving a \\code{mol$nbas} x \\code{mol$nbas} matrix.',
    },
    'pyscf.gto.copy': {
        'deep':
            'Logical. \\code{TRUE} copies the integral arrays (\\code{_atm}, \\code{_bas}, \\code{_env}, \\code{_ecpbas}) and the atom, basis, ECP and pseudopotential data, so the copy is independent of \\code{mol}. \\code{FALSE} returns a new Mole object that shares these data with \\code{mol}.',
    },
    'pyscf.gto.dyall_nuc_mod': {
        'nuc_charge':
            'Integer nuclear charge Z (e.g. \\code{8L}; a non-integer value gives an error) of the nucleus with charge distribution rho(r) = Z N exp(-zeta r^2). It selects the mass of the most abundant isotope, from which the nuclear radius and zeta (in Bohr^-2) are computed, unless \\code{nucprop} gives a mass.',
        'nucprop':
            'Named list of nuclear properties; only the element \\code{mass} (in amu) is used, replacing the main-isotope mass in the nuclear radius, e.g. \\code{list(mass = 2.014)} for deuterium.',
    },
    'pyscf.gto.filatov_nuc_mod': {
        'nuc_charge':
            'Nuclear charge Z (a number) or element symbol (character, e.g. \\code{"O"}) of the nucleus with charge distribution rho(r) = Z N exp(-zeta r^2); zeta (in Bohr^-2) is computed from Z only.',
        'nucprop':
            'Named list of nuclear properties. It is not used by this model (accepted for a common interface with \\code{\\link{gto_dyall_nuc_mod}}); the result depends on \\code{nuc_charge} only.',
    },
    'pyscf.gto.expand_etb': {
        'alpha':
            'Numeric. Smallest exponent (Bohr^-2) of the even-tempered series: the exponents are alpha * beta^(i - 1) for i = 1, ..., n, returned from the largest to the smallest, each as an uncontracted shell.',
        'beta':
            'Numeric. Ratio between successive exponents of the even-tempered series (exponents alpha * beta^(i - 1), i = 1, ..., n); values greater than 1 give distinct, increasing exponents.',
    },
    'pyscf.gto.extract_pgto_params': {
        'op':
            'Character, \\code{"diffuse"} or \\code{"compact"}. For each shell, the exponent and coefficient of the primitive GTO that extends furthest in space (\\code{"diffuse"}, used to estimate real-space cutoffs) or that needs the highest plane-wave energy cutoff (\\code{"compact"}) is returned. Only the first 7 characters are compared (so \\code{"diffused"} is accepted); other values give an error.',
    },
    'pyscf.gto.fakemol_for_cgtf_charge': {
        'coord':
            'Numeric matrix with exactly one row (x, y, z): position of the Gaussian charge distribution, in Bohr. A plain vector is not accepted.',
    },
    'pyscf.gto.fromfile': {
        'filename':
            'Character. Path of the geometry file to read. Its extension selects the format when \\code{format} is \\code{NULL}. The result is the geometry as a character string that can be used as \\code{atom} in \\code{\\link{gto_M}}.',
        'format':
            'Character: \\code{"xyz"} (XYZ Cartesian coordinates: atom count, title line, then one line per atom), \\code{"zmat"} (Z-matrix), \\code{"sdf"}, or \\code{"raw"} (each line \\code{symbol x y z}). \\code{NULL} guesses it from the file extension (\\code{.xyz}, \\code{.zmat}, \\code{.sdf}); other extensions are read as \\code{"raw"}.',
    },
    'pyscf.gto.fromstring': {
        'string':
            'Character string with the molecular geometry in the given \\code{format}; for \\code{"xyz"} the first line is the number of atoms, the second a title, then one line \\code{symbol x y z} per atom. The result is a string usable as \\code{atom} in \\code{\\link{gto_M}}.',
        'format':
            'Character, case-insensitive: \\code{"xyz"} (XYZ Cartesian coordinates), \\code{"zmat"} (Z-matrix) or \\code{"raw"} (lines \\code{symbol x y z}; both returned unchanged), or \\code{"sdf"} (atom block of an MDL molfile). Other values give an error.',
    },
    'pyscf.gto.get_overlap_cond': {
        'shls_slice':
            'Integer vector \\code{c(ish0, ish1, jsh0, jsh1)}: 0-based start and end (exclusive) shell indices of the bra and ket ranges; only that block of shell pairs is computed. Note that the block values are stored row by row at the start of the returned \\code{mol$nbas} x \\code{mol$nbas} matrix (the other entries are 0), not at their shell positions.',
    },
    'pyscf.gto.getints': {
        'ao_loc':
            'Integer array of AO offsets of the shells (length \\code{nrow(bas) + 1}) matching the basis type of \\code{intor_name}, e.g. from \\code{\\link{gto_ao_loc_nr}}. A numeric vector (e.g. \\code{as.vector(gto_ao_loc_nr(mol))}) is sent to Python as an integer array. \\code{NULL} derives the offsets from \\code{bas} and the suffix of \\code{intor_name} (\\code{_sph}, \\code{_cart}, \\code{_spinor}).',
        'cintopt':
            'Precomputed libcint optimizer for \\code{intor_name} with these \\code{atm}, \\code{bas}, \\code{env} (a Python object made by \\code{make_cintopt(atm, bas, env, intor_name)} of the Python module \\code{pyscf.gto.moleintor}, e.g. via \\code{reticulate::import}). It only saves setup time in repeated calls; \\code{NULL} builds one for this call. The integrals do not depend on it.',
    },
    'pyscf.gto.make_atm_env': {
        'atom':
            "One atom in PySCF internal format, \\code{list(symbol, c(x, y, z))} with coordinates in Bohr (an element of \\code{mol$`_atom`}). The result is \\code{list(atm, env)}: the 6 integers of the atom's \\code{_atm} row (charge, coordinate pointer, nuclear model, zeta pointer, ...) and \\code{c(x, y, z, zeta)}.",
        'ptr':
            "Integer. 0-based position in the full \\code{_env} vector where this atom's coordinates will be stored; it becomes the coordinate pointer of the \\code{_atm} row, and \\code{ptr + 3} the zeta pointer.",
        'nuclear_model':
            'Nuclear charge model: \\code{1} (point nucleus, zeta = 0), \\code{2} (Gaussian nucleus with the zeta of \\code{\\link{gto_dyall_nuc_mod}}), or an R function \\code{function(nuc_charge, nucprop)} returning zeta (the model is then set to 2).',
        'nucprop':
            'Named list of nuclear properties passed to the zeta function of the Gaussian model, e.g. \\code{list(mass = 2.014)} (the mass in amu changes the zeta of \\code{\\link{gto_dyall_nuc_mod}}); not used for a point nucleus.',
    },
    'pyscf.gto.make_bas_env': {
        'basis_add':
            'Basis of one element in PySCF internal format: a list of shells, each \\code{list(l, c(exponent, coefficients...), ...)} (e.g. \\code{mol$`_basis`$H} or the result of \\code{\\link{gto_load}}). The result is \\code{list(bas, env)}: one 8-integer \\code{_bas} row per shell (atom, l, number of primitives, number of contractions, kappa, exponent pointer, coefficient pointer, 0) and the exponents and normalized coefficients.',
        'atom_id':
            'Integer. 0-based index of the atom the shells belong to (first column of the returned \\code{_bas} rows).',
        'ptr':
            'Integer. 0-based position in the full \\code{_env} vector where the first exponent will be stored; the exponent and coefficient pointers of the \\code{_bas} rows are offset by it.',
    },
    'pyscf.gto.make_ecp_env': {
        'atm_':
            'Integer matrix \\code{_atm} of the molecule (\\code{mol$`_atm`}). A modified copy is returned in which each atom with an ECP has its charge reduced by the ECP core electrons and its nuclear model set to 4 (ECP). The result is \\code{list(atm, ecpbas, env)}.',
        'ecp':
            'ECPs in PySCF internal format: a named list per element symbol (or atom label) of \\code{list(number of core electrons, channels)}, as in \\code{mol$`_ecp`} or from \\code{\\link{gto_format_ecp}}. Atoms of \\code{mol} without an entry are unchanged; an empty list gives an empty \\code{ecpbas} and returns \\code{pre_env} unchanged.',
        'pre_env':
            'Numeric vector of existing \\code{_env} data (e.g. \\code{mol$`_env`}; length > 1). The ECP exponents and coefficients are appended to it, and the pointers in the returned \\code{ecpbas} are 0-based positions after it.',
    },
    'pyscf.gto.make_env': {
        'atoms':
            'List of atoms in PySCF internal format, one \\code{list(symbol, c(x, y, z))} per atom with coordinates in Bohr (e.g. \\code{mol$`_atom`}). The result is \\code{list(atm, bas, env)}, the libcint arrays \\code{_atm}, \\code{_bas}, \\code{_env}.',
        'basis':
            'Named list mapping element symbols (or atom labels) to basis sets in PySCF internal format (e.g. \\code{mol$`_basis`}); one \\code{_bas} row per shell of each atom. Atoms without an entry get no shells (a warning is printed).',
        'pre_env':
            'Numeric vector placed at the start of \\code{env} (e.g. the 20 reserved slots, \\code{mol$`_env`[1:20]}); all pointers in \\code{atm} and \\code{bas} are 0-based positions offset by its length.',
        'nucmod':
            'Nuclear charge model: \\code{NULL} or \\code{0L} (point nuclei), \\code{1L} or a string starting with \\code{"G"} (Gaussian nuclei for all atoms), or a named list mapping element symbols to such values (other atoms keep point nuclei). Use integers: a non-integer number gives an error.',
        'nucprop':
            'Named list mapping element symbols (or atom labels) to lists of nuclear properties, e.g. \\code{list(H = list(mass = 2.014))}; used for the Gaussian nuclear model (the mass changes zeta).',
    },
    'pyscf.gto.parse': {
        'symb':
            'Character. Element symbol that selects one block of a basis text made of several blocks separated by lines \\code{"END"} or \\code{"#BASIS SET..."} (as in NWChem basis files): the block whose first line starts with this symbol is parsed, and an error is raised if there is none. Without such separators the whole text is one block. \\code{NULL} parses all shells of the text as one basis.',
    },
    'pyscf.gto.parse_ecp': {
        'string':
            'Character. ECP text in NWChem format (lines \\code{symbol nelec n}, \\code{symbol ul}, \\code{symbol S}, ... followed by lines of r-power, exponent and coefficient); lines starting with \\code{END} or \\code{ECP} and text after \\code{#} are ignored. The result is the ECP in PySCF format, \\code{list(number of core electrons, channels)}, usable in the \\code{ecp} argument of \\code{\\link{gto_M}}.',
        'symb':
            'Character. Element symbol whose ECP block is taken from a text that contains several elements; an error is raised if it is not found. \\code{NULL} parses the whole text as one ECP.',
    },
    'pyscf.gto.same_mol': {
        'ignore_chiral':
            'Logical. If \\code{TRUE}, a molecule and its mirror image (enantiomers) are also reported as the same; if \\code{FALSE} they are different.',
    },
    'pyscf.gto.search_ao_label': {
        'label':
            'AO label pattern: a character string (regular expression matched against the formatted labels of \\code{\\link{gto_ao_labels}}, e.g. \\code{"O 2p"} or \\code{"H.*s"}), a character vector of such patterns (an AO matching any of them is selected), or an R function that takes a label and returns \\code{TRUE}/\\code{FALSE}. The result holds the 0-based indices of the matching AOs.',
    },
    'pyscf.gto.tofile': {
        'filename':
            'Character. Path of the file to write (overwritten if it exists). The geometry string (in Angstrom) plus a final newline is written and also returned; its extension selects the format when \\code{format} is \\code{NULL}.',
        'format':
            'Character: \\code{"raw"} (one line \\code{symbol x y z} per atom), \\code{"xyz"} (XYZ format: atom count, title line, then the raw lines) or \\code{"zmat"} (Z-matrix); coordinates in Angstrom. \\code{NULL} takes the format from the file extension; an unsupported format or extension gives an error.',
    },
    'pyscf.gto.tostring': {
        'format':
            'Character, case-insensitive: \\code{"raw"} (one line \\code{symbol x y z} per atom), \\code{"xyz"} (XYZ format: atom count, title line, then the raw lines) or \\code{"zmat"} (Z-matrix); coordinates in Angstrom. Other values give an error.',
    },
    'pyscf.symm.check_symm': {
        'basis':
            'Named list mapping element symbols or atom labels to basis sets (e.g. \\code{mol$`_basis`}). Used to decide which atoms are equivalent: atoms with different labels (such as \\code{"H"} and \\code{"H1"}) are equivalent only when \\code{basis} gives them the same basis. The basis functions themselves are not checked.',
    },
    'pyscf.symm.detect_symm': {
        'atoms':
            'List of atoms in PySCF internal format, one \\code{list(symbol, c(x, y, z))} per atom (e.g. \\code{mol$`_atom`}, Bohr). The result is \\code{list(group name, charge center, axes)}, the axes as a 3 x 3 matrix with one row each for the new x, y and z axis.',
        'basis':
            'Named list mapping element symbols or atom labels to basis sets (e.g. \\code{mol$`_basis`}). Atoms with different labels (such as \\code{"H"} and \\code{"H1"}) count as equivalent only when they have the same basis; without \\code{basis} differently labelled atoms are not equivalent.',
        'verbose':
            'Integer print level of the PySCF logger (0 = quiet, ..., 9 = most output); at 5 (debug) or higher the geometry tolerance, principal moments and highest rotation axis are printed. The result does not depend on it.',
    },
    'pyscf.symm.label_orb_symm': {
        's':
            'AO overlap matrix (\\code{mol$nao_nr()} x \\code{mol$nao_nr()}) used as the metric when projecting the orbitals on the symmetry-adapted basis. \\code{NULL} computes the overlap of \\code{mol}.',
        'check':
            'Logical. If \\code{TRUE}, an orbital whose weight in its dominant irrep is below \\code{1 - 100 * tol} gives an error, and below \\code{1 - tol} a warning. If \\code{FALSE}, each orbital gets the label of its dominant irrep without a check.',
        'tol':
            'Numeric tolerance for the check of symmetry purity (used when \\code{check = TRUE}): error when the weight of the dominant irrep is below \\code{1 - 100 * tol}, warning when below \\code{1 - tol}.',
    },
    'pyscf.symm.symmetrize_orb': {
        'check':
            'Logical, used only when \\code{orbsym} is \\code{NULL} (the irreps are then found with \\code{\\link{symm_label_orb_symm}}): \\code{TRUE} gives an error if an orbital is far from symmetry-pure; \\code{FALSE} assigns each orbital to its dominant irrep without checking.',
    },
}

TESTS = {
    'pyscf.gto.M': {
        'ecp': r'''
w <- "Na 0 0 0; H 0 0 1.9"
m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = "lanl2dz", verbose = 0)
m2 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)
stopifnot(m0$nelectron == 12, m1$nelectron == 2, m2$nelectron == 2,
          identical(names(m1$`_ecp`), "Na"))
txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", sep = "\n")
m3 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = gto_parse_ecp(txt)), verbose = 0)
stopifnot(m3$nelectron == 2)
r <- try(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", ecp = "gth-pade", verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
w2 <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m4 <- gto_M(atom = w2, basis = "gth-szv", ecp = list(H = "gth-pade"), pseudo = list(O = "gth-pade"), verbose = 0)
stopifnot(m4$nelectron == 8, setequal(names(m4$pseudo), c("H", "O")))
''',
        'pseudo': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m1 <- gto_M(atom = w, basis = "gth-szv", pseudo = "gth-pade", verbose = 0)
stopifnot(m1$nelectron == 8, all(m1$atom_charges() == c(6, 1, 1)))
m2 <- gto_M(atom = w, basis = "gth-szv", pseudo = list(O = "gth-pade"), verbose = 0)
stopifnot(m2$nelectron == 8, all(m2$atom_charges() == c(6, 1, 1)))
m3 <- gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = "lanl2dz", verbose = 0)
stopifnot(m3$nelectron == 2, identical(names(m3$`_ecp`), "Na"))
r <- try(gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = list(Na = "gth-pade"),
            ecp = list(Na = "lanl2dz"), verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
        'symmetry_subgroup': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m1 <- gto_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m1$topgroup == "C2v", m1$groupname == "Cs")
m2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "C2v", verbose = 0)
stopifnot(m2$groupname == "C2v")
m3 <- gto_M(atom = w, basis = "sto-3g", symmetry = "C2v", symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m3$groupname == "C2v")
m4 <- gto_M(atom = w, basis = "sto-3g", symmetry = FALSE, symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m4$groupname == "C1")
r <- try(gto_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "D2h", verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.M': {
        'ecp': r'''
w <- "Na 0 0 0; H 0 0 1.9"
m0 <- pyscf_M(atom = w, basis = "lanl2dz", verbose = 0)
m1 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = "lanl2dz", verbose = 0)
m2 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)
stopifnot(m0$nelectron == 12, m1$nelectron == 2, m2$nelectron == 2,
          identical(names(m1$`_ecp`), "Na"))
txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", sep = "\n")
m3 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = list(Na = gto_parse_ecp(txt)), verbose = 0)
stopifnot(m3$nelectron == 2)
r <- try(pyscf_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", ecp = "gth-pade", verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
w2 <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m4 <- pyscf_M(atom = w2, basis = "gth-szv", ecp = list(H = "gth-pade"), pseudo = list(O = "gth-pade"), verbose = 0)
stopifnot(m4$nelectron == 8, setequal(names(m4$pseudo), c("H", "O")))
''',
        'pseudo': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m1 <- pyscf_M(atom = w, basis = "gth-szv", pseudo = "gth-pade", verbose = 0)
stopifnot(m1$nelectron == 8, all(m1$atom_charges() == c(6, 1, 1)))
m2 <- pyscf_M(atom = w, basis = "gth-szv", pseudo = list(O = "gth-pade"), verbose = 0)
stopifnot(m2$nelectron == 8, all(m2$atom_charges() == c(6, 1, 1)))
m3 <- pyscf_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = "lanl2dz", verbose = 0)
stopifnot(m3$nelectron == 2, identical(names(m3$`_ecp`), "Na"))
r <- try(pyscf_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = list(Na = "gth-pade"),
            ecp = list(Na = "lanl2dz"), verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
        'symmetry_subgroup': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
m1 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m1$topgroup == "C2v", m1$groupname == "Cs")
m2 <- pyscf_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "C2v", verbose = 0)
stopifnot(m2$groupname == "C2v")
m3 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = "C2v", symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m3$groupname == "C2v")
m4 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = FALSE, symmetry_subgroup = "Cs", verbose = 0)
stopifnot(m4$groupname == "C1")
r <- try(pyscf_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "D2h", verbose = 0), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.format_basis': {
        'sort_basis': r'''
b <- list(H = list(list(1L, c(1.0, 1.0)), list(0L, c(0.5, 1.0))))
s <- gto_format_basis(b)
u <- gto_format_basis(b, sort_basis = FALSE)
stopifnot(s$H[[1]][[1]] == 0, s$H[[2]][[1]] == 1, u$H[[1]][[1]] == 1, u$H[[2]][[1]] == 0)
''',
    },
    'pyscf.gto.basis.load': {
        'optimize': r'''
f <- tempfile(fileext = ".nw")
writeLines(c("He    S", "  13.6267000  0.1752300", "  1.9993500  0.8934830", "  0.3829930  0.0000000",
             "He    S", "  13.6267000  0.0000000", "  1.9993500  0.0000000", "  0.3829930  1.0000000"), f)
b1 <- gto_basis_load(f, "He", optimize = TRUE)
b0 <- gto_basis_load(f, "He", optimize = FALSE)
stopifnot(length(b1) == 1, length(b1[[1]]) == 4, length(b1[[1]][[2]]) == 3,
          length(b0) == 2, length(b0[[1]]) == 3, length(b0[[2]]) == 2)
m1 <- gto_M(atom = "He 0 0 0", basis = list(He = b1), verbose = 0)
m0 <- gto_M(atom = "He 0 0 0", basis = list(He = b0), verbose = 0)
stopifnot(m1$nao_nr() == 2, m0$nao_nr() == 2)
''',
    },
    'pyscf.gto.load': {
        'optimize': r'''
f <- tempfile(fileext = ".nw")
writeLines(c("He    S", "  13.6267000  0.1752300", "  1.9993500  0.8934830", "  0.3829930  0.0000000",
             "He    S", "  13.6267000  0.0000000", "  1.9993500  0.0000000", "  0.3829930  1.0000000"), f)
b1 <- gto_load(f, "He", optimize = TRUE)
b0 <- gto_load(f, "He", optimize = FALSE)
stopifnot(length(b1) == 1, length(b1[[1]]) == 4, length(b1[[1]][[2]]) == 3,
          length(b0) == 2, length(b0[[1]]) == 3, length(b0[[2]]) == 2)
m1 <- gto_M(atom = "He 0 0 0", basis = list(He = b1), verbose = 0)
m0 <- gto_M(atom = "He 0 0 0", basis = list(He = b0), verbose = 0)
stopifnot(m1$nao_nr() == 2, m0$nao_nr() == 2)
''',
    },
    'pyscf.gto.inter_distance': {
        'coords': r'''
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
X <- matrix(c(0, 0, 0, 3, 4, 0, 0, 0, 1), ncol = 3, byrow = TRUE)
d <- gto_inter_distance(h2, coords = X)
stopifnot(all(dim(d) == c(3, 3)), abs(d[1, 2] - 5) < 1e-12, abs(d[1, 3] - 1) < 1e-12)
d0 <- gto_inter_distance(h2)
stopifnot(abs(d0[1, 2] - 0.74 / 0.52917721092) < 1e-6)
''',
    },
    'pyscf.gto.ao_labels': {
        'base': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
l0 <- gto_ao_labels(mol, fmt = FALSE)
l1 <- gto_ao_labels(mol, fmt = FALSE, base = 1L)
stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
s1 <- gto_ao_labels(mol, base = 1L)
stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
''',
    },
    'pyscf.gto.cart_labels': {
        'base': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
l0 <- gto_cart_labels(mol, fmt = FALSE)
l1 <- gto_cart_labels(mol, fmt = FALSE, base = 1L)
stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
s1 <- gto_cart_labels(mol, base = 1L)
stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
''',
    },
    'pyscf.gto.sph_labels': {
        'base': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
l0 <- gto_spherical_labels(mol, fmt = FALSE)
l1 <- gto_spherical_labels(mol, fmt = FALSE, base = 1L)
stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
s1 <- gto_spherical_labels(mol, base = 1L)
stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
''',
    },
    'pyscf.gto.spinor_labels': {
        'base': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
l0 <- gto_spinor_labels(mol, fmt = FALSE)
l1 <- gto_spinor_labels(mol, fmt = FALSE, base = 1L)
stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
s1 <- gto_spinor_labels(mol, base = 1L)
stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
''',
        'fmt': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
a <- gto_spinor_labels(mol)
b <- gto_spinor_labels(mol, fmt = "%d-%s-%s-%s")
f <- gto_spinor_labels(mol, fmt = FALSE)
stopifnot(is.character(a), trimws(a[1]) == "0 H 1s1/2,-1/2", b[1] == "0-H-1s1/2--1/2",
          is.list(f), length(f) == 4, length(f[[1]]) == 4, f[[1]][[3]] == "1s1/2", f[[1]][[4]] == "-1/2")
''',
    },
    'pyscf.gto.ao_loc_nr': {
        'cart': r'''
mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
a0 <- gto_ao_loc_nr(mol); a1 <- gto_ao_loc_nr(mol, cart = TRUE); a2 <- gto_ao_loc_nr(mol, cart = FALSE)
stopifnot(tail(a0, 1) == 28, tail(a1, 1) == 30, all(a0 == a2))
molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
stopifnot(tail(gto_ao_loc_nr(molc), 1) == 30, tail(gto_ao_loc_nr(molc, cart = FALSE), 1) == 28)
''',
    },
    'pyscf.gto.nao_nr': {
        'cart': r'''
mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
stopifnot(gto_nao_nr(mol) == 28, gto_nao_nr(mol, cart = TRUE) == 30, gto_nao_nr(mol, cart = FALSE) == 28)
molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
stopifnot(gto_nao_nr(molc) == 30, gto_nao_nr(molc, cart = FALSE) == 28)
''',
    },
    'pyscf.gto.npgto_nr': {
        'cart': r'''
mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
n0 <- gto_npgto_nr(mol); n1 <- gto_npgto_nr(mol, cart = TRUE)
stopifnot(n1 - n0 == 2, gto_npgto_nr(mol, cart = FALSE) == n0)
molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
stopifnot(gto_npgto_nr(molc) == n1)
''',
    },
    'pyscf.gto.ao_rotation_matrix': {
        'orientation': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
th <- 0.4; ph <- 0.3
Rz <- matrix(c(cos(th), sin(th), 0, -sin(th), cos(th), 0, 0, 0, 1), 3)
Rx <- matrix(c(1, 0, 0, 0, cos(ph), sin(ph), 0, -sin(ph), cos(ph)), 3)
R <- Rz %*% Rx
u <- gto_ao_rotation_matrix(mol, R)
newmol <- function(X) {
  xyz <- mol$atom_coords() %*% X
  atoms <- lapply(1:3, function(i) list(c("O", "H", "H")[i], xyz[i, ]))
  gto_M(atom = atoms, basis = "6-31g*", unit = "Bohr", verbose = 0)
}
molA <- newmol(R); molB <- newmol(t(R))
S1 <- mol$intor("int1e_ovlp")
stopifnot(all(dim(u) == c(18, 18)),
          max(abs(u %*% S1 %*% t(u) - molA$intor("int1e_ovlp"))) < 1e-10,
          max(abs(t(u) %*% S1 %*% u - molB$intor("int1e_ovlp"))) < 1e-10)
mf <- scf_RHF(mol); mf$verbose <- 0L; e1 <- mf$kernel()
dmA <- 2 * (u %*% mf$mo_coeff)[, 1:5] %*% t((u %*% mf$mo_coeff)[, 1:5])
dmB <- 2 * (t(u) %*% mf$mo_coeff)[, 1:5] %*% t((t(u) %*% mf$mo_coeff)[, 1:5])
mfA <- scf_RHF(molA); mfA$verbose <- 0L
mfB <- scf_RHF(molB); mfB$verbose <- 0L
stopifnot(abs(mfA$energy_tot(dmA) - e1) < 1e-8, abs(mfB$energy_tot(dmB) - e1) < 1e-8)
''',
    },
    'pyscf.gto.aoslice_by_atom': {
        'ao_loc': r'''
mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
a <- gto_offset_nr_by_atom(mol)
ac <- gto_offset_nr_by_atom(mol, ao_loc = gto_ao_loc_nr(mol, cart = TRUE))
stopifnot(a[2, 4] == 28, ac[2, 4] == 30, ac[1, 4] == 15)
v <- as.vector(gto_ao_loc_nr(mol, cart = TRUE))
stopifnot(all(gto_offset_nr_by_atom(mol, ao_loc = v) == ac))   # plain vector accepted
a2 <- gto_offset_nr_by_atom(mol, ao_loc = as.array(as.integer(v)))
stopifnot(all(a2 == ac))
''',
    },
    'pyscf.gto.atom_mass_list': {
        'mass_table': r'''
w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
mol <- gto_M(atom = w, basis = "sto-3g", verbose = 0)
tab <- (0:118) * 2
stopifnot(all(gto_atom_mass_list(mol, mass_table = tab) == c(16, 2, 2)),
          all(gto_atom_mass_list(mol, isotope_avg = TRUE, mass_table = tab) == c(16, 2, 2)))
mol$nucprop <- list(H = list(mass = 3.5))
stopifnot(all(gto_atom_mass_list(mol, mass_table = tab) == c(16, 3.5, 3.5)))
''',
    },
    'pyscf.gto.atom_types': {
        'atoms': r'''
atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

g <- gto_atom_types(atoms)
stopifnot(setequal(names(g), c("H", "H1", "O")), all(unlist(g$H) == c(0, 3)), unlist(g$H1) == 1, unlist(g$O) == 2)
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
g2 <- gto_atom_types(mol$`_atom`)
stopifnot(setequal(names(g2), c("O", "H")), all(unlist(g2$H) == c(1, 2)))
''',
        'basis': r'''
atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

g1 <- gto_atom_types(atoms, basis = list(H = "sto-3g", H1 = "sto-3g", O = "sto-3g"))
stopifnot(setequal(names(g1), c("H", "O")), all(sort(unlist(g1$H)) == c(0, 1, 3)))
g2 <- gto_atom_types(atoms, basis = list(H = "sto-3g", H1 = "6-31g", O = "sto-3g"))
stopifnot(setequal(names(g2), c("H", "H1", "O")), unlist(g2$H1) == 1)
''',
        'magmom': r'''
atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

g <- gto_atom_types(atoms, magmom = c(1, 0, 0, -1))
stopifnot(setequal(names(g), c("H_u", "H_d", "H1", "O")), unlist(g$H_u) == 0, unlist(g$H_d) == 3)
g2 <- gto_atom_types(atoms, magmom = c(1, 0, 0, 1))
stopifnot(setequal(names(g2), c("H", "H1", "O")))
r <- try(gto_atom_types(atoms, magmom = c(2, 0, 0, -1)), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.cart2sph': {
        'c_tensor': r'''
set.seed(1)
M <- matrix(rnorm(12), 2, 6)
stopifnot(max(abs(gto_cart2sph(2L, c_tensor = M) - M %*% gto_cart2sph(2L))) < 1e-12,
          all(dim(gto_cart2sph(2L)) == c(6, 5)))
P <- matrix(rnorm(6), 2, 3)
stopifnot(max(abs(gto_cart2sph(1L, c_tensor = P) - P %*% gto_cart2sph(1L))) < 1e-12)
ne <- gto_M(atom = "Ne 0 0 0", basis = "6-31g*", cart = TRUE, verbose = 0)
lab <- gto_cart_labels(ne, fmt = FALSE)
stopifnot(identical(sapply(tail(lab, 6), function(x) x[[4]]), c("xx", "xy", "xz", "yy", "yz", "zz")))
''',
    },
    'pyscf.gto.classical_coulomb_energy': {
        'charges': r'''
h2 <- gto_M(atom = "H 0 0 0; H 0 0 1.4", basis = "sto-3g", unit = "Bohr", verbose = 0)
stopifnot(abs(gto_energy_nuc(h2) - 1 / 1.4) < 1e-12,
          abs(gto_energy_nuc(h2, charges = c(2, 3)) - 6 / 1.4) < 1e-12,
          gto_energy_nuc(gto_M(atom = "He 0 0 0", basis = "sto-3g", verbose = 0)) == 0)
nah <- gto_M(atom = "Na 0 0 0; H 0 0 2", basis = "lanl2dz", ecp = list(Na = "lanl2dz"), unit = "Bohr", verbose = 0)
stopifnot(abs(gto_energy_nuc(nah) - 1 * 1 / 2) < 1e-12)
''',
        'coords': r'''
h2 <- gto_M(atom = "H 0 0 0; H 0 0 1.4", basis = "sto-3g", unit = "Bohr", verbose = 0)
X <- matrix(c(0, 0, 0, 0, 0, 2), 2, byrow = TRUE)
stopifnot(abs(gto_energy_nuc(h2, coords = X) - 0.5) < 1e-12)
X3 <- rbind(X, c(0, 2, 0))
stopifnot(abs(gto_energy_nuc(h2, charges = c(1, 1, 1), coords = X3) - (0.5 + 0.5 + 1 / sqrt(8))) < 1e-12)
''',
    },
    'pyscf.gto.classify_ecp_pseudo': {
        'ecp': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- gto_classify_ecp_pseudo(mol, list(H = "gth-pade", O = "lanl2dz"), list())
stopifnot(identical(r[[1]], list(O = "lanl2dz")), identical(r[[2]], list(H = "gth-pade")))
r2 <- gto_classify_ecp_pseudo(mol, "gth-pade", list())
stopifnot(length(r2[[1]]) == 0, identical(r2[[2]], list(default = "gth-pade")))
r3 <- gto_classify_ecp_pseudo(mol, list(H = "gth-pade"), list(H = "gth-blyp"))
stopifnot(identical(r3[[2]], list(H = "gth-blyp")), length(r3[[1]]) == 0)
''',
        'pp': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- gto_classify_ecp_pseudo(mol, list(), list(O = "lanl2dz", H = "gth-pade"))
stopifnot(identical(r[[1]], list(O = "lanl2dz")), identical(r[[2]], list(H = "gth-pade")))
r2 <- gto_classify_ecp_pseudo(mol, list(O = "crenbl"), list(O = "lanl2dz", H = "gth-pade"))
stopifnot(identical(r2[[1]], list(O = "crenbl")), identical(r2[[2]], list(H = "gth-pade")))
''',
    },
    'pyscf.gto.condense_to_shell': {
        'mat': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
S <- mol$intor("int1e_ovlp")
c1 <- gto_condense_to_shell(mol, S)
c2 <- gto_condense_to_shell(mol, S, compressor = "sum")
stopifnot(all(dim(c1) == c(5, 5)), abs(c1[3, 3] - max(S[3:5, 3:5])) < 1e-12,
          abs(c2[3, 4] - sum(S[3:5, 6])) < 1e-12)
''',
    },
    'pyscf.gto.copy': {
        'deep': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
op <- reticulate::import("operator")
same <- function(a, b, x) op$is_(reticulate::py_get_attr(a, x), reticulate::py_get_attr(b, x))
m1 <- gto_copy(mol, deep = FALSE); m2 <- gto_copy(mol)
stopifnot(same(mol, m1, "_env"), same(mol, m1, "_basis"), !same(mol, m2, "_env"), !same(mol, m2, "_basis"))
np <- reticulate::import("numpy", convert = FALSE)
env <- reticulate::py_get_attr(m1, "_env"); env$`__setitem__`(0L, 7)
stopifnot(mol$`_env`[1] == 7)
env2 <- reticulate::py_get_attr(m2, "_env"); env2$`__setitem__`(1L, 9)
stopifnot(mol$`_env`[2] != 9)
''',
    },
    'pyscf.gto.dyall_nuc_mod': {
        'nuc_charge': r'''
zeta <- function(A) 1.5 / ((0.836 * A^(1/3) + 0.570) / 52917.7249)^2

mO <- gto_atom_mass_list(gto_M(atom = "O 0 0 0", basis = "sto-3g", spin = 0, verbose = 0))
stopifnot(abs(gto_dyall_nuc_mod(8L) / zeta(mO) - 1) < 1e-12)
r <- try(gto_dyall_nuc_mod(8), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
        'nucprop': r'''
zeta <- function(A) 1.5 / ((0.836 * A^(1/3) + 0.570) / 52917.7249)^2

stopifnot(abs(gto_dyall_nuc_mod(1L, list(mass = 2.014)) / zeta(2.014) - 1) < 1e-12,
          gto_dyall_nuc_mod(1L, list(mass = 2.014)) < gto_dyall_nuc_mod(1L))
''',
    },
    'pyscf.gto.filatov_nuc_mod': {
        'nuc_charge': r'''
c <- 137.03599967994
zeta <- function(Z) 1 / ((-0.263188 * Z + 106.016974 + 138.985999 / Z) / c^2)^2

stopifnot(abs(gto_filatov_nuc_mod(8) / zeta(8) - 1) < 1e-6,
          gto_filatov_nuc_mod(8) == gto_filatov_nuc_mod("O"), gto_filatov_nuc_mod(8L) == gto_filatov_nuc_mod(8))
''',
        'nucprop': r'''
stopifnot(gto_filatov_nuc_mod(1, list(mass = 2.014)) == gto_filatov_nuc_mod(1))
''',
    },
    'pyscf.gto.expand_etb': {
        'alpha': r'''
b <- gto_expand_etb(1L, 3L, 1.5, 2)
stopifnot(length(b) == 3, all(sapply(b, function(s) s[[1]]) == 1),
          all(sapply(b, function(s) s[[2]][[1]]) == c(6, 3, 1.5)), all(sapply(b, function(s) s[[2]][[2]]) == 1))
''',
        'beta': r'''
b <- gto_expand_etb(0L, 4L, 0.1, 3)
stopifnot(isTRUE(all.equal(sapply(b, function(s) s[[2]][[1]]), 0.1 * 3^(3:0))))
''',
    },
    'pyscf.gto.extract_pgto_params': {
        'op': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 0)
d <- gto_extract_pgto_params(mol, "diffuse"); cc <- gto_extract_pgto_params(mol, "compact")
stopifnot(length(d[[1]]) == mol$nbas, all(d[[1]] <= cc[[1]]))
ex <- mol$bas_exps()
stopifnot(all(abs(cc[[1]] - sapply(ex, max)) < 1e-12), all(abs(d[[1]] - sapply(ex, min)) < 1e-12))
stopifnot(identical(gto_extract_pgto_params(mol, "diffused"), d))
r <- try(gto_extract_pgto_params(mol, "foo"), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.fakemol_for_cgtf_charge': {
        'coord': r'''
fm <- gto_fakemol_for_cgtf_charge(matrix(c(0, 0, 1.5), 1))
stopifnot(max(abs(fm$atom_coords() - c(0, 0, 1.5))) < 1e-12, fm$nbas == 1)
r <- try(gto_fakemol_for_cgtf_charge(c(0, 0, 1.5)), silent = TRUE)
stopifnot(inherits(r, "try-error"))
r2 <- try(gto_fakemol_for_cgtf_charge(matrix(0, 2, 3)), silent = TRUE)
stopifnot(inherits(r2, "try-error"))
''',
    },
    'pyscf.gto.fromfile': {
        'filename': r'''
xyz <- c("2", "hydrogen", "H 0 0 0", "H 0 0 0.74")

f <- tempfile(fileext = ".xyz"); writeLines(xyz, f)
g <- gto_fromfile(f)
stopifnot(g == "H 0 0 0\nH 0 0 0.74", gto_M(atom = g, basis = "sto-3g", verbose = 0)$natm == 2)
''',
        'format': r'''
xyz <- c("2", "hydrogen", "H 0 0 0", "H 0 0 0.74")

f <- tempfile(fileext = ".txt"); writeLines(xyz, f)
stopifnot(gto_fromfile(f) == paste0(paste(xyz, collapse = "\n"), "\n"),
          gto_fromfile(f, format = "xyz") == "H 0 0 0\nH 0 0 0.74")
f2 <- tempfile(fileext = ".XYZ"); writeLines(xyz, f2)
stopifnot(gto_fromfile(f2) == "H 0 0 0\nH 0 0 0.74")
''',
    },
    'pyscf.gto.fromstring': {
        'string': r'''
s <- "2\nhydrogen\nH 0 0 0\nH 0 0 0.74\nextra line"
g <- gto_fromstring(s)
stopifnot(g == "H 0 0 0\nH 0 0 0.74", gto_M(atom = g, basis = "sto-3g", verbose = 0)$natm == 2)
''',
        'format': r'''
s <- "2\nhydrogen\nH 0 0 0\nH 0 0 0.74"
stopifnot(gto_fromstring(s, "XYZ") == "H 0 0 0\nH 0 0 0.74", gto_fromstring(s, "raw") == s,
          gto_fromstring("H\nH 1 0.74", "zmat") == "H\nH 1 0.74")
sdf <- paste("H2", "  test", "", "  2  1  0  0  0  0  0  0  0  0999 V2000",
             "    0.0000    0.0000    0.0000 H   0  0", "    0.0000    0.0000    0.7400 H   0  0",
             "  1  2  1  0", "M  END", sep = "\n")
stopifnot(gto_fromstring(sdf, "sdf") == "H 0.0000 0.0000 0.0000\nH 0.0000 0.0000 0.7400")
r <- try(gto_fromstring(s, "pdb"), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.get_overlap_cond': {
        'shls_slice': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
full <- gto_get_overlap_cond(mol)
part <- gto_get_overlap_cond(mol, shls_slice = c(0L, 3L, 3L, 5L))
blk <- matrix(as.vector(t(part))[1:6], 3, 2, byrow = TRUE)
stopifnot(all(dim(part) == c(5, 5)), max(abs(blk - full[1:3, 4:5])) < 1e-12,
          all(as.vector(t(part))[-(1:6)] == 0))
''',
    },
    'pyscf.gto.getints': {
        'ao_loc': r'''
mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
a <- mol$`_atm`; b <- mol$`_bas`; e <- mol$`_env`
s0 <- gto_getints("int1e_ovlp_sph", a, b, e)
s1 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = gto_ao_loc_nr(mol))
stopifnot(all(dim(s0) == c(28, 28)), max(abs(s1 - s0)) < 1e-14)
sc <- gto_getints("int1e_ovlp_cart", a, b, e)
stopifnot(all(dim(sc) == c(30, 30)))
s2 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = as.array(as.integer(gto_ao_loc_nr(mol))))
stopifnot(max(abs(s2 - s0)) < 1e-14)
s3 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = as.vector(gto_ao_loc_nr(mol)))   # plain vector accepted
stopifnot(max(abs(s3 - s0)) < 1e-14)
''',
        'cintopt': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 0)
a <- mol$`_atm`; b <- mol$`_bas`; e <- mol$`_env`
mi <- reticulate::import("pyscf.gto.moleintor", convert = FALSE)
opt <- mi$make_cintopt(a, b, e, "int1e_kin_sph")
t0 <- gto_getints("int1e_kin_sph", a, b, e)
t1 <- gto_getints("int1e_kin_sph", a, b, e, cintopt = opt)
stopifnot(max(abs(t1 - t0)) < 1e-14, max(abs(t0 - mol$intor("int1e_kin"))) < 1e-14)
''',
    },
    'pyscf.gto.make_atm_env': {
        'atom': r'''
r <- gto_make_atm_env(list("O", c(0, 0.5, 1)))
stopifnot(length(r[[1]]) == 6, all(r[[1]][1:4] == c(8, 0, 1, 3)), all(r[[2]] == c(0, 0.5, 1, 0)))
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r2 <- gto_make_atm_env(mol$`_atom`[[2]])
stopifnot(r2[[1]][1] == 1, max(abs(r2[[2]][1:3] - mol$atom_coord(1L))) < 1e-12)
''',
        'ptr': r'''
r <- gto_make_atm_env(list("H", c(0, 0, 1)), ptr = 20L)
stopifnot(r[[1]][2] == 20, r[[1]][4] == 23, length(r[[2]]) == 4)
''',
        'nuclear_model': r'''
a <- list("O", c(0, 0, 0))
r1 <- gto_make_atm_env(a, nuclear_model = 1L)
r2 <- gto_make_atm_env(a, nuclear_model = 2L)
r3 <- gto_make_atm_env(a, nuclear_model = function(nuc_charge, nucprop) 123.5)
stopifnot(r1[[1]][3] == 1, r1[[2]][4] == 0, r2[[1]][3] == 2,
          abs(r2[[2]][4] - gto_dyall_nuc_mod(8L)) < 1e-6, r3[[1]][3] == 2, r3[[2]][4] == 123.5)
''',
        'nucprop': r'''
a <- list("H", c(0, 0, 0))
z0 <- gto_make_atm_env(a, nuclear_model = 2L)[[2]][4]
z1 <- gto_make_atm_env(a, nuclear_model = 2L, nucprop = list(mass = 2.014))[[2]][4]
stopifnot(abs(z1 - gto_dyall_nuc_mod(1L, list(mass = 2.014))) < 1e-6, z1 != z0,
          gto_make_atm_env(a, nuclear_model = 1L, nucprop = list(mass = 2.014))[[2]][4] == 0)
''',
    },
    'pyscf.gto.make_bas_env': {
        'basis_add': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- gto_make_bas_env(mol$`_basis`$H)
stopifnot(all(dim(r[[1]]) == c(1, 8)), all(r[[1]][1, 1:7] == c(0, 0, 3, 1, 0, 0, 3)), length(r[[2]]) == 6,
          max(abs(r[[2]][1:3] - sapply(mol$`_basis`$H[[1]][-1], function(p) p[[1]]))) < 1e-12)
ro <- gto_make_bas_env(gto_load("sto-3g", "O"))
stopifnot(nrow(ro[[1]]) == 3, all(ro[[1]][, 2] == c(0, 0, 1)))
''',
        'atom_id': r'''
r <- gto_make_bas_env(gto_load("sto-3g", "O"), atom_id = 2L)
stopifnot(all(r[[1]][, 1] == 2))
''',
        'ptr': r'''
b <- gto_load("sto-3g", "O")
r0 <- gto_make_bas_env(b); r1 <- gto_make_bas_env(b, ptr = 50L)
stopifnot(all(r1[[1]][, 6:7] == r0[[1]][, 6:7] + 50), r0[[1]][1, 6] == 0, all(r1[[2]] == r0[[2]]))
''',
    },
    'pyscf.gto.make_ecp_env': {
        'atm_': r'''
w <- "Na 0 0 0; H 0 0 1.9"
m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

r <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
stopifnot(all(r[[1]][, 1] == c(1, 1)), all(r[[1]][, 3] == c(4, 1)), all(m0$`_atm`[, 1] == c(11, 1)),
          all(r[[1]] == m1$`_atm`))
''',
        'ecp': r'''
w <- "Na 0 0 0; H 0 0 1.9"
m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

r <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
stopifnot(all(r[[2]] == m1$`_ecpbas`), all(r[[2]][, 1] == 0), max(abs(r[[3]] - m1$`_env`)) < 1e-14)
r0 <- gto_make_ecp_env(m0, m0$`_atm`, setNames(list(), character(0)), m0$`_env`)
stopifnot(nrow(r0[[2]]) == 0, all(r0[[1]] == m0$`_atm`), length(r0[[3]]) == length(m0$`_env`))
''',
        'pre_env': r'''
w <- "Na 0 0 0; H 0 0 1.9"
m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

r1 <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
r2 <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`)
n <- length(m0$`_env`)
stopifnot(all(r1[[2]][, 6] == r2[[2]][, 6] + n), min(r2[[2]][, 6]) == 0,
          length(r1[[3]]) == n + length(r2[[3]]), all(r1[[3]][1:n] == m0$`_env`))
''',
    },
    'pyscf.gto.make_env': {
        'atoms': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20])
stopifnot(all(r[[1]] == mol$`_atm`), all(r[[2]] == mol$`_bas`), max(abs(r[[3]] - mol$`_env`)) < 1e-14)
''',
        'basis': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- gto_make_env(mol$`_atom`, list(O = mol$`_basis`$O), mol$`_env`[1:20])
stopifnot(nrow(r[[2]]) == 3, all(r[[2]][, 1] == 0), nrow(r[[1]]) == 3)
''',
        'pre_env': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
r0 <- gto_make_env(mol$`_atom`, mol$`_basis`, c(0, 0))
r1 <- gto_make_env(mol$`_atom`, mol$`_basis`, rep(0, 20))
stopifnot(all(r1[[1]][, 2] == r0[[1]][, 2] + 18), all(r1[[2]][, 6] == r0[[2]][, 6] + 18),
          length(r1[[3]]) == length(r0[[3]]) + 18, r0[[1]][1, 2] == 2)
''',
        'nucmod': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
f <- function(nm) gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20], nucmod = nm)[[1]][, 3]
stopifnot(all(f(0L) == 1), all(f(1L) == 2), all(f("Gaussian") == 2), all(f(list(O = 1L)) == c(2, 1, 1)),
          all(f(list(H = "G")) == c(1, 2, 2)))
stopifnot(all(gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20])[[1]][, 3] == 1))
r <- try(f(1), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
        'nucprop': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
z <- function(np) {
  r <- gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20], nucmod = 1L, nucprop = np)
  r[[3]][r[[1]][, 4] + 1]
}
z0 <- z(setNames(list(), character(0))); z1 <- z(list(H = list(mass = 2.014)))
stopifnot(z1[1] == z0[1], all(z1[2:3] != z0[2:3]), abs(z1[2] - gto_dyall_nuc_mod(1L, list(mass = 2.014))) < 1e-6)
''',
    },
    'pyscf.gto.parse': {
        'symb': r'''
txt <- paste("H    S", "  3.42525091  0.15432897", "  0.62391373  0.53532814", "  0.16885540  0.44463454",
             "He   S", "  6.36242139  0.15432897", "  1.15892300  0.53532814", "  0.31364979  0.44463454",
             sep = "\n")

txt2 <- sub("He   S", "END\nHe   S", txt, fixed = TRUE)
bh <- gto_parse(txt2, symb = "H"); bhe <- gto_parse(txt2, symb = "He")
stopifnot(length(bh) == 1, abs(bh[[1]][[2]][[1]] - 3.42525091) < 1e-12,
          length(bhe) == 1, abs(bhe[[1]][[2]][[1]] - 6.36242139) < 1e-12)
stopifnot(length(gto_parse(txt)) == 2, length(gto_parse(txt, symb = "H")) == 2)
r <- try(gto_parse(txt, symb = "He"), silent = TRUE)
stopifnot(inherits(r, "try-error"))
r2 <- try(gto_parse(txt2, symb = "Li"), silent = TRUE)
stopifnot(inherits(r2, "try-error"))
''',
    },
    'pyscf.gto.parse_ecp': {
        'string': r'''
t1 <- paste("ECP", "Na nelec 10  # core", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", "END", sep = "\n")
e <- gto_parse_ecp(t1)
stopifnot(e[[1]] == 10, length(e[[2]]) == 2)
m <- gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", ecp = list(Na = e), verbose = 0)
stopifnot(m$nelectron == 2)
''',
        'symb': r'''
txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0",
             "Cl nelec 10", "Cl ul", "2 1.0 0.0", "Cl S", "0 3.0 2.0", "Cl P", "0 1.0 0.5", sep = "\n")

e1 <- gto_parse_ecp(txt, symb = "Cl")
stopifnot(e1[[1]] == 10, length(e1[[2]]) == 3)
e2 <- gto_parse_ecp(txt, symb = "Na")
stopifnot(length(e2[[2]]) == 2)
r <- try(gto_parse_ecp(txt, symb = "K"), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.same_mol': {
        'ignore_chiral': r'''
xyz <- rbind(c(0, 0, 0), c(0.63, 0.63, 0.63), c(-0.63, -0.63, 0.63), c(-0.63, 0.63, -0.63), c(0.63, -0.63, -0.63)) * 1.6
sy <- c("C", "H", "F", "Cl", "Br")
mk <- function(X) gto_M(atom = lapply(1:5, function(i) list(sy[i], X[i, ])), basis = "sto-3g", verbose = 0)
m1 <- mk(xyz); m2 <- mk(xyz %*% diag(c(-1, 1, 1)))
stopifnot(!gto_is_same_mol(m1, m2), gto_is_same_mol(m1, m2, ignore_chiral = TRUE),
          gto_is_same_mol(m1, mk(xyz)))
''',
    },
    'pyscf.gto.search_ao_label': {
        'label': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
stopifnot(all(gto_search_ao_label(mol, "O 2p") == 2:4), all(gto_search_ao_label(mol, "H.*s") == 5:6),
          all(gto_search_ao_label(mol, c("O 1s", "H 1s")) == c(0, 5, 6)),
          all(gto_search_ao_label(mol, function(x) grepl("2s", x)) == 1))
''',
    },
    'pyscf.gto.tofile': {
        'filename': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
f <- tempfile(fileext = ".xyz")
writeLines("old", f)
s <- gto_tofile(mol, f)
l <- readLines(f)
stopifnot(l[1] == "2", length(l) == 4, paste(l, collapse = "\n") == s,
          abs(as.numeric(strsplit(trimws(l[4]), " +")[[1]][4]) - 0.74) < 1e-6)
''',
        'format': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
f <- tempfile(fileext = ".txt")
s <- gto_tofile(mol, f, format = "raw")
stopifnot(length(readLines(f)) == 2, s == gto_tostring(mol, "raw"))
gto_tofile(mol, f, format = "zmat")
stopifnot(length(readLines(f)) == 2)
r <- try(gto_tofile(mol, f), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.gto.tostring': {
        'format': r'''
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
r <- strsplit(gto_tostring(mol), "\n")[[1]]
x <- strsplit(gto_tostring(mol, "XYZ"), "\n")[[1]]
z <- strsplit(gto_tostring(mol, "zmat"), "\n")[[1]]
stopifnot(length(r) == 2, abs(as.numeric(strsplit(trimws(r[2]), " +")[[1]][4]) - 0.74) < 1e-6,
          length(x) == 4, x[1] == "2", all(x[3:4] == r), length(z) == 2, grepl("0.74", z[2]))
e <- try(gto_tostring(mol, "pdb"), silent = TRUE)
stopifnot(inherits(e, "try-error"))
''',
    },
    'pyscf.symm.check_symm': {
        'basis': r'''
mol <- gto_M(atom = "O 0 0 0; H1 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
atoms <- mol$`_atom`

stopifnot(!symm_check_given_symm("C2v", atoms),
          symm_check_given_symm("C2v", atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g")),
          !symm_check_given_symm("C2v", atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "6-31g")))
''',
    },
    'pyscf.symm.detect_symm': {
        'atoms': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
r <- symm_detect_symm(mol$`_atom`)
stopifnot(r[[1]] == "C2v", length(r[[2]]) == 3, all(dim(r[[3]]) == c(3, 3)))
r2 <- symm_detect_symm(list(list("N", c(0, 0, 0)), list("N", c(0, 0, 2))))
stopifnot(r2[[1]] == "Dooh", abs(r2[[2]][3] - 1) < 1e-12, abs(abs(r2[[3]][3, 3]) - 1) < 1e-8)
r3 <- symm_detect_symm(list(list("N", c(0, 0, 0)), list("N", c(2, 0, 0))))
stopifnot(abs(abs(r3[[3]][3, 1]) - 1) < 1e-8)
''',
        'basis': r'''
mol <- gto_M(atom = "O 0 0 0; H1 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
atoms <- mol$`_atom`

stopifnot(symm_detect_symm(atoms)[[1]] == "Cs",
          symm_detect_symm(atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g"))[[1]] == "C2v",
          symm_detect_symm(atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "6-31g"))[[1]] == "Cs")
''',
        'verbose': r'''
f <- tempfile(fileext = ".R")
writeLines(c(sprintf('suppressPackageStartupMessages(library(RPySCF, lib.loc = "%s"))', normalizePath(Sys.getenv("RPYSCF_LIB", "lib"))),
  'mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)',
  'v <- as.integer(commandArgs(TRUE)[1])',
  'cat("GROUP", symm_detect_symm(mol$`_atom`, verbose = v)[[1]], "\\n")'), f)
run <- function(v) system2(file.path(R.home("bin"), "Rscript"), c(f, v), stdout = TRUE, stderr = TRUE)
o5 <- run(5); o4 <- run(4); o0 <- run(0)
stopifnot(any(grepl("geometry tol", o5)), !any(grepl("geometry tol", o4)), length(o0) == 1,
          o0 == "GROUP C2v ", any(o5 == "GROUP C2v "))
''',
    },
    'pyscf.symm.label_orb_symm': {
        's': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
mo <- mf$mo_coeff
lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
k <- which(lab != lab[1])[1]
mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

S <- mol$intor_symmetric("int1e_ovlp")
stopifnot(identical(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo, s = S), lab))
''',
        'check': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
mo <- mf$mo_coeff
lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
k <- which(lab != lab[1])[1]
mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

r <- try(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix), silent = TRUE)
stopifnot(inherits(r, "try-error"))
l2 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, check = FALSE)
stopifnot(length(l2) == 7, all(l2[-1] == lab[-1]))
''',
        'tol': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
mo <- mf$mo_coeff
lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
k <- which(lab != lab[1])[1]
mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

l3 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, tol = 0.01)
stopifnot(length(l3) == 7)
r <- try(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, tol = 0.001), silent = TRUE)
stopifnot(inherits(r, "try-error"))
''',
    },
    'pyscf.symm.symmetrize_orb': {
        'check': r'''
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
mo <- mf$mo_coeff
lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
k <- which(lab != lab[1])[1]
mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

r <- try(symm_symmetrize_orb(mol, mix, check = TRUE), silent = TRUE)
stopifnot(inherits(r, "try-error"))
m2 <- symm_symmetrize_orb(mol, mix, check = FALSE)
stopifnot(all(dim(m2) == c(7, 7)))
l2 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, m2)
stopifnot(all(l2 == lab))
m3 <- symm_symmetrize_orb(mol, mix, orbsym = mol$irrep_id[match(lab, mol$irrep_name)], check = TRUE)
stopifnot(all(dim(m3) == c(7, 7)))
''',
    },
}

UNTESTED = {}

BASIS = {
    'pyscf.gto.M': {'ecp': 'source', 'pseudo': 'source', 'symmetry_subgroup': 'source'},
    'pyscf.M': {'ecp': 'source', 'pseudo': 'source', 'symmetry_subgroup': 'source'},
    'pyscf.gto.format_basis': {'sort_basis': 'source'},
    'pyscf.gto.basis.load': {'optimize': 'source'},
    'pyscf.gto.load': {'optimize': 'source'},
    'pyscf.gto.inter_distance': {'coords': 'source'},
    'pyscf.gto.ao_labels': {'base': 'source'},
    'pyscf.gto.cart_labels': {'base': 'source'},
    'pyscf.gto.sph_labels': {'base': 'source'},
    'pyscf.gto.spinor_labels': {'base': 'source', 'fmt': 'source'},
    'pyscf.gto.ao_loc_nr': {'cart': 'source'},
    'pyscf.gto.nao_nr': {'cart': 'source'},
    'pyscf.gto.npgto_nr': {'cart': 'source'},
    'pyscf.gto.ao_rotation_matrix': {'orientation': 'source'},
    'pyscf.gto.aoslice_by_atom': {'ao_loc': 'source'},
    'pyscf.gto.atom_mass_list': {'mass_table': 'source'},
    'pyscf.gto.atom_types': {'atoms': 'source', 'basis': 'source', 'magmom': 'source'},
    'pyscf.gto.cart2sph': {'c_tensor': 'source'},
    'pyscf.gto.classical_coulomb_energy': {'charges': 'source', 'coords': 'source'},
    'pyscf.gto.classify_ecp_pseudo': {'ecp': 'prose', 'pp': 'prose'},
    'pyscf.gto.condense_to_shell': {'mat': 'source'},
    'pyscf.gto.copy': {'deep': 'source'},
    'pyscf.gto.dyall_nuc_mod': {'nuc_charge': 'source', 'nucprop': 'source'},
    'pyscf.gto.filatov_nuc_mod': {'nuc_charge': 'source', 'nucprop': 'source'},
    'pyscf.gto.expand_etb': {'alpha': 'source', 'beta': 'source'},
    'pyscf.gto.extract_pgto_params': {'op': 'source'},
    'pyscf.gto.fakemol_for_cgtf_charge': {'coord': 'prose'},
    'pyscf.gto.fromfile': {'filename': 'source', 'format': 'prose'},
    'pyscf.gto.fromstring': {'string': 'prose', 'format': 'prose'},
    'pyscf.gto.get_overlap_cond': {'shls_slice': 'source'},
    'pyscf.gto.getints': {'ao_loc': 'source', 'cintopt': 'source'},
    'pyscf.gto.make_atm_env': {'atom': 'source', 'ptr': 'source', 'nuclear_model': 'source', 'nucprop': 'source'},
    'pyscf.gto.make_bas_env': {'basis_add': 'source', 'atom_id': 'source', 'ptr': 'source'},
    'pyscf.gto.make_ecp_env': {'atm_': 'source', 'ecp': 'source', 'pre_env': 'source'},
    'pyscf.gto.make_env': {'atoms': 'source', 'basis': 'source', 'pre_env': 'source', 'nucmod': 'source', 'nucprop': 'source'},
    'pyscf.gto.parse': {'symb': 'source'},
    'pyscf.gto.parse_ecp': {'string': 'source', 'symb': 'source'},
    'pyscf.gto.same_mol': {'ignore_chiral': 'source'},
    'pyscf.gto.search_ao_label': {'label': 'source'},
    'pyscf.gto.tofile': {'filename': 'source', 'format': 'prose'},
    'pyscf.gto.tostring': {'format': 'prose'},
    'pyscf.symm.check_symm': {'basis': 'prose'},
    'pyscf.symm.detect_symm': {'atoms': 'source', 'basis': 'source', 'verbose': 'source'},
    'pyscf.symm.label_orb_symm': {'s': 'source', 'check': 'source', 'tol': 'source'},
    'pyscf.symm.symmetrize_orb': {'check': 'source'},
}
