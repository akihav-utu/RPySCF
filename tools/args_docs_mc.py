"""Tested Rd argument texts for RPySCF help pages (mcscf / fci / mrpt / tdscf
group): arguments that PySCF 2.15.0 does not document. Written from the PySCF
source; each text in TEXTS was checked by the R test in TESTS (RPySCF wrappers),
collected and run in args_tests_mc.R. Rd text (roxygen @noMd), keys are Python
argument names. BASIS: "prose" = content taken from PySCF help prose,
"source" = reconstructed from the source code.
"""

TEXTS = {
    'pyscf.fci.FCIvector': {
        'shape': 'Integer vector of the array dimensions, e.g. \\code{c(4L, 4L)} for a matrix of FCI coefficients (alpha strings in rows, beta strings in columns). The values must be R integers: a double vector such as \\code{c(4, 4)} raises an error.',
        'dtype': 'Character. Element type of the array as a NumPy type name, e.g. \\code{"float64"} (real) or \\code{"complex128"} (complex; the result arrives in R as a complex matrix).',
        'buffer': 'Data that fill the array: a numeric (or complex) R \\code{array}, e.g. \\code{array(c(1, 2, 3, 4))}, which must hold at least \\code{prod(shape)} values after \\code{offset}; a plain vector such as \\code{c(1, 2, 3, 4)} is not accepted (it is passed as a list). With \\code{NULL} the array contents are uninitialised (arbitrary).',
        'offset': 'Integer. Offset in bytes of the first element within \\code{buffer}; one \\code{"float64"} value takes 8 bytes, so \\code{8L} skips the first value.',
        'strides': 'Integer vector with the step in bytes between neighbouring elements along each dimension, used when reading \\code{buffer}; e.g. \\code{c(8L, 16L)} reads a 2 x 2 \\code{"float64"} array column by column.',
        'order': 'Character, \\code{"C"} (row-major: the last index runs fastest) or \\code{"F"} (column-major, as in R): memory layout in which \\code{buffer} is read.',
    },
    'pyscf.fci.SCIvector': {
        'shape': 'Integer vector of the array dimensions, e.g. \\code{c(4L, 4L)} for a matrix of selected-CI coefficients (alpha strings in rows, beta strings in columns). The values must be R integers: a double vector such as \\code{c(4, 4)} raises an error.',
        'dtype': 'Character. Element type of the array as a NumPy type name, e.g. \\code{"float64"} (real) or \\code{"complex128"} (complex; the result arrives in R as a complex matrix).',
        'buffer': 'Data that fill the array: a numeric (or complex) R \\code{array}, e.g. \\code{array(c(1, 2, 3, 4))}, which must hold at least \\code{prod(shape)} values after \\code{offset}; a plain vector such as \\code{c(1, 2, 3, 4)} is not accepted (it is passed as a list). With \\code{NULL} the array contents are uninitialised (arbitrary).',
        'offset': 'Integer. Offset in bytes of the first element within \\code{buffer}; one \\code{"float64"} value takes 8 bytes, so \\code{8L} skips the first value.',
        'strides': 'Integer vector with the step in bytes between neighbouring elements along each dimension, used when reading \\code{buffer}; e.g. \\code{c(8L, 16L)} reads a 2 x 2 \\code{"float64"} array column by column.',
        'order': 'Character, \\code{"C"} (row-major: the last index runs fastest) or \\code{"F"} (column-major, as in R): memory layout in which \\code{buffer} is read.',
    },
    'pyscf.fci.spin_square': {
        'fcivec': 'CI coefficient matrix of the wavefunction (alpha strings in rows, beta strings in columns), e.g. the CI vector from an FCI solver or \\code{mc$ci} of a CASCI/CASSCF object. Returns a list: the expectation value of S^2 and the multiplicity 2S + 1.',
        'norb': 'Integer. Number of (active) orbitals spanned by \\code{fcivec}.',
        'nelec': 'Number of electrons in the orbitals of \\code{fcivec}: one integer (split into alpha and beta electrons, with the extra electron alpha for an odd number) or an integer vector \\code{c(nalpha, nbeta)}.',
        'mo_coeff': 'Orbital coefficients of the alpha and beta orbitals of \\code{fcivec} (AOs in rows, the \\code{norb} orbitals in columns): a list of two matrices (alpha, beta) or one matrix for both. Only their overlaps enter (computed with \\code{ovlp}), which matters when alpha and beta orbitals differ (UHF-based CI). \\code{NULL} means orthonormal, identical alpha and beta orbitals.',
        'ovlp': 'AO overlap matrix used to compute the overlaps of the orbitals in \\code{mo_coeff} (e.g. \\code{mol$intor_symmetric("int1e_ovlp")}); a number instead of a matrix means the AO basis is treated as orthonormal (overlaps \\code{t(Ca) \\%*\\% Cb}).',
        'fcisolver': 'FCI solver object (e.g. from \\code{\\link{fci_solver}}) whose \\code{make_rdm12s} method gives the 1- and 2-particle density matrices of \\code{fcivec}; \\code{NULL} uses the general (spin-unrestricted) FCI code.',
    },
    'pyscf.mcscf.approx_hessian': {
        'with_df': 'Density-fitting object (e.g. from \\code{\\link{df_DF}}) whose 3-index integrals are used for the approximate orbital Hessian. With \\code{NULL}, the DF object of the SCF object of \\code{casscf} is reused if it has one and its auxiliary basis matches \\code{auxbasis}, otherwise a new one is built for \\code{casscf$mol}. Not used when \\code{casscf} is a CASCI object or already uses density fitting (the object is returned unchanged).',
    },
    'pyscf.mcscf.cas_natorb': {
        'casscf': 'A CASSCF or CASCI object (e.g. from \\code{\\link{mcscf_CASSCF}}) with spin-restricted orbitals (one \\code{mo_coeff} matrix); its active orbitals are turned into natural orbitals. Returns a list: orbitals, CI vector in the new orbitals and orbital occupations. A UHF-based object (\\code{\\link{mcscf_UCASSCF}}) raises an error.',
        'mo_coeff': 'Orbital coefficient matrix (AOs in rows) whose active columns are rotated to natural orbitals; \\code{NULL} uses \\code{casscf$mo_coeff}. A list of two matrices (alpha, beta) raises an error.',
        'ci': 'Active-space CI vector belonging to \\code{mo_coeff}, from which the active one-particle density matrix is built; it is returned transformed to the natural orbitals. \\code{NULL} uses \\code{casscf$ci}.',
        'sort': 'Logical. If \\code{TRUE}, the active natural orbitals are ordered by decreasing occupation across all irreps; if \\code{FALSE}, for a molecule with symmetry they are grouped by irrep (decreasing occupation within each irrep).',
    },
    'pyscf.mcscf.caslst_by_irrep': {
        'mo_coeff': 'Orbital coefficient matrix (AOs in rows, e.g. \\code{mf$mo_coeff}) of a molecule built with \\code{symmetry = TRUE}; the irrep of each column is determined from the orbitals, and the active orbitals are chosen among these columns by irrep.',
    },
    'pyscf.mcscf.get_fock': {
        'casscf': 'A CASSCF or CASCI object with spin-restricted orbitals (one \\code{mo_coeff} matrix); the generalized Fock matrix in the AO basis is built from its core and active density. A UHF-based object (\\code{\\link{mcscf_UCASSCF}}) raises an error.',
        'mo_coeff': 'Orbital coefficient matrix (AOs in rows); \\code{NULL} uses \\code{casscf$mo_coeff}. A list of two matrices (alpha, beta) raises an error.',
        'ci': 'Active-space CI vector used for the active density; \\code{NULL} uses \\code{casscf$ci}.',
    },
    'pyscf.mcscf.make_rdm1s': {
        'casscf': 'A CASSCF or CASCI object (spin-restricted or UHF-based) after a calculation; its alpha and beta one-particle density matrices in the AO basis are returned as a list of two matrices.',
        'mo_coeff': 'Orbital coefficients (a matrix, or for UHF-based objects a list of two matrices); \\code{NULL} uses \\code{casscf$mo_coeff}.',
        'ci': 'Active-space CI vector; \\code{NULL} uses \\code{casscf$ci}.',
    },
    'pyscf.mcscf.map2hf': {
        'casscf': 'A CASSCF or CASCI object after a calculation; its \\code{mo_coeff} is compared with \\code{mf_mo}. Returns an integer matrix of 0-based index pairs (CAS orbital, reference orbital) whose overlap exceeds \\code{tol} in absolute value.',
        'mf_mo': 'Reference orbital coefficient matrix (AOs in rows) to compare with; \\code{NULL} uses the orbitals of the SCF object of \\code{casscf} (\\code{casscf$`_scf`$mo_coeff}).',
        'base': 'Integer, 0 or 1: index origin of the orbital pairs written to the log (at \\code{verbose} 4 or higher); the returned matrix is always 0-based.',
    },
    'pyscf.mcscf.sort_mo_by_irrep': {
        'mo_coeff': 'Orbital coefficient matrix (AOs in rows, e.g. \\code{mf$mo_coeff}) of a molecule built with \\code{symmetry = TRUE}; the irrep of each column is determined from the orbitals. Returns the same columns reordered as core, active (chosen by irrep), virtual.',
    },
    'pyscf.mcscf.spin_square': {
        'casscf': 'A CASCI or CASSCF object after a calculation. Spin-restricted: <S^2> of the active-space CI vector alone. UHF-based (\\code{\\link{mcscf_UCASSCF}}, \\code{\\link{mcscf_UCASCI}}): core and active contributions, including the overlap of alpha and beta orbitals. Returns a list: <S^2> and the multiplicity 2S + 1.',
        'mo_coeff': 'Used only for UHF-based objects: a list of two orbital coefficient matrices (alpha, beta); \\code{NULL} uses \\code{casscf$mo_coeff}. Ignored for spin-restricted objects.',
        'ci': 'CI vector of the active space (for UHF-based objects also a list of CI vectors, one value per state is then returned); \\code{NULL} uses \\code{casscf$ci}.',
        'ovlp': 'Used only for UHF-based objects: AO overlap matrix; \\code{NULL} uses the overlap matrix of the SCF object (\\code{casscf$`_scf`$get_ovlp()}). Ignored for spin-restricted objects.',
    },
    'pyscf.mcscf.state_average': {
        'casscf': 'A CASSCF or CASCI object. A new state-averaged object is returned and \\code{casscf} itself is not modified (\\code{\\link{mcscf_state_average_}} modifies it in place).',
        'wfnsym': 'Symmetry of the states to average (irrep name such as \\code{"Ag"} or irrep ID), for a molecule with symmetry; it becomes \\code{wfnsym} of the state-average FCI solver. \\code{NULL} keeps the \\code{wfnsym} of \\code{casscf$fcisolver}.',
    },
    'pyscf.mcscf.state_average_': {
        'wfnsym': 'Symmetry of the states to average (irrep name such as \\code{"Ag"} or irrep ID), for a molecule with symmetry; it becomes \\code{wfnsym} of the state-average FCI solver. \\code{NULL} keeps the \\code{wfnsym} of \\code{casscf$fcisolver}.',
        'casscf': 'A CASSCF or CASCI object; it is changed in place into the state-averaged object, which is also returned (\\code{\\link{mcscf_state_average}} returns a new object instead).',
    },
    'pyscf.mcscf.state_average_mix': {
        'casscf': 'A CASSCF or CASCI object. A new object averaging over the states of all solvers in \\code{fcisolvers} is returned; \\code{casscf} itself is not modified.',
        'fcisolvers': 'List of FCI solver objects (e.g. from \\code{\\link{fci_solver}}), for example with different \\code{spin} or \\code{wfnsym}; each contributes \\code{nroots} states, in list order. The total number of states must equal \\code{length(weights)}, otherwise an error is raised.',
    },
    'pyscf.mcscf.state_average_mix_': {
        'casscf': 'A CASSCF or CASCI object; it is changed in place into an object averaging over the states of all solvers in \\code{fcisolvers}, which is also returned.',
        'fcisolvers': 'List of FCI solver objects (e.g. from \\code{\\link{fci_solver}}), for example with different \\code{spin} or \\code{wfnsym}; each contributes \\code{nroots} states, in list order. The total number of states must equal \\code{length(weights)}, otherwise an error is raised.',
    },
    'pyscf.mcscf.state_specific_': {
        'casscf': 'A CASSCF or CASCI object, modified in place and returned: its \\code{fcisolver} is replaced by a solver that targets root \\code{state} (0-based). If its solver is state-averaged, the state averaging is undone instead.',
        'wfnsym': 'Symmetry of the targeted state (irrep name such as \\code{"Ag"} or irrep ID), for a molecule with symmetry; set as \\code{wfnsym} of the new solver. \\code{NULL} keeps the solver\'s \\code{wfnsym}.',
    },
    'pyscf.mrpt.NEVPT': {
        'mc': 'A converged CASCI or CASSCF object, e.g. \\code{mcscf_CASSCF(mf, 4, 4)$run()}; its orbitals, CI vector and settings are copied into the NEVPT2 object.',
        'density_fit': 'Logical. Has an effect only when \\code{mc} is a density-fitted CASSCF/CASCI object whose SCF object also uses density fitting (e.g. from \\code{\\link{mcscf_DFCASSCF}}, or from \\code{\\link{mcscf_CASSCF}} applied to a density-fitted SCF object): \\code{TRUE} then builds the NEVPT2 integrals from these 3-index integrals if PySCF finds enough memory, \\code{FALSE} uses exact 4-index integrals. The memory check needs Linux or the Python package psutil; without it the exact integrals are always used. A density-fitted \\code{mc} built on a non-DF SCF object makes \\code{$kernel()} fail whatever the value.',
    },
    'pyscf.tddft.TDGHF': {
        'frozen': 'Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \\code{n} freezes the \\code{n} lowest spin orbitals, e.g. \\code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \\code{list(0L)}), freezes those. A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tddft.TDGKS': {
        'frozen': 'Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \\code{n} freezes the \\code{n} lowest spin orbitals, e.g. \\code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \\code{list(0L)}), freezes those. A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tddft.TDRHF': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \\code{c(0L, 1L)}) or a list (e.g. \\code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \\code{NULL} freezes none.',
    },
    'pyscf.tddft.TDRKS': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \\code{c(0L, 1L)}) or a list (e.g. \\code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \\code{NULL} freezes none.',
    },
    'pyscf.tddft.TDUHF': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \\code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \\code{$kernel()} fails). A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tddft.TDUKS': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \\code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \\code{$kernel()} fails). A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDGHF': {
        'frozen': 'Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \\code{n} freezes the \\code{n} lowest spin orbitals, e.g. \\code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \\code{list(0L)}), freezes those. A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDGKS': {
        'frozen': 'Spin orbitals excluded from the excitation space (generalized orbitals, two per spatial orbital): an integer \\code{n} freezes the \\code{n} lowest spin orbitals, e.g. \\code{2L} for the lowest spatial orbital with both spins; a vector of 0-based spin-orbital indices of length 2 or more, or a list (e.g. \\code{list(0L)}), freezes those. A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDRHF': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \\code{c(0L, 1L)}) or a list (e.g. \\code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDRKS': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest orbitals; a vector of 0-based orbital indices of length 2 or more (e.g. \\code{c(0L, 1L)}) or a list (e.g. \\code{list(0L)} for a single orbital) freezes those orbitals. A single number is always read as a count, not as an index. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDUHF': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \\code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \\code{$kernel()} fails). A single number is always read as a count. \\code{NULL} freezes none.',
    },
    'pyscf.tdscf.TDUKS': {
        'frozen': 'Orbitals excluded from the excitation space: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; a vector (length 2 or more) or list of 0-based indices freezes those orbitals for both spins; a list of two such index sets, e.g. \\code{list(c(0L, 1L), c(0L, 1L))}, gives alpha and beta indices separately, but both must have the same length (otherwise \\code{$kernel()} fails). A single number is always read as a count. \\code{NULL} freezes none.',
    },
}

