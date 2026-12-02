"""Descriptions and argument texts for PySCF 2.15.0 functions/classes that
have no docstring (help pages that would otherwise only say "See the PySCF
documentation"). Written from the PySCF 2.15.0 source of each object.

Rd text (roxygen with @noMd): use \\code{} and \\link{}. Keys are Python
object paths; argument keys are Python argument names.

DESCRIPTIONS: 1-3 sentence description per object.
BY_FUNCTION: per object, argument name -> description.
"""

DESCRIPTIONS = {
    'pyscf.cc.BCCD': "Creates a Brueckner coupled-cluster (BCCD) object: a CCSD object (as from \\code{\\link{cc_CCSD}}) whose \\code{$kernel()} first runs CCSD with \\code{conv_tol} 1e-3 and then rotates the orbitals in an outer loop until the T1 amplitudes vanish. \\code{$kernel()} returns the total energy (Hartree); the orbitals of the underlying SCF object are modified.",
    'pyscf.cc.CCSDT': "Creates a CCSDT (coupled cluster with full triples, T1-dressed formalism) object for an SCF object: \\code{\\link{cc_RCCSDT}} for RHF/ROHF-type references, \\code{\\link{cc_UCCSDT}} for UHF (ROHF is converted to UHF); GHF is not supported. Run it with \\code{$kernel()}.",
    'pyscf.cc.CCSDTQ': "Creates a restricted CCSDTQ (coupled cluster with full triples and quadruples) object for an RHF object (as \\code{\\link{cc_RCCSDTQ}}); UHF, ROHF and GHF references are not supported. Run it with \\code{$kernel()}.",
    'pyscf.cc.GCCSD': "Creates a generalized (spin-orbital) CCSD object; a non-GHF SCF object is first converted to GHF (e.g. from \\code{\\link{scf_RHF}} or \\code{\\link{scf_GHF}}). Density-fitted SCF objects are not supported. Run it with \\code{$kernel()}.",
    'pyscf.cc.UCCSD': "Creates an unrestricted CCSD object; a non-UHF SCF object is first converted to UHF (e.g. from \\code{\\link{scf_UHF}}). A density-fitted SCF object gives the density-fitted UCCSD. Run it with \\code{$kernel()}.",
    'pyscf.ci.GCISD': "Creates a generalized (spin-orbital) CISD object; a non-GHF SCF object is first converted to GHF. Density-fitted SCF objects are not supported. Run it with \\code{$kernel()}.",
    'pyscf.ci.RCISD': "Creates a restricted CISD object; a non-RHF SCF object is first converted to RHF (e.g. from \\code{\\link{scf_RHF}}). For a density-fitted SCF object a warning is printed and the normal (non-DF) RCISD is used. Run it with \\code{$kernel()}.",
    'pyscf.ci.UCISD': "Creates an unrestricted CISD object; a non-UHF SCF object is first converted to UHF (e.g. from \\code{\\link{scf_UHF}}). For a density-fitted SCF object a warning is printed and the normal (non-DF) UCISD is used. Run it with \\code{$kernel()}.",
    'pyscf.eph.EPH': "Creates an electron-phonon coupling object (based on the analytical Hessian) for an RHF, UHF, RKS or UKS object (e.g. from \\code{\\link{scf_RHF}} or \\code{\\link{dft_RKS}}); other SCF types give an error. \\code{$kernel()} computes the vibrational modes and returns the electron-phonon matrix and the frequencies. Further named arguments (\\code{cutoff_frequency} in cm^-1, \\code{keep_imag_frequency}) are passed to the constructor.",
    'pyscf.fci.make_diag_precond': "Returns a diagonal preconditioner function for the Davidson solver of FCI: it divides a residual by \\code{hdiag - (e - level_shift)}, replacing values smaller than 1e-8 in magnitude by 1e-8. The P-space arguments are accepted for a common interface and are not used.",
    'pyscf.fci.make_pspace_precond': "Returns a preconditioner function for the Davidson solver of FCI that applies the inverse of \\code{H0 - (e - level_shift)} exactly within a P-space of selected determinants (from its eigenvalues and eigenvectors) and the inverse diagonal elsewhere (capped at 1e8).",
    'pyscf.fci.reorder_rdm': "Converts the 2-particle density matrix from the intermediate ordering of the FCI density-matrix kernels to the standard 2-RDM: the transposed 1-RDM element \\code{[s,p]} is subtracted from the elements \\code{[p,k,k,s]}, and the result is averaged over particle exchange. Returns a list of \\code{rdm1} (unchanged) and the reordered \\code{rdm2}.",
    'pyscf.fci.solver': "Returns an FCI solver object chosen by symmetry and spin: a point-group-symmetry solver (direct_spin1_symm, or direct_spin0_symm for \\code{singlet = TRUE}) if symmetry is used, otherwise direct_spin1 (or direct_spin0). If \\code{symm} is \\code{NULL}, \\code{mol$symmetry} decides (see also \\code{\\link{fci_FCI}}).",
    'pyscf.gw.GW': "Creates a G0W0 object for quasiparticle energies from an RHF, UHF, RKS or UKS object; \\code{freq_int} selects the class (GWAC, GWCD or GWExact). GHF/GKS references are not supported, and \\code{\"cd\"} and \\code{\"exact\"} only support restricted references. Run it with \\code{$kernel()}.",
    'pyscf.mp.GMP2': "Creates a generalized (spin-orbital) MP2 object; a non-GHF SCF object is first converted to GHF. A density-fitted SCF object gives the density-fitted GMP2. Run it with \\code{$kernel()}; the correlation energy (Hartree) is then in \\code{$e_corr}.",
    'pyscf.mp.MP2': "Creates an MP2 object matching the SCF type: \\code{\\link{mp_UMP2}} for UHF, \\code{\\link{mp_GMP2}} for GHF, otherwise \\code{\\link{mp_RMP2}}. Run it with \\code{$kernel()}; the correlation energy (Hartree) is then in \\code{$e_corr}.",
    'pyscf.mp.RMP2': "Creates a restricted MP2 object (density-fitted if the SCF object uses density fitting); a non-RHF object is converted to RHF, UHF objects give an error. For ROHF the ROMP2 object is returned, or \\code{\\link{mp_UMP2}} if \\code{mo_coeff} or \\code{mo_occ} is given. Run it with \\code{$kernel()}.",
    'pyscf.mp.UMP2': "Creates an unrestricted MP2 object (density-fitted if the SCF object uses density fitting); a non-UHF object is first converted to UHF. Run it with \\code{$kernel()}; the correlation energy (Hartree) is then in \\code{$e_corr}.",
    'pyscf.qmmm.QMMM': "Empty marker (mixin) class that PySCF uses to recognize QM/MM methods; the object created has no functionality of its own. QM/MM methods are created with \\code{\\link{qmmm_mm_charge}} or \\code{\\link{qmmm_qmmm_for_scf}}.",
    'pyscf.qmmm.QMMMGrad': "Mixin class with the QM/MM nuclear-gradient methods (MM charges in the core-Hamiltonian gradient; \\code{$grad_hcore_mm()} for gradients with respect to MM atoms). The constructor only copies the attributes of \\code{scf_grad}; working QM/MM gradient objects are created with \\code{\\link{qmmm_qmmm_grad_for_scf}} or \\code{\\link{qmmm_mm_charge_grad}}.",
    'pyscf.qmmm.QMMMPostSCF': "Mixin class for post-SCF methods (e.g. \\code{\\link{mcscf_CASCI}}) with MM charges. The constructor copies the attributes of \\code{method}, adds the MM charges to \\code{method$_scf}, runs that SCF and takes its \\code{mo_coeff} and \\code{mo_energy}. It is normally combined with the method class by \\code{\\link{qmmm_qmmm_for_scf}} rather than called directly.",
    'pyscf.qmmm.QMMMSCF': "Mixin class that adds MM point charges (or Gaussian charges) to an SCF method: the core Hamiltonian and \\code{$energy_nuc()} include the interaction with the MM charges. The constructor copies the attributes of \\code{method} and stores \\code{mm_mol}; it is normally combined with the SCF class by \\code{\\link{qmmm_mm_charge}} or \\code{\\link{qmmm_qmmm_for_scf}} rather than called directly.",
    'pyscf.tddft.TDHF': "Creates a TDHF (full RPA) excited-state object for a Hartree-Fock object; ROHF is first converted to UHF, DFT objects give an error. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tddft.TDA': "Creates a Tamm-Dancoff (TDA) excited-state object for an HF or DFT object; ROHF/ROKS objects are first converted to UHF/UKS. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tddft.TDDFT': "Creates a TDDFT excited-state object for a Kohn-Sham object (ROKS is first converted to UKS; for RKS without hybrid exchange a Casida TDDFT object), or a TDHF object (\\code{\\link{tddft_TDHF}}) for a Hartree-Fock object. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tddft.RPA': "Same as \\code{\\link{tddft_TDDFT}}: creates a TDDFT object for a Kohn-Sham object or a TDHF (RPA) object for a Hartree-Fock object. Run it with \\code{$kernel()}.",
    'pyscf.tddft.dRPA': "Creates a direct-RPA excited-state object for a Kohn-Sham object: TDDFT on a copy of the SCF object with the exchange-correlation functional set to \\code{\"\"} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \\code{$kernel()}.",
    'pyscf.tddft.dTDA': "Creates a direct Tamm-Dancoff (dTDA) excited-state object for a Kohn-Sham object: TDA on a copy of the SCF object with the exchange-correlation functional set to \\code{\"\"} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \\code{$kernel()}.",
    'pyscf.tdscf.TDHF': "Creates a TDHF (full RPA) excited-state object for a Hartree-Fock object; ROHF is first converted to UHF, DFT objects give an error. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tdscf.TDA': "Creates a Tamm-Dancoff (TDA) excited-state object for an HF or DFT object; ROHF/ROKS objects are first converted to UHF/UKS. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tdscf.TDDFT': "Creates a TDDFT excited-state object for a Kohn-Sham object (ROKS is first converted to UKS; for RKS without hybrid exchange a Casida TDDFT object), or a TDHF object (\\code{\\link{tdscf_TDHF}}) for a Hartree-Fock object. Run it with \\code{$kernel()}; excitation energies (Hartree) are in \\code{$e}.",
    'pyscf.tdscf.RPA': "Same as \\code{\\link{tdscf_TDDFT}}: creates a TDDFT object for a Kohn-Sham object or a TDHF (RPA) object for a Hartree-Fock object. Run it with \\code{$kernel()}.",
    'pyscf.tdscf.dRPA': "Creates a direct-RPA excited-state object for a Kohn-Sham object: TDDFT on a copy of the SCF object with the exchange-correlation functional set to \\code{\"\"} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \\code{$kernel()}.",
    'pyscf.tdscf.dTDA': "Creates a direct Tamm-Dancoff (dTDA) excited-state object for a Kohn-Sham object: TDA on a copy of the SCF object with the exchange-correlation functional set to \\code{\"\"} (no XC kernel); ROKS is first converted to UKS, HF objects give an error. Run it with \\code{$kernel()}.",
}

