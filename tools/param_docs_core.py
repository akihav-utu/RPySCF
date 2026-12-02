"""R help texts (Rd markup, roxygen @noMd) for PySCF 2.15.0 objects that have
no docstring. Written from the PySCF 2.15.0 source of each object.

DESCRIPTIONS: python path -> description of what the object does / returns.
BY_FUNCTION: python path -> {python argument name: description}.
"""

_XC = ("Character. Exchange-correlation functional, e.g. \\code{\"LDA,VWN\"}, "
       "\\code{\"B3LYP\"} or \\code{\"PBE\"}; stored in the \\code{$xc} attribute "
       "of the returned object.")

_KS_FWD = (" The arguments after \\code{mol} (e.g. \\code{xc}) are passed on "
           "unchanged.")

DESCRIPTIONS = {
    "pyscf.gto.charge":
        "Returns the nuclear charge (atomic number) of an element given by its "
        "symbol, e.g. \\code{\"O\"} gives 8; ghost atoms (symbols starting with "
        "\\code{\"GHOST\"} or \\code{\"X\"}, except \\code{\"Xe\"}) give 0. A "
        "number given as input is returned unchanged.",
    "pyscf.gto.core_configuration":
        "Returns the number of core shells of s, p, d and f type (an integer "
        "vector of length 4) that correspond to a given number of core "
        "electrons replaced by an ECP. An error is raised if no core "
        "configuration is tabulated for that number of electrons.",
    "pyscf.gto.inertia_moment":
        "Computes the 3 x 3 moment of inertia tensor of the molecule with "
        "respect to its center of mass. With the default masses (atomic mass "
        "units) and coordinates (Bohr), the result is in amu Bohr^2.",
    "pyscf.gto.is_ghost_atom":
        "Tests whether an atom is a ghost atom: returns TRUE for a charge of 0, "
        "for a symbol containing \\code{\"GHOST\"}, or for a symbol starting "
        "with \\code{\"X\"} (except \\code{\"Xe\"}), FALSE otherwise.",
    "pyscf.gto.search_ao_r":
        "Placeholder for searching the index of a relativistic (spinor) AO; in "
        "PySCF 2.15.0 it is not implemented and always raises an error "
        "(\\code{RuntimeError: TODO}).",
    "pyscf.scf.density_fit":
        "Returns a copy of the SCF object \\code{mf} whose Coulomb (J) and "
        "exchange (K) matrices are computed with density-fitting integrals; "
        "same as \\code{mf$density_fit()}. Run the returned object with "
        "\\code{$kernel()}.",
    "pyscf.scf.DKS":
        "Creates a Dirac-Kohn-Sham (four-component relativistic DFT) object for "
        "the molecule \\code{mol}; it calls \\code{\\link{dft_DKS}} and so "
        "returns a \\code{\\link{dft_UDKS}} object, or a \\code{\\link{dft_RDKS}} "
        "object for closed-shell molecules when the optional zquatev library is "
        "available. Run it with \\code{$kernel()}." + _KS_FWD,
    "pyscf.scf.follow_state_":
        "Modifies the SCF object \\code{mf} in place so that in each iteration "
        "the occupied orbitals are those with the largest overlap with the "
        "occupied orbitals of the previous iteration (instead of the aufbau "
        "principle), and returns \\code{mf}. The occupation number is 2 for "
        "\\code{mol$nelectron \\%/\\% 2} orbitals, i.e. it is meant for "
        "restricted closed-shell calculations.",
    "pyscf.scf.GKS":
        "Creates a generalized Kohn-Sham (GKS, spin orbitals mixing alpha and "
        "beta spin) DFT object for the molecule \\code{mol}; it calls "
        "\\code{\\link{dft_GKS}} (point-group symmetry adapted if "
        "\\code{mol} uses symmetry). Run it with \\code{$kernel()}." + _KS_FWD,
    "pyscf.scf.KS":
        "Creates a Kohn-Sham DFT object for the molecule \\code{mol}; it calls "
        "\\code{\\link{dft_KS}}, which returns a restricted "
        "(\\code{\\link{dft_RKS}}) object if \\code{mol$spin} is 0 and an "
        "unrestricted (\\code{\\link{dft_UKS}}) object otherwise. Run it with "
        "\\code{$kernel()}." + _KS_FWD,
    "pyscf.scf.newton":
        "Returns a second-order SCF object built from \\code{mf} that converges "
        "the SCF with the co-iterative augmented Hessian (CIAH) Newton solver; "
        "the solver class matches the type of \\code{mf} (RHF, ROHF, UHF, GHF, "
        "DHF and their Kohn-Sham counterparts). An object that already is a "
        "second-order SCF object is returned unchanged. Run it with "
        "\\code{$kernel()}.",
    "pyscf.scf.RKS":
        "Creates a restricted Kohn-Sham DFT object for the molecule \\code{mol}; "
        "it calls \\code{\\link{dft_RKS}}, which returns a restricted "
        "open-shell (\\code{\\link{dft_ROKS}}) object if \\code{mol$spin} is not "
        "0. Run it with \\code{$kernel()}." + _KS_FWD,
    "pyscf.scf.ROKS":
        "Creates a restricted open-shell Kohn-Sham DFT object for the molecule "
        "\\code{mol}; it calls \\code{\\link{dft_ROKS}} (point-group symmetry "
        "adapted if \\code{mol} uses symmetry). Run it with \\code{$kernel()}."
        + _KS_FWD,
    "pyscf.scf.smearing_":
        "Applies Fermi-Dirac or Gaussian occupation smearing to the SCF object "
        "\\code{mf} in place (the object itself is changed) and returns "
        "\\code{mf}; the further arguments (\\code{sigma}, \\code{method}, "
        "\\code{mu0}, \\code{fix_spin}) are passed to \\code{\\link{scf_smearing}}, "
        "which returns a new object instead.",
    "pyscf.scf.UKS":
        "Creates an unrestricted Kohn-Sham DFT object for the molecule "
        "\\code{mol}; it calls \\code{\\link{dft_UKS}} (point-group symmetry "
        "adapted if \\code{mol} uses symmetry). Run it with \\code{$kernel()}."
        + _KS_FWD,
    "pyscf.dft.DKS":
        "Creates a Dirac-Kohn-Sham (four-component relativistic DFT) object for "
        "the molecule \\code{mol}: a \\code{\\link{dft_RDKS}} object if the "
        "optional zquatev library is available and \\code{mol$spin} is 0, "
        "otherwise a \\code{\\link{dft_UDKS}} object. Run it with "
        "\\code{$kernel()}.",
    "pyscf.dft.RKSpU":
        "Creates a restricted Kohn-Sham DFT+U object (Dudarev's DFT+U with a "
        "Hubbard U correction on local orbitals) for the molecule \\code{mol}. "
        "Further named arguments of the constructor are \\code{U_idx} (AO "
        "indices or labels such as \\code{\"Ni 3d\"} of the corrected local "
        "orbitals), \\code{U_val} (effective U-J values in eV, one per "
        "\\code{U_idx} entry), \\code{C_ao_lo} (custom local orbital "
        "coefficients) and \\code{minao_ref}. Run it with \\code{$kernel()}.",
    "pyscf.dft.UKSpU":
        "Creates an unrestricted Kohn-Sham DFT+U object (Dudarev's DFT+U with a "
        "Hubbard U correction on local orbitals) for the molecule \\code{mol}. "
        "Further named arguments of the constructor are \\code{U_idx} (AO "
        "indices or labels such as \\code{\"Ni 3d\"} of the corrected local "
        "orbitals), \\code{U_val} (effective U-J values in eV, one per "
        "\\code{U_idx} entry), \\code{C_ao_lo} (custom local orbital "
        "coefficients) and \\code{minao_ref}. Run it with \\code{$kernel()}.",
    "pyscf.geomopt.optimize":
        "Optimizes the molecular geometry for the given method and returns a "
        "new \\code{Mole} object with the optimized geometry. It uses the "
        "geomeTRIC library if installed, otherwise pyberny; further arguments "
        "(e.g. \\code{maxsteps}, \\code{constraints}, \\code{callback} or "
        "convergence parameters) are passed to that solver.",
    "pyscf.hessian.hess_nuc":
        "Computes the second derivatives of the nuclear repulsion energy with "
        "respect to the nuclear coordinates (Hartree/Bohr^2). Returns an array "
        "of dimension natm x natm x 3 x 3 (atoms, atoms, x/y/z, x/y/z), "
        "restricted to the atoms in \\code{atmlst} if given.",
    "pyscf.lo.schmidt":
        "Gram-Schmidt orthogonalization from an overlap matrix: returns the "
        "upper triangular matrix \\code{c} (the conjugate transpose of the "
        "inverse of the Cholesky factor of \\code{s}) for which "
        "\\code{t(Conj(c)) \\%*\\% s \\%*\\% c} is the identity matrix.",
}

