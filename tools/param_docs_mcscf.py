"""Help texts for PySCF mcscf / mcpdft / mrpt objects without docstrings.

Written from the PySCF 2.15.0 source of each object. Rd text (roxygen with
@noMd): use \\code{} and \\link{}. Keys of BY_FUNCTION entries are Python
argument names.
"""

_MOLE = "a PySCF \\code{Mole} object (e.g. from \\code{\\link{gto_M}})"

_NCAS = "Integer. Number of active-space orbitals."
_NELECAS = ("Number of active electrons: an integer total (split into alpha and "
            "beta electrons according to \\code{mol$spin}) or a length-2 integer "
            "vector \\code{c(nalpha, nbeta)}.")
_NCORE = ("Integer. Number of doubly occupied (inactive) core orbitals. If "
          "\\code{NULL}, it is computed as (number of electrons - number of active "
          "electrons) / 2.")
_NCORE_U = ("Number of core orbitals: an integer (used for both spins) or a "
            "length-2 integer vector \\code{c(ncore_alpha, ncore_beta)}. If "
            "\\code{NULL}, it is derived from the number of electrons not in the "
            "active space (one more alpha than beta core orbital if that number is odd).")
_FROZEN = ("Orbitals excluded from the orbital optimization: an integer n freezes "
           "the lowest n orbitals, an integer vector gives the 0-based indices of "
           "the frozen orbitals. \\code{NULL} freezes nothing.")
_MF_OR_MOL_R = ("An SCF object (e.g. from \\code{\\link{scf_RHF}}) or " + _MOLE +
                ". A UHF object is converted with \\code{$to_rhf()}; for a "
                "\\code{Mole} an RHF object is created (not run).")
_MF_OR_MOL_DF = ("An SCF object (e.g. from \\code{\\link{scf_RHF}}) or " + _MOLE +
                 ". A UHF object is converted with \\code{$to_rhf()}; for a "
                 "\\code{Mole} a density-fitted RHF object is created (not run).")
_MF_OR_MOL_U = ("An SCF object (e.g. from \\code{\\link{scf_UHF}}) or " + _MOLE +
                ". A non-UHF object is converted with \\code{$to_uhf()}; for a "
                "\\code{Mole} a UHF object is created (not run). A density-fitted "
                "SCF object is replaced by its non-DF version (with a warning).")
_AUXBASIS = ("Auxiliary basis for density fitting: a basis name (character) or a "
             "basis specification in the same format as \\code{mol$basis}. If "
             "\\code{NULL}, a predefined auxiliary basis for the AO basis is used "
             "when available, otherwise an even-tempered basis.")
_MC_OR_MF_OR_MOL = ("A CASCI/CASSCF object (e.g. from \\code{\\link{mcscf_CASSCF}}), "
                    "an SCF object (e.g. from \\code{\\link{scf_RHF}}) or " + _MOLE +
                    ". When a CASCI/CASSCF object is given, its SCF object is used and "
                    "its \\code{mo_coeff}, \\code{ci}, \\code{converged}, "
                    "\\code{verbose} and \\code{stdout} are copied to the new object. "
                    "Periodic (\\code{Cell}) systems are not supported.")
_OT = ("On-top pair-density functional: a character string consisting of the prefix "
       "\\code{\"t\"} (translated) or \\code{\"ft\"} (fully translated) and a "
       "Kohn-Sham functional name, e.g. \\code{\"tPBE\"}, or an on-top functional "
       "object. A hybrid Kohn-Sham part can be built with \\code{\\link{mcpdft_hyb}}.")
_FCIBASE = ("An FCI solver object, e.g. \\code{mc$fcisolver} of a CASCI/CASSCF object "
            "or one from \\code{\\link{fci_solver}}; its attributes are copied into "
            "the new object.")
_WFNSYM = ("Target wave-function symmetry (irrep name or integer irrep ID) assigned "
           "to \\code{$wfnsym}; \\code{NULL} keeps the value of \\code{fcibase}.")