TESTS = {
    'pyscf.fci.FCIvector': {
        'shape': 'v <- fci_FCIvector(c(2L, 3L), buffer = array(as.numeric(1:6)))\nstopifnot(identical(dim(v), c(2L, 3L)))\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nstopifnot(err(fci_FCIvector(c(2, 3))))',
        'dtype': 'v <- fci_FCIvector(c(2L, 2L), dtype = "complex128", buffer = array(complex(real = 1:4, imaginary = 1)))\nstopifnot(is.complex(v), Im(v[1, 1]) == 1)\nw <- fci_FCIvector(c(2L, 2L), dtype = "float64", buffer = array(c(1, 2, 3, 4)))\nstopifnot(is.double(w), !is.complex(w))',
        'buffer': 'v <- fci_FCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)))\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2, byrow = TRUE)))\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nstopifnot(err(fci_FCIvector(c(2L, 2L), buffer = c(1, 2, 3, 4))))\nstopifnot(err(fci_FCIvector(c(2L, 2L), buffer = array(c(1, 2, 3)))))\nstopifnot(identical(dim(fci_FCIvector(c(2L, 2L))), c(2L, 2L)))',
        'offset': 'v <- fci_FCIvector(c(2L, 2L), buffer = array(c(0, 1, 2, 3, 4)), offset = 8L)\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2, byrow = TRUE)))',
        'strides': 'v <- fci_FCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), strides = c(8L, 16L))\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2)))',
        'order': 'vc <- fci_FCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), order = "C")\nvf <- fci_FCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), order = "F")\nstopifnot(all(vc == matrix(1:4, 2, byrow = TRUE)), all(vf == matrix(1:4, 2)))',
    },
    'pyscf.fci.SCIvector': {
        'shape': 'v <- fci_SCIvector(c(2L, 3L), buffer = array(as.numeric(1:6)))\nstopifnot(identical(dim(v), c(2L, 3L)))\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nstopifnot(err(fci_SCIvector(c(2, 3))))',
        'dtype': 'v <- fci_SCIvector(c(2L, 2L), dtype = "complex128", buffer = array(complex(real = 1:4, imaginary = 1)))\nstopifnot(is.complex(v), Im(v[1, 1]) == 1)\nw <- fci_SCIvector(c(2L, 2L), dtype = "float64", buffer = array(c(1, 2, 3, 4)))\nstopifnot(is.double(w), !is.complex(w))',
        'buffer': 'v <- fci_SCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)))\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2, byrow = TRUE)))\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nstopifnot(err(fci_SCIvector(c(2L, 2L), buffer = c(1, 2, 3, 4))))\nstopifnot(err(fci_SCIvector(c(2L, 2L), buffer = array(c(1, 2, 3)))))\nstopifnot(identical(dim(fci_SCIvector(c(2L, 2L))), c(2L, 2L)))',
        'offset': 'v <- fci_SCIvector(c(2L, 2L), buffer = array(c(0, 1, 2, 3, 4)), offset = 8L)\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2, byrow = TRUE)))',
        'strides': 'v <- fci_SCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), strides = c(8L, 16L))\nstopifnot(all(v == matrix(c(1, 2, 3, 4), 2)))',
        'order': 'vc <- fci_SCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), order = "C")\nvf <- fci_SCIvector(c(2L, 2L), buffer = array(c(1, 2, 3, 4)), order = "F")\nstopifnot(all(vc == matrix(1:4, 2, byrow = TRUE)), all(vf == matrix(1:4, 2)))',
    },
    'pyscf.fci.spin_square': {
        'fcivec': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\nr <- fci_spin_square(ci, 4L, 2L)\nstopifnot(abs(r[[1]]) < 1e-8, abs(r[[2]] - 1) < 1e-8)\n# a triplet (two alpha electrons)\nsv <- fci_solver(mol, singlet = FALSE)\nh1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff\neri <- ao2mo_kernel(mol, mf$mo_coeff)\nres <- sv$kernel(h1, eri, 4L, c(2L, 0L))\nrt <- fci_spin_square(res[[2]], 4L, c(2L, 0L))\nstopifnot(abs(rt[[1]] - 2) < 1e-8, abs(rt[[2]] - 3) < 1e-8)',
        'norb': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nstopifnot(abs(fci_spin_square(ci, 4L, 2L)[[1]]) < 1e-8)\nstopifnot(err(fci_spin_square(ci, 3L, 2L)))',
        'nelec': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\na <- fci_spin_square(ci, 4L, 2L); b <- fci_spin_square(ci, 4L, c(1L, 1L))\nstopifnot(all.equal(unlist(a), unlist(b)))\n# 3 electrons -> (2, 1): doublet\nmol3 <- gto_M(atom = "H 0 0 0; H 0 0 0.74; H 0 0 1.48", basis = "sto-3g", spin = 1L, verbose = 0L)\nm3 <- scf_ROHF(mol3)$run(); c3 <- mcscf_CASCI(m3, 3L, 3L)$run()\nstopifnot(identical(dim(c3$ci), c(3L, 3L)))\nr3 <- fci_spin_square(c3$ci, 3L, 3L)\nstopifnot(abs(r3[[1]] - 0.75) < 1e-8)\n# 3 electrons in 4 orbitals: (2 alpha, 1 beta) gives a 6 x 4 CI matrix\nh1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff\neri <- ao2mo_kernel(mol, mf$mo_coeff); sv <- fci_solver(mol, singlet = FALSE)\nc4 <- sv$kernel(h1, eri, 4L, 3L)[[2]]\nstopifnot(identical(dim(c4), c(6L, 4L)))\nstopifnot(abs(fci_spin_square(c4, 4L, 3L)[[1]] - fci_spin_square(c4, 4L, c(2L, 1L))[[1]]) < 1e-10)',
        'mo_coeff': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\nS <- mol$intor_symmetric("int1e_ovlp"); C <- mf$mo_coeff\nr0 <- fci_spin_square(ci, 4L, 2L)\nr1 <- fci_spin_square(ci, 4L, 2L, mo_coeff = list(C, C), ovlp = S)\nr2 <- fci_spin_square(ci, 4L, 2L, mo_coeff = C, ovlp = S)\nstopifnot(abs(r0[[1]] - r1[[1]]) < 1e-8, abs(r1[[1]] - r2[[1]]) < 1e-8)\n# different alpha and beta orbitals change <S^2>\nCb <- C[, c(2, 1, 3, 4)]\nr3 <- fci_spin_square(ci, 4L, 2L, mo_coeff = list(C, Cb), ovlp = S)\nstopifnot(abs(r3[[1]] - r0[[1]]) > 1e-3)',
        'ovlp': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\nS <- mol$intor_symmetric("int1e_ovlp"); C <- mf$mo_coeff\nrS <- fci_spin_square(ci, 4L, 2L, mo_coeff = list(C, C), ovlp = S)\nr1 <- fci_spin_square(ci, 4L, 2L, mo_coeff = list(C, C), ovlp = 1)\nstopifnot(abs(rS[[1]]) < 1e-8, abs(r1[[1]] - rS[[1]]) > 1e-3)\nO <- qr.Q(qr(matrix(rnorm(16), 4)))\nrO <- fci_spin_square(ci, 4L, 2L, mo_coeff = list(O, O), ovlp = 1)\nstopifnot(abs(rO[[1]]) < 1e-8)',
        'fcisolver': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ncas <- mcscf_CASCI(mf, 4L, 2L)$run()\nci <- cas$ci\ns <- fci_solver(mol)\nr0 <- fci_spin_square(ci, 4L, 2L); r1 <- fci_spin_square(ci, 4L, 2L, fcisolver = s)\nstopifnot(all.equal(unlist(r0), unlist(r1)))\ndummy <- reticulate::py_run_string("class Bad:\\n    def make_rdm12s(self, *a):\\n        raise RuntimeError(\'used\')\\n")$Bad()\nm <- try(fci_spin_square(ci, 4L, 2L, fcisolver = dummy), silent = TRUE)\nstopifnot(inherits(m, "try-error"), grepl("used", m))',
    },
    'pyscf.mcscf.approx_hessian': {
        'with_df': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\ndfo <- df_DF(mol, auxbasis = "weigend")\nmc <- mcscf_approx_hessian(mcscf_CASSCF(mf, 2L, 2L), with_df = dfo)\nstopifnot(reticulate::py_id(mc$with_df) == reticulate::py_id(dfo))\ne_ref <- mcscf_CASSCF(mf, 2L, 2L)$kernel()[[1]]\nstopifnot(abs(mc$kernel()[[1]] - e_ref) < 1e-7)\nmc0 <- mcscf_approx_hessian(mcscf_CASSCF(mf, 2L, 2L))\nstopifnot(reticulate::py_id(mc0$with_df) != reticulate::py_id(dfo))\nmfd <- scf_RHF(mol)$density_fit()$run()\nmcd <- mcscf_approx_hessian(mcscf_CASSCF(mfd, 2L, 2L))\nstopifnot(reticulate::py_id(mcd$with_df) == reticulate::py_id(mfd$with_df))\nci <- mcscf_CASCI(mf, 2L, 2L)\nstopifnot(reticulate::py_id(mcscf_approx_hessian(ci, with_df = dfo)) == reticulate::py_id(ci))',
    },
    'pyscf.mcscf.cas_natorb': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nr <- mcscf_cas_natorb(mc)\nstopifnot(length(r) == 3L, abs(sum(r[[3]]) - 2) < 1e-8, all(r[[3]] >= -1e-12))\numf <- scf_UHF(mol)$run(); uc <- mcscf_UCASSCF(umf, 2L, 2L)$run()\nstopifnot(err(mcscf_cas_natorb(uc)))',
        'mo_coeff': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\na <- mcscf_cas_natorb(mc); b <- mcscf_cas_natorb(mc, mo_coeff = mc$mo_coeff)\nstopifnot(max(abs(a[[3]] - b[[3]])) < 1e-10, max(abs(abs(a[[1]]) - abs(b[[1]]))) < 1e-8)\nstopifnot(err(mcscf_cas_natorb(mc, mo_coeff = list(mc$mo_coeff, mc$mo_coeff))))',
        'ci': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\na <- mcscf_cas_natorb(mc); b <- mcscf_cas_natorb(mc, ci = mc$ci)\nstopifnot(max(abs(a[[3]] - b[[3]])) < 1e-10)\nhf <- matrix(c(1, 0, 0, 0), 2)  # closed-shell determinant\nh <- mcscf_cas_natorb(mc, ci = hf)\nstopifnot(max(abs(h[[3]] - c(2, 0, 0, 0))) < 1e-8)',
        'sort': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, verbose = 0L)\nmf <- scf_RHF(n2)$run()\nmc <- mcscf_CASSCF(mf, 6L, 6L)$run()\no0 <- mcscf_cas_natorb(mc, sort = FALSE)[[3]][5:10]\no1 <- mcscf_cas_natorb(mc, sort = TRUE)[[3]][5:10]\nstopifnot(all(diff(o1) <= 1e-10), any(diff(o0) > 1e-6))\nstopifnot(max(abs(sort(o0) - sort(o1))) < 1e-8)',
    },
    'pyscf.mcscf.caslst_by_irrep': {
        'mo_coeff': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, verbose = 0L)\nmf <- scf_RHF(n2)$run()\nsel <- list(E1gx = 1L, E1gy = 1L, A1u = 1L, E1ux = 1L)\nmc <- mcscf_CASSCF(mf, 4L, 4L)\nC <- mf$mo_coeff\nsym <- symm_label_orb_symm(n2, n2$irrep_name, n2$symm_orb, C)\nl <- mcscf_caslst_by_irrep(mc, C, sel, cas_irrep_ncore = list(A1g = 3L, A1u = 2L))\nstopifnot(length(l) == 4L, setequal(sym[l], names(sel)))\nl0 <- mcscf_caslst_by_irrep(mc, C, sel, cas_irrep_ncore = list(A1g = 3L, A1u = 2L), base = 0L)\nstopifnot(all(l0 == l - 1L))',
    },
    'pyscf.mcscf.get_fock': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nf <- mcscf_get_fock(mc)\nstopifnot(identical(dim(f), c(4L, 4L)), max(abs(f - t(f))) < 1e-10)\nuc <- mcscf_UCASSCF(scf_UHF(mol)$run(), 2L, 2L)$run()\nstopifnot(err(mcscf_get_fock(uc)))',
        'mo_coeff': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nf0 <- mcscf_get_fock(mc); f1 <- mcscf_get_fock(mc, mo_coeff = mc$mo_coeff)\nstopifnot(max(abs(f0 - f1)) < 1e-10)\nf2 <- mcscf_get_fock(mc, mo_coeff = mc$mo_coeff[, c(2, 1, 3, 4)])\nstopifnot(max(abs(f0 - f2)) > 1e-3)\nstopifnot(err(mcscf_get_fock(mc, mo_coeff = list(mc$mo_coeff, mc$mo_coeff))))',
        'ci': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nf0 <- mcscf_get_fock(mc); f1 <- mcscf_get_fock(mc, ci = mc$ci)\nf2 <- mcscf_get_fock(mc, ci = matrix(c(1, 0, 0, 0), 2))\nstopifnot(max(abs(f0 - f1)) < 1e-10, max(abs(f0 - f2)) > 1e-4)',
    },
    'pyscf.mcscf.make_rdm1s': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nS <- mol$intor_symmetric("int1e_ovlp")\nd <- mcscf_make_rdm1s(mc)\nstopifnot(length(d) == 2L, abs(sum(d[[1]] * S) - 1) < 1e-8, max(abs(d[[1]] - d[[2]])) < 1e-8)\nh3 <- gto_M(atom = "H 0 0 0; H 0 0 0.74; H 0 0 1.48", basis = "sto-3g", spin = 1L, verbose = 0L)\nuc <- mcscf_UCASSCF(scf_UHF(h3)$run(), 3L, 3L)$run()\ndu <- mcscf_make_rdm1s(uc); S3 <- h3$intor_symmetric("int1e_ovlp")\nstopifnot(abs(sum(du[[1]] * S3) - 2) < 1e-6, abs(sum(du[[2]] * S3) - 1) < 1e-6)',
        'mo_coeff': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nS <- mol$intor_symmetric("int1e_ovlp")\nd0 <- mcscf_make_rdm1s(mc); d1 <- mcscf_make_rdm1s(mc, mo_coeff = mc$mo_coeff)\nstopifnot(max(abs(d0[[1]] - d1[[1]])) < 1e-10)\nd2 <- mcscf_make_rdm1s(mc, mo_coeff = mc$mo_coeff[, c(2, 1, 3, 4)])\nstopifnot(max(abs(d0[[1]] - d2[[1]])) > 1e-3)\nh3 <- gto_M(atom = "H 0 0 0; H 0 0 0.74; H 0 0 1.48", basis = "sto-3g", spin = 1L, verbose = 0L)\nuc <- mcscf_UCASSCF(scf_UHF(h3)$run(), 3L, 3L)$run()\nu0 <- mcscf_make_rdm1s(uc); u1 <- mcscf_make_rdm1s(uc, mo_coeff = uc$mo_coeff)\nstopifnot(max(abs(u0[[1]] - u1[[1]])) < 1e-10, max(abs(u0[[2]] - u1[[2]])) < 1e-10)',
        'ci': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nd0 <- mcscf_make_rdm1s(mc); d1 <- mcscf_make_rdm1s(mc, ci = mc$ci)\nd2 <- mcscf_make_rdm1s(mc, ci = matrix(c(1, 0, 0, 0), 2))\nC1 <- mc$mo_coeff[, 1]\nstopifnot(max(abs(d0[[1]] - d1[[1]])) < 1e-10, max(abs(d2[[1]] - outer(C1, C1))) < 1e-8)',
    },
    'pyscf.mcscf.map2hf': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\np <- mcscf_map2hf(mc)\nstopifnot(is.matrix(p), ncol(p) == 2L, all(p >= 0), all(p < 4))\nS <- mol$intor_symmetric("int1e_ovlp"); O <- t(mc$mo_coeff) %*% S %*% mf$mo_coeff\nstopifnot(all(abs(O[p + 1L]) > 0.4), sum(abs(O) > 0.4) == nrow(p))',
        'mf_mo': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\np0 <- mcscf_map2hf(mc); p1 <- mcscf_map2hf(mc, mf_mo = mf$mo_coeff)\nstopifnot(identical(p0, p1))\np2 <- mcscf_map2hf(mc, mf_mo = mc$mo_coeff)\nstopifnot(all(p2[, 1] == p2[, 2]), nrow(p2) == 4L)',
        'base': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nstopifnot(identical(mcscf_map2hf(mc, base = 0L), mcscf_map2hf(mc, base = 1L)))\nmc$verbose <- 4L; f <- tempfile(); mc$stdout <- reticulate::import_builtins()$open(f, "w")\ninvisible(mcscf_map2hf(mc, base = 1L)); mc$stdout$flush()\ntxt <- readLines(f); stopifnot(any(grepl("mo_coeff-hf>  1 ", txt, fixed = TRUE)))\nstopifnot(min(mcscf_map2hf(mc, base = 1L)) == 0L)',
    },
    'pyscf.mcscf.sort_mo_by_irrep': {
        'mo_coeff': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, verbose = 0L)\nmf <- scf_RHF(n2)$run()\nsel <- list(E1gx = 1L, E1gy = 1L, A1u = 1L, E1ux = 1L)\nmc <- mcscf_CASSCF(mf, 4L, 4L)\nC <- mf$mo_coeff\nmo <- mcscf_sort_mo_by_irrep(mc, C, sel, cas_irrep_ncore = list(A1g = 3L, A1u = 2L))\nsym <- symm_label_orb_symm(n2, n2$irrep_name, n2$symm_orb, mo)\nstopifnot(identical(dim(mo), dim(C)), setequal(sym[6:9], names(sel)))\nstopifnot(isTRUE(all.equal(sort(abs(colSums(mo))), sort(abs(colSums(C))))))',
    },
    'pyscf.mcscf.spin_square': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nr <- mcscf_spin_square(mc)\nstopifnot(abs(r[[1]]) < 1e-8, abs(r[[2]] - 1) < 1e-8)\no2 <- gto_M(atom = "O 0 0 0; O 0 0 1.2", basis = "sto-3g", spin = 2L, verbose = 0L)\numf <- scf_UHF(o2)$run(); uc <- mcscf_UCASSCF(umf, 4L, 6L)$run()\nru <- mcscf_spin_square(uc)\nstopifnot(ru[[1]] > 2, abs(ru[[2]] - (2 * (sqrt(ru[[1]] + 0.25) - 0.5) + 1)) < 1e-10)',
        'mo_coeff': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nr0 <- mcscf_spin_square(mc)\nr1 <- mcscf_spin_square(mc, mo_coeff = matrix(0, 4, 4))\nstopifnot(identical(r0, r1))\no2 <- gto_M(atom = "O 0 0 0; O 0 0 1.2", basis = "sto-3g", spin = 2L, verbose = 0L)\numf <- scf_UHF(o2)$run(); uc <- mcscf_UCASSCF(umf, 4L, 6L)$run()\na <- mcscf_spin_square(uc); b <- mcscf_spin_square(uc, mo_coeff = uc$mo_coeff)\nstopifnot(abs(a[[1]] - b[[1]]) < 1e-10)\nmo <- uc$mo_coeff; c2 <- mcscf_spin_square(uc, mo_coeff = list(mo[[1]], mo[[1]]))\nstopifnot(abs(c2[[1]] - a[[1]]) > 1e-4)',
        'ci': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nr0 <- mcscf_spin_square(mc); r1 <- mcscf_spin_square(mc, ci = mc$ci)\nstopifnot(abs(r0[[1]] - r1[[1]]) < 1e-12)\ntrip <- matrix(c(0, 1, -1, 0), 2) / sqrt(2)\nstopifnot(abs(mcscf_spin_square(mc, ci = trip)[[1]] - 2) < 1e-8)\no2 <- gto_M(atom = "O 0 0 0; O 0 0 1.2", basis = "sto-3g", spin = 2L, verbose = 0L)\numf <- scf_UHF(o2)$run(); uc <- mcscf_UCASSCF(umf, 4L, 6L)$run()\nm <- mcscf_spin_square(uc, ci = list(uc$ci, uc$ci))\nstopifnot(length(m[[1]]) == 2L, abs(m[[1]][1] - mcscf_spin_square(uc)[[1]]) < 1e-10)',
        'ovlp': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nstopifnot(identical(mcscf_spin_square(mc), mcscf_spin_square(mc, ovlp = diag(4))))\no2 <- gto_M(atom = "O 0 0 0; O 0 0 1.2", basis = "sto-3g", spin = 2L, verbose = 0L)\numf <- scf_UHF(o2)$run(); uc <- mcscf_UCASSCF(umf, 4L, 6L)$run()\nS <- o2$intor_symmetric("int1e_ovlp")\na <- mcscf_spin_square(uc); b <- mcscf_spin_square(uc, ovlp = S)\nc2 <- mcscf_spin_square(uc, ovlp = diag(nrow(S)))\nstopifnot(abs(a[[1]] - b[[1]]) < 1e-10, abs(c2[[1]] - a[[1]]) > 1e-4)',
    },
    'pyscf.mcscf.state_average': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)\nsa <- mcscf_state_average(mc, c(0.5, 0.5))\nstopifnot(reticulate::py_id(sa) != reticulate::py_id(mc))\nstopifnot(!grepl("StateAverage", class(mc)[1]), grepl("StateAverage", class(sa)[1]))\nsa$kernel(); stopifnot(length(sa$e_states) == 2L)',
        'wfnsym': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = "D2h", verbose = 0L)\nmf <- scf_RHF(n2)$run(); mc <- mcscf_CASCI(mf, 4L, 4L)\nsa <- mcscf_state_average(mc, c(0.5, 0.5), wfnsym = "Ag")\nstopifnot(sa$fcisolver$wfnsym == "Ag")\nsa$kernel(); e1 <- unlist(sa$e_states)\nmc2 <- mcscf_CASCI(mf, 4L, 4L); sb <- mcscf_state_average(mc2, c(0.5, 0.5), wfnsym = "B1u")\nsb$kernel(); e2 <- unlist(sb$e_states)\nstopifnot(max(abs(e1 - e2)) > 1e-3)\nmc3 <- mcscf_CASCI(mf, 4L, 4L); mc3$fcisolver$wfnsym <- "Ag"\nsc <- mcscf_state_average(mc3, c(0.5, 0.5)); stopifnot(sc$fcisolver$wfnsym == "Ag")',
    },
    'pyscf.mcscf.state_average_': {
        'wfnsym': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = "D2h", verbose = 0L)\nmf <- scf_RHF(n2)$run(); mc <- mcscf_CASCI(mf, 4L, 4L)\nsa <- mcscf_state_average_(mc, c(0.5, 0.5), wfnsym = "Ag")\nstopifnot(sa$fcisolver$wfnsym == "Ag")\nsa$kernel(); e1 <- unlist(sa$e_states)\nmc2 <- mcscf_CASCI(mf, 4L, 4L); sb <- mcscf_state_average_(mc2, c(0.5, 0.5), wfnsym = "B1u")\nsb$kernel(); e2 <- unlist(sb$e_states)\nstopifnot(max(abs(e1 - e2)) > 1e-3)\nmc3 <- mcscf_CASCI(mf, 4L, 4L); mc3$fcisolver$wfnsym <- "Ag"\nsc <- mcscf_state_average_(mc3, c(0.5, 0.5)); stopifnot(sc$fcisolver$wfnsym == "Ag")',
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)\nsa <- mcscf_state_average_(mc, c(0.5, 0.5))\nstopifnot(reticulate::py_id(sa) == reticulate::py_id(mc), grepl("StateAverage", class(mc$fcisolver)[1]))',
    },
    'pyscf.mcscf.state_average_mix': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASCI(mf, 2L, 2L)\ns1 <- fci_solver(mol, singlet = TRUE)\ns2 <- fci_solver(mol, singlet = FALSE); s2$spin <- 2L\nsa <- mcscf_state_average_mix(mc, list(s1, s2), c(0.5, 0.5))\nstopifnot(reticulate::py_id(sa) != reticulate::py_id(mc), !grepl("StateAverage", class(mc)[1]))',
        'fcisolvers': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASCI(mf, 2L, 2L)\ns1 <- fci_solver(mol, singlet = TRUE)\ns2 <- fci_solver(mol, singlet = FALSE); s2$spin <- 2L\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nsa <- mcscf_state_average_mix(mc, list(s1, s2), c(0.5, 0.5)); sa$kernel()\ne <- unlist(sa$e_states)\nstopifnot(length(e) == 2L, e[1] < e[2])\nss <- unlist(sa$fcisolver$states_spin_square(sa$ci, 2L, sa$nelecas)[[1]])\nstopifnot(abs(ss[1]) < 1e-6, abs(ss[2] - 2) < 1e-6)\nmcb <- mcscf_CASCI(mf, 2L, 2L)\nstopifnot(err(mcscf_state_average_mix(mcb, list(s1, s2), c(0.3, 0.3, 0.4))))',
    },
    'pyscf.mcscf.state_average_mix_': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASCI(mf, 2L, 2L)\ns1 <- fci_solver(mol, singlet = TRUE)\ns2 <- fci_solver(mol, singlet = FALSE); s2$spin <- 2L\nsa <- mcscf_state_average_mix_(mc, list(s1, s2), c(0.5, 0.5))\nstopifnot(reticulate::py_id(sa) == reticulate::py_id(mc), grepl("StateAverage", class(mc$fcisolver)[1]))',
        'fcisolvers': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASCI(mf, 2L, 2L)\ns1 <- fci_solver(mol, singlet = TRUE)\ns2 <- fci_solver(mol, singlet = FALSE); s2$spin <- 2L\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nsa <- mcscf_state_average_mix_(mc, list(s1, s2), c(0.5, 0.5)); sa$kernel()\ne <- unlist(sa$e_states)\nstopifnot(length(e) == 2L, e[1] < e[2])\nss <- unlist(sa$fcisolver$states_spin_square(sa$ci, 2L, sa$nelecas)[[1]])\nstopifnot(abs(ss[1]) < 1e-6, abs(ss[2] - 2) < 1e-6)\nmcb <- mcscf_CASCI(mf, 2L, 2L)\nstopifnot(err(mcscf_state_average_mix_(mcb, list(s1, s2), c(0.3, 0.3, 0.4))))',
    },
    'pyscf.mcscf.state_specific_': {
        'casscf': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run()\nref <- mcscf_CASCI(mf, 2L, 2L); ref$fcisolver$nroots <- 2L; ref$kernel()\nmc <- mcscf_CASCI(mf, 2L, 2L)\nr <- mcscf_state_specific_(mc, state = 1L)\nstopifnot(reticulate::py_id(r) == reticulate::py_id(mc))\nmc$kernel(); stopifnot(abs(mc$e_tot - unlist(ref$e_tot)[2]) < 1e-8)\nsa <- mcscf_state_average(mcscf_CASCI(mf, 2L, 2L), c(0.5, 0.5))\nsa <- mcscf_state_specific_(sa, state = 1L)\nstopifnot(!grepl("StateAverage", class(sa$fcisolver)[1]), !grepl("StateSpecific", class(sa$fcisolver)[1]))',
        'wfnsym': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = "D2h", verbose = 0L)\nmf <- scf_RHF(n2)$run(); mc <- mcscf_CASCI(mf, 4L, 4L)\nr <- mcscf_state_specific_(mc, state = 0L, wfnsym = "B1u")\nstopifnot(r$fcisolver$wfnsym == "B1u")\nmc$kernel(); e1 <- mc$e_tot\nm2 <- mcscf_CASCI(mf, 4L, 4L); m2$fcisolver$wfnsym <- "B1u"; m2$kernel()\nstopifnot(abs(e1 - m2$e_tot) < 1e-8)\nm3 <- mcscf_CASCI(mf, 4L, 4L); m3$fcisolver$wfnsym <- "Ag"\nm3 <- mcscf_state_specific_(m3, state = 0L); stopifnot(m3$fcisolver$wfnsym == "Ag")',
    },
    'pyscf.mrpt.NEVPT': {
        'mc': 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0L)\nmf <- scf_RHF(mol)$run(); mc <- mcscf_CASSCF(mf, 2L, 2L)$run()\nnv <- mrpt_NEVPT(mc); e <- nv$kernel()\nstopifnot(e < 0, abs(e) < 0.05, nv$ncas == 2L, max(abs(nv$mo_coeff - mc$mo_coeff)) < 1e-12)\ne2 <- mrpt_NEVPT(mcscf_CASCI(mf, 2L, 2L)$run())$kernel(); stopifnot(e2 < 0)',
        'density_fit': 'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmfd <- scf_RHF(n2)$density_fit()$run()\nmcd <- mcscf_DFCASSCF(mfd, 4L, 4L)$run()\nnv <- function(m, d) mrpt_NEVPT(m, density_fit = d)$kernel()\nplib <- reticulate::import("pyscf.lib"); orig <- plib$current_memory\non.exit(plib$current_memory <- orig)\nhas_mem <- (R.version$os == "linux-gnu") || reticulate::py_module_available("psutil")\nif (!has_mem) stopifnot(abs(nv(mcd, TRUE) - nv(mcd, FALSE)) < 1e-7)\n# report plenty of used memory so that the DF path is allowed\nreticulate::py_run_string("import pyscf.lib\\npyscf.lib.current_memory = lambda: (1e6, 0)")\ne1 <- nv(mcd, TRUE); e0 <- nv(mcd, FALSE)\nmc2 <- mcscf_CASSCF(mfd, 4L, 4L)$run(); stopifnot(abs(nv(mc2, TRUE) - e1) < 1e-7)\nmf <- scf_RHF(n2)$run(); mc <- mcscf_CASSCF(mf, 4L, 4L)$run(); n1 <- nv(mc, TRUE); n0 <- nv(mc, FALSE)\nstopifnot(abs(e1 - e0) > 1e-6, abs(e1 - e0) < 1e-4, abs(n1 - n0) < 1e-7)\nmcx <- mcscf_DFCASSCF(mf, 4L, 4L)$run()\nstopifnot(err(nv(mcx, FALSE)), err(nv(mcx, TRUE)))',
    },
    'pyscf.tddft.TDGHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- scf_GHF(h2o)$run()\nen <- function(td) { td$kernel(); td$e }\ntd <- tddft_TDGHF(mf, frozen = 2L); m <- td$get_frozen_mask()\nstopifnot(length(m) == 14L, identical(which(!m), c(1L, 2L)))\nstopifnot(identical(which(!tddft_TDGHF(mf, frozen = c(0L, 1L))$get_frozen_mask()), c(1L, 2L)))\nstopifnot(identical(which(!tddft_TDGHF(mf, frozen = list(3L))$get_frozen_mask()), 4L))\ne0 <- en(tddft_TDGHF(mf)); e2 <- en(td); stopifnot(length(e2) == 3L, all(e2 > 0))\na <- tddft_TDGHF(mf); a$nstates <- 12L; b <- tddft_TDGHF(mf, frozen = 2L); b$nstates <- 12L\nstopifnot(max(abs(en(a) - en(b))) > 1e-6)',
    },
    'pyscf.tddft.TDGKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- dft_GKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$kernel(); td$e }\ntd <- tddft_TDGKS(mf, frozen = 2L); m <- td$get_frozen_mask()\nstopifnot(length(m) == 14L, identical(which(!m), c(1L, 2L)))\nstopifnot(identical(which(!tddft_TDGKS(mf, frozen = c(0L, 1L))$get_frozen_mask()), c(1L, 2L)))\nstopifnot(identical(which(!tddft_TDGKS(mf, frozen = list(3L))$get_frozen_mask()), 4L))\ne0 <- en(tddft_TDGKS(mf)); e2 <- en(td); stopifnot(length(e2) == 3L, all(e2 > 0))\na <- tddft_TDGKS(mf); a$nstates <- 12L; b <- tddft_TDGKS(mf, frozen = 2L); b$nstates <- 12L\nstopifnot(max(abs(en(a) - en(b))) > 1e-6)',
    },
    'pyscf.tddft.TDRHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- scf_RHF(h2o)$run()\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tddft_TDRHF(mf)); e1 <- en(tddft_TDRHF(mf, frozen = 1L)); e1l <- en(tddft_TDRHF(mf, frozen = list(0L)))\ne2 <- en(tddft_TDRHF(mf, frozen = 2L)); e2v <- en(tddft_TDRHF(mf, frozen = c(0L, 1L))); ez <- en(tddft_TDRHF(mf, frozen = 0L))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(ez - e0)) < 1e-10)\nstopifnot(max(abs(e1 - e0)) > 1e-6, max(abs(e2 - e1)) > 1e-6)\nm <- tddft_TDRHF(mf, frozen = c(0L, 3L))$get_frozen_mask()\nstopifnot(identical(which(!m), c(1L, 4L)))',
    },
    'pyscf.tddft.TDRKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- dft_RKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tddft_TDRKS(mf)); e1 <- en(tddft_TDRKS(mf, frozen = 1L)); e1l <- en(tddft_TDRKS(mf, frozen = list(0L)))\ne2 <- en(tddft_TDRKS(mf, frozen = 2L)); e2v <- en(tddft_TDRKS(mf, frozen = c(0L, 1L))); ez <- en(tddft_TDRKS(mf, frozen = 0L))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(ez - e0)) < 1e-10)\nstopifnot(max(abs(e1 - e0)) > 1e-6, max(abs(e2 - e1)) > 1e-6)\nm <- tddft_TDRKS(mf, frozen = c(0L, 3L))$get_frozen_mask()\nstopifnot(identical(which(!m), c(1L, 4L)))',
    },
    'pyscf.tddft.TDUHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- scf_UHF(h2o)$run()\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tddft_TDUHF(mf)); e1 <- en(tddft_TDUHF(mf, frozen = 1L)); e1l <- en(tddft_TDUHF(mf, frozen = list(0L)))\ne2 <- en(tddft_TDUHF(mf, frozen = 2L)); e2p <- en(tddft_TDUHF(mf, frozen = list(c(0L, 1L), c(0L, 1L))))\ne2v <- en(tddft_TDUHF(mf, frozen = c(0L, 1L)))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2p)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(e1 - e0)) > 1e-6)\nm <- tddft_TDUHF(mf, frozen = list(c(0L, 1L), c(0L, 2L)))$get_frozen_mask()\nstopifnot(identical(which(!m[[1]]), c(1L, 2L)), identical(which(!m[[2]]), c(1L, 3L)))\nstopifnot(err(en(tddft_TDUHF(mf, frozen = list(c(0L, 1L), list(0L))))))',
    },
    'pyscf.tddft.TDUKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- dft_UKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tddft_TDUKS(mf)); e1 <- en(tddft_TDUKS(mf, frozen = 1L)); e1l <- en(tddft_TDUKS(mf, frozen = list(0L)))\ne2 <- en(tddft_TDUKS(mf, frozen = 2L)); e2p <- en(tddft_TDUKS(mf, frozen = list(c(0L, 1L), c(0L, 1L))))\ne2v <- en(tddft_TDUKS(mf, frozen = c(0L, 1L)))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2p)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(e1 - e0)) > 1e-6)\nm <- tddft_TDUKS(mf, frozen = list(c(0L, 1L), c(0L, 2L)))$get_frozen_mask()\nstopifnot(identical(which(!m[[1]]), c(1L, 2L)), identical(which(!m[[2]]), c(1L, 3L)))\nstopifnot(err(en(tddft_TDUKS(mf, frozen = list(c(0L, 1L), list(0L))))))',
    },
    'pyscf.tdscf.TDGHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- scf_GHF(h2o)$run()\nen <- function(td) { td$kernel(); td$e }\ntd <- tdscf_TDGHF(mf, frozen = 2L); m <- td$get_frozen_mask()\nstopifnot(length(m) == 14L, identical(which(!m), c(1L, 2L)))\nstopifnot(identical(which(!tdscf_TDGHF(mf, frozen = c(0L, 1L))$get_frozen_mask()), c(1L, 2L)))\nstopifnot(identical(which(!tdscf_TDGHF(mf, frozen = list(3L))$get_frozen_mask()), 4L))\ne0 <- en(tdscf_TDGHF(mf)); e2 <- en(td); stopifnot(length(e2) == 3L, all(e2 > 0))\na <- tdscf_TDGHF(mf); a$nstates <- 12L; b <- tdscf_TDGHF(mf, frozen = 2L); b$nstates <- 12L\nstopifnot(max(abs(en(a) - en(b))) > 1e-6)',
    },
    'pyscf.tdscf.TDGKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- dft_GKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$kernel(); td$e }\ntd <- tdscf_TDGKS(mf, frozen = 2L); m <- td$get_frozen_mask()\nstopifnot(length(m) == 14L, identical(which(!m), c(1L, 2L)))\nstopifnot(identical(which(!tdscf_TDGKS(mf, frozen = c(0L, 1L))$get_frozen_mask()), c(1L, 2L)))\nstopifnot(identical(which(!tdscf_TDGKS(mf, frozen = list(3L))$get_frozen_mask()), 4L))\ne0 <- en(tdscf_TDGKS(mf)); e2 <- en(td); stopifnot(length(e2) == 3L, all(e2 > 0))\na <- tdscf_TDGKS(mf); a$nstates <- 12L; b <- tdscf_TDGKS(mf, frozen = 2L); b$nstates <- 12L\nstopifnot(max(abs(en(a) - en(b))) > 1e-6)',
    },
    'pyscf.tdscf.TDRHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- scf_RHF(h2o)$run()\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tdscf_TDRHF(mf)); e1 <- en(tdscf_TDRHF(mf, frozen = 1L)); e1l <- en(tdscf_TDRHF(mf, frozen = list(0L)))\ne2 <- en(tdscf_TDRHF(mf, frozen = 2L)); e2v <- en(tdscf_TDRHF(mf, frozen = c(0L, 1L))); ez <- en(tdscf_TDRHF(mf, frozen = 0L))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(ez - e0)) < 1e-10)\nstopifnot(max(abs(e1 - e0)) > 1e-6, max(abs(e2 - e1)) > 1e-6)\nm <- tdscf_TDRHF(mf, frozen = c(0L, 3L))$get_frozen_mask()\nstopifnot(identical(which(!m), c(1L, 4L)))',
    },
    'pyscf.tdscf.TDRKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nmf <- dft_RKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tdscf_TDRKS(mf)); e1 <- en(tdscf_TDRKS(mf, frozen = 1L)); e1l <- en(tdscf_TDRKS(mf, frozen = list(0L)))\ne2 <- en(tdscf_TDRKS(mf, frozen = 2L)); e2v <- en(tdscf_TDRKS(mf, frozen = c(0L, 1L))); ez <- en(tdscf_TDRKS(mf, frozen = 0L))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(ez - e0)) < 1e-10)\nstopifnot(max(abs(e1 - e0)) > 1e-6, max(abs(e2 - e1)) > 1e-6)\nm <- tdscf_TDRKS(mf, frozen = c(0L, 3L))$get_frozen_mask()\nstopifnot(identical(which(!m), c(1L, 4L)))',
    },
    'pyscf.tdscf.TDUHF': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- scf_UHF(h2o)$run()\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tdscf_TDUHF(mf)); e1 <- en(tdscf_TDUHF(mf, frozen = 1L)); e1l <- en(tdscf_TDUHF(mf, frozen = list(0L)))\ne2 <- en(tdscf_TDUHF(mf, frozen = 2L)); e2p <- en(tdscf_TDUHF(mf, frozen = list(c(0L, 1L), c(0L, 1L))))\ne2v <- en(tdscf_TDUHF(mf, frozen = c(0L, 1L)))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2p)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(e1 - e0)) > 1e-6)\nm <- tdscf_TDUHF(mf, frozen = list(c(0L, 1L), c(0L, 2L)))$get_frozen_mask()\nstopifnot(identical(which(!m[[1]]), c(1L, 2L)), identical(which(!m[[2]]), c(1L, 3L)))\nstopifnot(err(en(tdscf_TDUHF(mf, frozen = list(c(0L, 1L), list(0L))))))',
    },
    'pyscf.tdscf.TDUKS': {
        'frozen': 'h2o <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0L)\nerr <- function(expr) inherits(try(expr, silent = TRUE), "try-error")\nmf <- dft_UKS(h2o); mf$xc <- "lda,vwn"; invisible(mf$run())\nen <- function(td) { td$nstates <- 5L; td$kernel(); td$e }\ne0 <- en(tdscf_TDUKS(mf)); e1 <- en(tdscf_TDUKS(mf, frozen = 1L)); e1l <- en(tdscf_TDUKS(mf, frozen = list(0L)))\ne2 <- en(tdscf_TDUKS(mf, frozen = 2L)); e2p <- en(tdscf_TDUKS(mf, frozen = list(c(0L, 1L), c(0L, 1L))))\ne2v <- en(tdscf_TDUKS(mf, frozen = c(0L, 1L)))\nstopifnot(max(abs(e1 - e1l)) < 1e-8, max(abs(e2 - e2p)) < 1e-8, max(abs(e2 - e2v)) < 1e-8, max(abs(e1 - e0)) > 1e-6)\nm <- tdscf_TDUKS(mf, frozen = list(c(0L, 1L), c(0L, 2L)))$get_frozen_mask()\nstopifnot(identical(which(!m[[1]]), c(1L, 2L)), identical(which(!m[[2]]), c(1L, 3L)))\nstopifnot(err(en(tdscf_TDUKS(mf, frozen = list(c(0L, 1L), list(0L))))))',
    },
}