BY_FUNCTION = {
    "pyscf.gto.core_configuration": {
        "nelec_core": "Integer. Number of core electrons replaced by the ECP "
                      "(e.g. 2, 10, 18, 28, ...).",
    },
    "pyscf.gto.inertia_moment": {
        "mass": "Numeric vector of atomic masses, one per atom; if NULL the "
                "masses from \\code{mol$atom_mass_list()} (atomic mass units) "
                "are used.",
    },
    "pyscf.gto.search_ao_r": {
        "atm_id": "Integer. Atom index (0-based). Not used: the function is not "
                  "implemented in PySCF 2.15.0.",
        "j": "Total angular momentum quantum number j of the spinor. Not used: "
             "the function is not implemented in PySCF 2.15.0.",
        "m": "Magnetic quantum number of the spinor. Not used: the function is "
             "not implemented in PySCF 2.15.0.",
    },
    "pyscf.scf.density_fit": {
        "auxbasis": "Auxiliary basis set, in the same format as \\code{mol$basis} "
                    "(a basis name such as \\code{\"weigend\"} or a named list). "
                    "If NULL, a suitable auxiliary basis is chosen from the AO "
                    "basis (and, for DFT, the functional).",
        "with_df": "An existing density-fitting object to use for the integrals; "
                   "if NULL, a new one is created for \\code{mf$mol} with "
                   "\\code{auxbasis}.",
    },
    "pyscf.dft.DKS": {"xc": _XC},
    "pyscf.dft.RKSpU": {"xc": _XC},
    "pyscf.dft.UKSpU": {"xc": _XC},
    "pyscf.geomopt.optimize": {
        "method": "The method whose energy is minimized: an SCF or "
                  "post-SCF object with nuclear gradients (e.g. from "
                  "\\code{\\link{scf_RHF}} or \\code{\\link{dft_RKS}}), a "
                  "gradients object, or a gradients scanner.",
    },
}