DESCRIPTIONS = {
    "pyscf.mcpdft.CASCIPDFT":
        "Creates a multiconfiguration pair-density functional theory (MC-PDFT) object "
        "based on a CASCI wave function (same as \\code{\\link{mcpdft_CASCI}}). The "
        "returned object combines \\code{\\link{mcscf_CASCI}} with the chosen on-top "
        "functional; run it with \\code{$kernel()} or \\code{$run()}.",
    "pyscf.mcpdft.CASSCFPDFT":
        "Creates a multiconfiguration pair-density functional theory (MC-PDFT) object "
        "based on a CASSCF wave function (same as \\code{\\link{mcpdft_CASSCF}}). The "
        "returned object combines \\code{\\link{mcscf_CASSCF}} with the chosen on-top "
        "functional; run it with \\code{$kernel()} or \\code{$run()}.",
    "pyscf.mcpdft.get_mcpdft_child_class":
        "Converts an existing CASCI/CASSCF object into an MC-PDFT object: builds a new "
        "class derived from the MC-PDFT base class and the class of \\code{mc}, creates "
        "an instance with the given on-top functional and copies all attributes of "
        "\\code{mc} into it. Returns the MC-PDFT object.",
    "pyscf.mcpdft.MultiStateMCPDFTSolver":
        "Empty marker (tag) class with no attributes or methods. PySCF uses it to "
        "recognise multi-state MC-PDFT objects (MS-PDFT and L-PDFT methods derive from "
        "it); it is not used for calculations on its own.",
    "pyscf.mcscf.CASCI":
        "Creates a spin-restricted complete active space configuration interaction "
        "(CASCI) object. Depending on the SCF input it returns a density-fitted CASCI "
        "(for a density-fitted SCF object), a symmetry-adapted CASCI (for a molecule "
        "with point-group symmetry other than C1) or a plain CASCI object; run it with "
        "\\code{$kernel()}.",
    "pyscf.mcscf.CASSCF":
        "Creates a spin-restricted complete active space self-consistent field "
        "(CASSCF) object. Depending on the SCF input it returns a density-fitted CASSCF "
        "(for a density-fitted SCF object), a symmetry-adapted CASSCF (for a molecule "
        "with point-group symmetry other than C1) or a plain CASSCF object; run it with "
        "\\code{$kernel()}.",
    "pyscf.mcscf.density_fit":
        "Returns a density-fitted version of a CASCI/CASSCF object (calls "
        "\\code{mc$density_fit(auxbasis, with_df)}): the two-electron integrals and the "
        "J/K matrices are computed with density-fitting integrals.",
    "pyscf.mcscf.DFCASCI":
        "Creates a spin-restricted CASCI object that uses density-fitting integrals "
        "(symmetry-adapted if the molecule has point-group symmetry other than C1); "
        "run it with \\code{$kernel()}.",
    "pyscf.mcscf.DFCASSCF":
        "Creates a spin-restricted CASSCF object that uses density-fitting integrals "
        "(symmetry-adapted if the molecule has point-group symmetry other than C1); "
        "run it with \\code{$kernel()}.",
    "pyscf.mcscf.get_spin_square":
        "Computes the expectation value of the total spin squared, <S^2>, from the "
        "active-space one- and two-particle density matrices (Eq. 49 of DOI "
        "10.1021/acs.jctc.1c00589). Returns a number.",
    "pyscf.mcscf.make_rdm12":
        "Computes the spin-traced one- and two-particle density matrices of a "
        "spin-restricted CASCI/CASSCF wave function, including the doubly occupied core "
        "orbitals, transformed to the AO basis. Returns a list of the 1-RDM (nao x nao "
        "matrix) and the 2-RDM (nao x nao x nao x nao array).",
    "pyscf.mcscf.make_spin_casdm1":
        "Computes the one-particle spin density matrix of the active space from the "
        "spin-traced active-space 1- and 2-RDMs (Eq. 3 of DOI 10.1002/qua.22320). "
        "Returns an ncas x ncas matrix.",
    "pyscf.mcscf.newton":
        "Returns a copy of a CASSCF object that uses the second-order (Newton) CASSCF "
        "algorithm (calls \\code{mc$newton()}); all attributes of \\code{mc} are copied "
        "and a state-averaged CASSCF stays state-averaged.",
    "pyscf.mcscf.select_mo_by_irrep":
        "Obsolete: in PySCF 2.15.0 this function always stops with an error saying that "
        "it has been replaced by \\code{\\link{mcscf_caslst_by_irrep}}.",
    "pyscf.mcscf.StateAverageFCISolver":
        "Mixin class that turns an FCI solver into a state-averaged solver: "
        "\\code{$kernel()} solves for \\code{length(weights)} roots, stores their "
        "energies in \\code{$e_states} and returns the weighted average energy, and the "
        "density-matrix methods return weighted averages. It is normally combined with "
        "an FCI solver class by \\code{\\link{mcscf_state_average}}.",
    "pyscf.mcscf.StateAverageMCSCF":
        "Mixin class for state-averaged CASCI/CASSCF objects: copies the attributes of "
        "\\code{my_mc}, sets the state-averaged FCI solver and provides "
        "\\code{$weights}, \\code{$e_states}, \\code{$e_average} and "
        "\\code{$undo_state_average()}. It is normally created by "
        "\\code{\\link{mcscf_state_average}} or \\code{\\link{mcscf_state_average_mix}}.",
    "pyscf.mcscf.StateAverageMCSCFSolver":
        "Empty marker (tag) class with no attributes or methods. PySCF uses it to "
        "recognise state-averaged MCSCF objects (e.g. in gradients and in "
        "\\code{\\link{mcscf_newton}}); it is not used for calculations on its own.",
    "pyscf.mcscf.StateAverageMixFCISolver":
        "State-averaged solver built from several FCI solvers (e.g. for different spin "
        "or symmetry states): \\code{$kernel()} runs each solver for its own "
        "\\code{nroots}, collects all state energies in \\code{$e_states} and returns "
        "the weighted average energy. It is normally created by "
        "\\code{\\link{mcscf_state_average_mix}}.",
    "pyscf.mcscf.StateAverageMixFCISolver_solver_args":
        "Container that marks an argument as having one entry per FCI solver; used "
        "internally by \\code{\\link{mcscf_StateAverageMixFCISolver}} to hand each "
        "solver its own entry. Indexing returns the entry, or \\code{NULL} if the "
        "wrapped data is \\code{NULL}.",
    "pyscf.mcscf.StateAverageMixFCISolver_state_args":
        "Container that marks an argument as having one entry per electronic state "
        "(e.g. CI vectors); used internally by "
        "\\code{\\link{mcscf_StateAverageMixFCISolver}} to hand each solver the entries "
        "of its states. Indexing returns the entry, or \\code{NULL} if the wrapped data "
        "is \\code{NULL}.",
    "pyscf.mcscf.StateSpecificFCISolver":
        "Mixin class that turns an FCI solver into a state-specific solver: "
        "\\code{$kernel()} solves for \\code{state + 1} roots and returns the energy and "
        "CI vector of root \\code{state} only. It is normally combined with an FCI "
        "solver class by \\code{\\link{mcscf_state_specific_}}.",
    "pyscf.mcscf.UCASCI":
        "Creates a spin-unrestricted complete active space configuration interaction "
        "(UCASCI) object based on UHF orbitals, with a UHF FCI solver; run it with "
        "\\code{$kernel()}. Density fitting and point-group symmetry are not used.",
    "pyscf.mcscf.UCASSCF":
        "Creates a spin-unrestricted complete active space self-consistent field "
        "(UCASSCF) object based on UHF orbitals; run it with \\code{$kernel()}. Density "
        "fitting is not used.",
    "pyscf.mrpt.sc_nevpt":
        "Deprecated: computes the strongly contracted NEVPT2 correlation energy "
        "(Hartree) of a CASCI/CASSCF object by running "
        "\\code{\\link{mrpt_NEVPT}(mc)$kernel()}, and returns it. A deprecation warning "
        "is issued.",
}