BY_FUNCTION = {
    'pyscf.cc.BCCD': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
        'u': "Initial orbital transformation (unitary) matrix of the Brueckner loop; for an unrestricted reference an array of alpha and beta matrices. \\code{NULL} builds it from the CCSD T1 amplitudes.",
        'conv_tol_normu': "Numeric. Convergence threshold of the Brueckner loop: it stops when the norm of the T1 amplitudes is below this value.",
        'max_cycle': "Integer. Maximum number of Brueckner (outer-loop) cycles.",
        'diis': "Logical. Whether to use DIIS extrapolation of the accumulated orbital rotation, with the T1 amplitudes as error vector.",
        'canonicalization': "Logical. Whether to semi-canonicalize the final Brueckner orbitals (diagonalize the occupied-occupied and virtual-virtual Fock blocks of the active orbitals).",
    },
    'pyscf.cc.CCSDT': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (AOs in rows; alpha and beta matrices for UHF) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
        'compact_tamps': "Logical. If \\code{TRUE}, the T3 amplitudes are stored only for unique occupied-index combinations (i <= j <= k); if \\code{FALSE}, the implementation storing the full amplitude arrays is used.",
    },
    'pyscf.cc.CCSDTQ': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
        'compact_tamps': "Logical. If \\code{TRUE}, the T4 amplitudes are stored only for unique occupied-index combinations (i <= j <= k <= l); if \\code{FALSE}, the implementation storing the full amplitude arrays is used.",
    },
    'pyscf.cc.GCCSD': {
        'frozen': "Frozen orbitals of the GHF reference (spin orbitals): an integer \\code{n} freezes the \\code{n} lowest spin orbitals; an integer vector gives their 0-based indices. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.cc.UCCSD': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; an integer vector of 0-based indices freezes the same orbitals in both spins; a list of two integer vectors gives the alpha and beta indices separately. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients used instead of \\code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Orbital occupation numbers (alpha and beta vectors) used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.ci.GCISD': {
        'frozen': "Frozen orbitals of the GHF reference (spin orbitals): an integer \\code{n} freezes the \\code{n} lowest spin orbitals; an integer vector gives their 0-based indices. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.ci.RCISD': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.ci.UCISD': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; an integer vector of 0-based indices freezes the same orbitals in both spins; a list of two integer vectors gives the alpha and beta indices separately. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients used instead of \\code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Orbital occupation numbers (alpha and beta vectors) used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.eph.EPH': {
    },
    'pyscf.fci.make_diag_precond': {
        'hdiag': "Numeric vector. Diagonal of the FCI Hamiltonian over all determinants (as from the solver method \\code{$make_hdiag()}).",
        'pspaceig': "Not used by this function; accepted so that it has the same arguments as \\code{\\link{fci_make_pspace_precond}}.",
        'pspaceci': "Not used by this function; accepted so that it has the same arguments as \\code{\\link{fci_make_pspace_precond}}.",
        'addr': "Not used by this function; accepted so that it has the same arguments as \\code{\\link{fci_make_pspace_precond}}.",
        'level_shift': "Numeric (Hartree). Shift subtracted from the current eigenvalue estimate in the denominator \\code{hdiag - (e - level_shift)}; it keeps the preconditioned vectors linearly independent when the Hamiltonian is nearly diagonal.",
    },
    'pyscf.fci.make_pspace_precond': {
        'hdiag': "Numeric vector. Diagonal of the FCI Hamiltonian over all determinants (as from the solver method \\code{$make_hdiag()}).",
        'pspaceig': "Numeric vector. Eigenvalues of the P-space Hamiltonian (the matrix returned by the solver method \\code{$pspace()}).",
        'pspaceci': "Matrix. Eigenvectors (columns) of the P-space Hamiltonian, in the order of \\code{pspaceig}.",
        'addr': "Integer vector. 0-based addresses of the P-space determinants in the FCI vector, as returned by \\code{$pspace()}.",
        'level_shift': "Numeric (Hartree). Shift subtracted from the current eigenvalue estimate, i.e. the preconditioner inverts \\code{H0 - (e - level_shift)} in the P-space and \\code{hdiag - (e - level_shift)} elsewhere.",
    },
    'pyscf.fci.reorder_rdm': {
        'rdm1': "Matrix (norb x norb). One-particle density matrix.",
        'rdm2': "Array (norb x norb x norb x norb). Two-particle density matrix in the non-reordered form (as produced by the FCI \\code{make_rdm12} methods with \\code{reorder = FALSE}).",
        'inplace': "Logical. If \\code{TRUE}, the given \\code{rdm2} array is modified directly; if \\code{FALSE}, a copy of \\code{rdm2} is reordered and the input is left unchanged.",
    },
    'pyscf.fci.solver': {
        'singlet': "Logical. If \\code{TRUE}, return the spin-0 (singlet) solver, direct_spin0 or direct_spin0_symm; otherwise the general direct_spin1 or direct_spin1_symm solver.",
        'symm': "Logical. Whether to return a point-group-symmetry solver (direct_spin1_symm or direct_spin0_symm). \\code{NULL} takes \\code{mol$symmetry} when \\code{mol} is given; with neither, a solver without symmetry is returned.",
    },
    'pyscf.gw.GW': {
        'freq_int': "Character (case-insensitive). Frequency treatment: \\code{\"ac\"} (analytic continuation), \\code{\"cd\"} (contour deformation) or \\code{\"exact\"} (full RPA excitations).",
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals. \\code{NULL} keeps all orbitals active.",
        'tdmf': "Used only with \\code{freq_int = \"exact\"}: a TDDFT/RPA object supplying excitation energies and vectors. \\code{NULL} creates and runs \\code{\\link{tdscf_dRPA}} with all occupied-virtual states.",
    },
    'pyscf.mp.GMP2': {
        'frozen': "Frozen orbitals of the GHF reference (spin orbitals): an integer \\code{n} freezes the \\code{n} lowest spin orbitals; an integer vector gives their 0-based indices. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (spin-orbital, GHF form, AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.mp.MP2': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (AOs in rows; alpha and beta matrices for UHF) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.mp.RMP2': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients (AOs in rows) used instead of \\code{mf$mo_coeff}. \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Numeric vector. Orbital occupation numbers used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.mp.UMP2': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest alpha and beta orbitals; an integer vector of 0-based indices freezes the same orbitals in both spins; a list of two integer vectors gives the alpha and beta indices separately. \\code{NULL} keeps all orbitals active.",
        'mo_coeff': "Molecular orbital coefficients used instead of \\code{mf$mo_coeff}: alpha and beta matrices (AOs in rows). \\code{NULL} takes \\code{mf$mo_coeff}, running \\code{mf} first if it has no orbitals.",
        'mo_occ': "Orbital occupation numbers (alpha and beta vectors) used instead of \\code{mf$mo_occ}; \\code{NULL} takes \\code{mf$mo_occ}.",
    },
    'pyscf.qmmm.QMMM': {
    },
    'pyscf.qmmm.QMMMGrad': {
        'scf_grad': "Nuclear gradient object of an SCF method whose attributes are copied; the class methods expect its \\code{$base} to be a QM/MM SCF object (holding \\code{mm_mol}).",
    },
    'pyscf.qmmm.QMMMPostSCF': {
        'method': "Post-SCF object (e.g. CASCI) with an \\code{$_scf} attribute; its attributes are copied.",
        'mm_mol': "MM molecule with the positions and charges of the MM particles (e.g. from \\code{\\link{qmmm_create_mm_mol}}). \\code{NULL} uses an empty \\code{\\link{gto_Mole}}.",
    },
    'pyscf.qmmm.QMMMSCF': {
        'method': "SCF (HF or DFT) object, e.g. from \\code{\\link{scf_RHF}}; its attributes are copied.",
        'mm_mol': "MM molecule with the positions and charges of the MM particles (e.g. from \\code{\\link{qmmm_create_mm_mol}}). \\code{NULL} uses an empty \\code{\\link{gto_Mole}}.",
    },
    'pyscf.tddft.TDHF': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tddft.TDA': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tddft.TDDFT': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tddft.RPA': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tddft.dRPA': {
        'frozen': "Frozen orbitals, passed on to the excited-state object: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tddft.dTDA': {
        'frozen': "Frozen orbitals, passed on to the excited-state object: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.TDHF': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.TDA': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.TDDFT': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.RPA': {
        'frozen': "Frozen orbitals: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.dRPA': {
        'frozen': "Frozen orbitals, passed on to the excited-state object: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
    'pyscf.tdscf.dTDA': {
        'frozen': "Frozen orbitals, passed on to the excited-state object: an integer \\code{n} freezes the \\code{n} lowest orbitals; an integer vector gives the 0-based indices of the frozen orbitals (for an unrestricted reference also a list of two vectors, alpha and beta). \\code{NULL} keeps all orbitals active.",
    },
}