# Last arguments of each signature (missed in the first work list).
_SYMB_OR_CHG = ("An element symbol (character, e.g. \\code{\"O\"}, \\code{\"Ghost-O\"} "
                "or \\code{\"X\"}) or a nuclear charge (number).")
BY_FUNCTION["pyscf.gto.charge"] = {
    "symb_or_chg": _SYMB_OR_CHG + " A number is returned unchanged.",
}
BY_FUNCTION["pyscf.gto.core_configuration"].update({
    "atom_symbol": "Character. Element symbol of the atom, e.g. \\code{\"Ce\"}. "
                   "For lanthanides and actinides it enables the f-in-core ECP "
                   "core configurations (47-58 and 79-90 core electrons).",
})
BY_FUNCTION["pyscf.gto.inertia_moment"].update({
    "coords": "Numeric matrix of atomic coordinates (one row per atom, x/y/z "
              "columns); if NULL, \\code{mol$atom_coords()} (Bohr) is used.",
})
BY_FUNCTION["pyscf.gto.is_ghost_atom"] = {
    "symb_or_chg": _SYMB_OR_CHG + " An integer charge of 0 counts as a ghost atom.",
}
BY_FUNCTION["pyscf.gto.search_ao_r"].update({
    "atmshell": "Integer. Principal quantum number of the shell (as in "
                "\\code{mol$search_ao_nr()}). Not used: the function is not "
                "implemented in PySCF 2.15.0.",
})
BY_FUNCTION["pyscf.scf.density_fit"].update({
    "only_dfj": "Logical. If TRUE, density fitting is used for the Coulomb (J) "
                "matrix only and the exchange (K) matrix is computed without "
                "approximation (like RIJONX in ORCA).",
})
BY_FUNCTION["pyscf.scf.follow_state_"] = {
    "occorb": "Matrix of reference occupied orbital coefficients (AOs in rows) "
              "for the first SCF iteration. If NULL, the first iteration uses "
              "the default occupation of \\code{mf}, and later iterations follow "
              "the occupied orbitals of the previous iteration.",
}
BY_FUNCTION["pyscf.hessian.hess_nuc"] = {
    "atmlst": "Integer vector of atom indices (0-based); if given, only the "
              "blocks for these atoms are returned. If NULL, all atoms are "
              "included.",
}
BY_FUNCTION["pyscf.lo.schmidt"] = {
    "s": "Overlap matrix (symmetric or Hermitian, positive definite), e.g. "
         "the AO overlap matrix \\code{mol$intor_symmetric(\"int1e_ovlp\")}.",
}