BY_FUNCTION = {
    "pyscf.mcpdft.CASCIPDFT": {
        "mc_or_mf_or_mol": _MC_OR_MF_OR_MOL,
        "ot": _OT,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE,
    },
    "pyscf.mcpdft.CASSCFPDFT": {
        "mc_or_mf_or_mol": _MC_OR_MF_OR_MOL,
        "ot": _OT,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE,
        "frozen": _FROZEN,
    },
    "pyscf.mcpdft.get_mcpdft_child_class": {
        "mc": "A CASCI or CASSCF object (e.g. from \\code{\\link{mcscf_CASSCF}}); its "
              "SCF object, \\code{ncas} and \\code{nelecas} are used to create the "
              "MC-PDFT object and all its attributes are copied to it.",
        "ot": _OT,
    },
    "pyscf.mcscf.CASCI": {
        "mf_or_mol": _MF_OR_MOL_R,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE,
    },
    "pyscf.mcscf.CASSCF": {
        "mf_or_mol": _MF_OR_MOL_R,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE,
        "frozen": _FROZEN,
    },
    "pyscf.mcscf.density_fit": {
        "mc": "A CASCI or CASSCF object, e.g. from \\code{\\link{mcscf_CASSCF}}.",
        "auxbasis": _AUXBASIS + " If the SCF object of \\code{mc} is density-fitted "
                    "with the same (or no requested) auxiliary basis, its DF object is reused.",
        "with_df": "A density-fitting object (e.g. from \\code{\\link{df_DF}}) that provides "
                   "the DF integrals. If \\code{NULL}, the DF object of the SCF object of "
                   "\\code{mc} is reused when it matches \\code{auxbasis}, otherwise a new one "
                   "is built for \\code{mc$mol} with \\code{auxbasis}.",
    },
    "pyscf.mcscf.DFCASCI": {
        "mf_or_mol": _MF_OR_MOL_DF,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "auxbasis": _AUXBASIS,
        "ncore": _NCORE,
    },
    "pyscf.mcscf.DFCASSCF": {
        "mf_or_mol": _MF_OR_MOL_DF,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "auxbasis": _AUXBASIS,
        "ncore": _NCORE,
        "frozen": _FROZEN,
    },
    "pyscf.mcscf.get_spin_square": {
        "casdm1": "Matrix (ncas x ncas). Spin-traced one-particle density matrix of the "
                  "active space, e.g. the first element returned by "
                  "\\code{mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)}.",
        "casdm2": "Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density "
                  "matrix of the active space, e.g. the second element returned by "
                  "\\code{mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)}.",
    },
    "pyscf.mcscf.make_rdm12": {
        "casscf": "A spin-restricted CASCI or CASSCF object (e.g. from "
                  "\\code{\\link{mcscf_CASSCF}}); its \\code{fcisolver}, \\code{ncas}, "
                  "\\code{nelecas} and \\code{ncore} are used.",
        "mo_coeff": "Matrix (nao x nmo) of spin-restricted MO coefficients used to "
                    "transform the density matrices to the AO basis; \\code{NULL} uses "
                    "\\code{casscf$mo_coeff}. UHF-type (alpha/beta) coefficients are not allowed.",
        "ci": "CI vector of the active space passed to the FCI solver's "
              "\\code{$make_rdm12()}; \\code{NULL} uses \\code{casscf$ci}.",
    },
    "pyscf.mcscf.make_spin_casdm1": {
        "casdm1": "Matrix (ncas x ncas). Spin-traced one-particle density matrix of the "
                  "active space, as returned by the FCI solver's \\code{$make_rdm12()}.",
        "casdm2": "Array (ncas x ncas x ncas x ncas). Spin-traced two-particle density "
                  "matrix of the active space, as returned by the FCI solver's "
                  "\\code{$make_rdm12()}.",
        "spin": "Numeric. Total spin quantum number S of the state. If \\code{NULL}, it "
                "is computed from <S^2> (\\code{\\link{mcscf_get_spin_square}}) as "
                "sqrt(<S^2> + 1/4) - 1/2.",
        "nelec": "Numeric. Total number of active electrons. If \\code{NULL}, it is "
                 "computed as the trace of \\code{casdm1}.",
    },
    "pyscf.mcscf.select_mo_by_irrep": {
        "casscf": "A CASCI or CASSCF object. Not used: the function stops with an error "
                  "before using any argument.",
        "cas_occ_num": "Not used: the function stops with an error before using any "
                       "argument; see \\code{\\link{mcscf_caslst_by_irrep}}.",
        "mo": "Not used: the function stops with an error before using any argument.",
        "base": "Not used: the function stops with an error before using any argument.",
    },
    "pyscf.mcscf.StateAverageFCISolver": {
        "fcibase": _FCIBASE,
        "weights": "Numeric vector of state weights; its length sets the number of "
                   "roots (\\code{$nroots}) and the energies and density matrices are "
                   "averaged with these weights.",
        "wfnsym": _WFNSYM,
    },
    "pyscf.mcscf.StateAverageMCSCF": {
        "my_mc": "A CASCI or CASSCF object (e.g. from \\code{\\link{mcscf_CASSCF}}) "
                 "whose attributes are copied into the new object.",
        "fcisolver": "A state-averaged FCI solver (an object of class "
                     "\\code{\\link{mcscf_StateAverageFCISolver}} or "
                     "\\code{\\link{mcscf_StateAverageMixFCISolver}}) assigned to "
                     "\\code{$fcisolver}; \\code{$weights} and \\code{$e_states} are "
                     "taken from it.",
    },
    "pyscf.mcscf.StateAverageMixFCISolver": {
        "fcisolvers": "List of FCI solver objects (e.g. from \\code{\\link{fci_solver}}), "
                      "each with its own \\code{nroots}; the attributes of the first "
                      "solver are copied into the new object.",
        "weights": "Numeric vector of state weights, one per state in the order of the "
                   "solvers and their roots; its length sets \\code{$nroots}.",
    },
    "pyscf.mcscf.StateAverageMixFCISolver_solver_args": {
        "data": "A list (or vector) with one entry per FCI solver, or \\code{NULL}.",
    },
    "pyscf.mcscf.StateAverageMixFCISolver_state_args": {
        "data": "A list (or vector) with one entry per state, e.g. CI vectors, or "
                "\\code{NULL}.",
    },
    "pyscf.mcscf.StateSpecificFCISolver": {
        "fcibase": _FCIBASE,
        "state": "Integer. 0-based index of the target root (0 = ground state); the "
                 "solver computes \\code{state + 1} roots.",
        "wfnsym": _WFNSYM,
    },
    "pyscf.mcscf.UCASCI": {
        "mf_or_mol": _MF_OR_MOL_U,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE_U,
    },
    "pyscf.mcscf.UCASSCF": {
        "mf_or_mol": _MF_OR_MOL_U,
        "ncas": _NCAS,
        "nelecas": _NELECAS,
        "ncore": _NCORE_U,
        "frozen": _FROZEN,
    },
    "pyscf.mcscf.newton": {
        "mc": "A CASSCF object (e.g. from \\code{\\link{mcscf_CASSCF}}), possibly "
              "state-averaged; its attributes are copied into the returned second-order "
              "CASSCF object.",
    },
    "pyscf.mrpt.sc_nevpt": {
        "mc": "A converged CASCI or CASSCF object, e.g. from "
              "\\code{\\link{mcscf_CASSCF}}.",
        "ci": "Ignored (only triggers a warning); for excited states use "
              "\\code{\\link{mrpt_NEVPT}} with its \\code{root} argument.",
        "verbose": "Not used: the function does not pass it on; the NEVPT2 calculation "
                   "uses the verbosity of \\code{mc}.",
    },
}