UNTESTED = {
}

BASIS = {
    'pyscf.fci.FCIvector': {
        'shape': 'source',
        'dtype': 'source',
        'buffer': 'source',
        'offset': 'source',
        'strides': 'source',
        'order': 'source',
    },
    'pyscf.fci.SCIvector': {
        'shape': 'source',
        'dtype': 'source',
        'buffer': 'source',
        'offset': 'source',
        'strides': 'source',
        'order': 'source',
    },
    'pyscf.fci.spin_square': {
        'fcivec': 'source',
        'norb': 'source',
        'nelec': 'source',
        'mo_coeff': 'source',
        'ovlp': 'source',
        'fcisolver': 'source',
    },
    'pyscf.mcscf.approx_hessian': {
        'with_df': 'source',
    },
    'pyscf.mcscf.cas_natorb': {
        'casscf': 'source',
        'mo_coeff': 'source',
        'ci': 'source',
        'sort': 'source',
    },
    'pyscf.mcscf.caslst_by_irrep': {
        'mo_coeff': 'source',
    },
    'pyscf.mcscf.get_fock': {
        'casscf': 'source',
        'mo_coeff': 'source',
        'ci': 'source',
    },
    'pyscf.mcscf.make_rdm1s': {
        'casscf': 'source',
        'mo_coeff': 'source',
        'ci': 'source',
    },
    'pyscf.mcscf.map2hf': {
        'casscf': 'source',
        'mf_mo': 'source',
        'base': 'source',
    },
    'pyscf.mcscf.sort_mo_by_irrep': {
        'mo_coeff': 'source',
    },
    'pyscf.mcscf.spin_square': {
        'casscf': 'source',
        'mo_coeff': 'source',
        'ci': 'source',
        'ovlp': 'source',
    },
    'pyscf.mcscf.state_average': {
        'casscf': 'prose',
        'wfnsym': 'source',
    },
    'pyscf.mcscf.state_average_': {
        'wfnsym': 'source',
        'casscf': 'source',
    },
    'pyscf.mcscf.state_average_mix': {
        'casscf': 'source',
        'fcisolvers': 'source',
    },
    'pyscf.mcscf.state_average_mix_': {
        'casscf': 'source',
        'fcisolvers': 'source',
    },
    'pyscf.mcscf.state_specific_': {
        'casscf': 'source',
        'wfnsym': 'source',
    },
    'pyscf.mrpt.NEVPT': {
        'mc': 'prose',
        'density_fit': 'source',
    },
    'pyscf.tddft.TDGHF': {
        'frozen': 'source',
    },
    'pyscf.tddft.TDGKS': {
        'frozen': 'source',
    },
    'pyscf.tddft.TDRHF': {
        'frozen': 'source',
    },
    'pyscf.tddft.TDRKS': {
        'frozen': 'source',
    },
    'pyscf.tddft.TDUHF': {
        'frozen': 'source',
    },
    'pyscf.tddft.TDUKS': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDGHF': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDGKS': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDRHF': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDRKS': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDUHF': {
        'frozen': 'source',
    },
    'pyscf.tdscf.TDUKS': {
        'frozen': 'source',
    },
}
