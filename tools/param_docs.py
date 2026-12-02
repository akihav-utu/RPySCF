"""Argument descriptions for PySCF functions whose docstrings document no
arguments (help pages that would otherwise only say "See the PySCF
documentation."). Used by tools/generate_wrappers.py when the docstring has
no entry for an argument; a docstring entry always takes precedence.

The texts were written from the PySCF 2.15.0 source of each function. They
are Rd text (roxygen with @noMd): use \\code{} and \\link{}. Keys are Python
argument names (the R name may differ, e.g. _basis -> basis_).

COMMON: arguments that mean the same in every PySCF function.
BY_FUNCTION: per function ('pyscf.gto.conc_mol'), overrides COMMON.
DESCRIPTIONS: description paragraph (Rd) for objects without a docstring;
also gives the title when the page would otherwise have a generic one.
"""

MOLE = ("A PySCF \\code{Mole} object (molecule with atoms and basis set), "
        "e.g. from \\code{\\link{gto_M}}.")

COMMON = {
    "mol1": "The first molecule: " + MOLE,
    "mol2": "The second molecule: " + MOLE,
    "mf": "An SCF (Hartree-Fock or Kohn-Sham) object, e.g. from "
          "\\code{\\link{scf_RHF}} or \\code{\\link{dft_RKS}}.",
    "l": "Integer. Angular momentum quantum number (0 = s, 1 = p, 2 = d, ...).",
    "kappa": "Integer. Relativistic quantum number kappa of the spinor shell: 0 "
             "for both j = l - 1/2 and j = l + 1/2, a negative value for j = l + 1/2 "
             "only, a positive value for j = l - 1/2 only.",
    "gpname": "Character. Point group symbol, e.g. \\code{\"D2h\"}, \\code{\"C2v\"}, "
              "\\code{\"Dooh\"}.",
    "orbsym": "Integer vector. Irrep ID of each orbital (as in "
              "\\code{\\link{symm_label_orb_symm}} with \\code{mol$irrep_id}).",
}

_PROJ_MOL1 = "Molecule of the input (basis set 1): " + MOLE
_PROJ_MOL2 = "Molecule to project onto (basis set 2): " + MOLE
_DM1 = ("Density matrix in the AO basis of \\code{mol1}: a matrix, or an array "
        "of matrices (e.g. alpha and beta) projected one by one.")
_MO1 = ("Orbital coefficients in the AO basis of \\code{mol1} (AOs in rows): a "
        "matrix, or a list of matrices (e.g. alpha and beta) projected one by one.")

BY_FUNCTION = {
    "pyscf.gto.bse_predefined_ecp": {
        "basis_name": "Character. Name of a basis set from the Basis Set Exchange "
                      "(BSE) that defines ECPs for some elements, e.g. \\code{\"def2-svp\"}. "
                      "Anything other than a string gives \\code{list(NULL, NULL)}.",
        "elements": "Element symbols or nuclear charges (one value or a vector), "
                    "e.g. \\code{c(\"I\", \"H\")}.",
    },
    "pyscf.gto.cart2zmat": {
        "coord": "Numeric matrix of Cartesian coordinates, one row (x, y, z) per atom.",
    },
    "pyscf.gto.conc_env": {
        "atm1": "Integer matrix \\code{_atm} (atom data for libcint) of the first "
                "molecule, \\code{mol1$`_atm`}.",
        "bas1": "Integer matrix \\code{_bas} (shell data) of the first molecule, "
                "\\code{mol1$`_bas`}.",
        "env1": "Numeric vector \\code{_env} (coordinates, exponents, coefficients) "
                "of the first molecule, \\code{mol1$`_env`}.",
        "atm2": "Integer matrix \\code{_atm} of the second molecule, \\code{mol2$`_atm`}.",
        "bas2": "Integer matrix \\code{_bas} of the second molecule, \\code{mol2$`_bas`}.",
        "env2": "Numeric vector \\code{_env} of the second molecule, \\code{mol2$`_env`}.",
    },
    "pyscf.gto.contract": {
        "basis": "A basis set in PySCF's internal format (a list of shells, each "
                 "\\code{list(l, c(exponent, coefficients...), ...)}), e.g. from "
                 "\\code{\\link{gto_load}} or \\code{\\link{gto_uncontract}}.",
    },
    "pyscf.gto.expand_etbs": {
        "etbs": "A list of even-tempered basis specifications, each "
                "\\code{list(l, n, alpha, beta)}: angular momentum, number of functions, "
                "smallest exponent and ratio (exponents alpha * beta^i, i = 0, ..., n - 1); "
                "see \\code{\\link{gto_expand_etb}}.",
    },
    "pyscf.gto.format_ecp": {
        "ecp_tab": "A named list with one entry per element (or atom label): either "
                   "the name of an ECP (e.g. \\code{\"lanl2dz\"}) or the ECP in "
                   "internal format, as given to \\code{mol$ecp}.",
    },
    "pyscf.gto.eval_gto": {
        "ao_loc": "Integer vector of AO offsets of the shells, as from "
                  "\\code{mol$ao_loc_nr()} (or \\code{mol$ao_loc_2c()} for spinors). "
                  "\\code{NULL}: computed from \\code{mol} and \\code{eval_name}.",
    },
    "pyscf.gto.from_zmatrix": {
        "atomstr": "Character. A Z-matrix, one atom per line (or separated by "
                   "\\code{;}): symbol, then (atom, distance), (atom, angle) and "
                   "(atom, dihedral) with 1-based atom numbers; angles in degrees.",
    },
    "pyscf.gto.gaussian_int": {
        "n": "Power n of x in the integrand x^n exp(-alpha x^2).",
        "alpha": "Positive number. Gaussian exponent alpha.",
    },
    "pyscf.gto.is_au": {
        "unit": "Character. A length unit, e.g. \\code{\"Bohr\"}, \\code{\"AU\"} "
                "(both atomic units) or \\code{\"Angstrom\"}; matched case-insensitively.",
    },
    "pyscf.gto.load_ecp": {
        "filename_or_basisname": "Character. Name of an ECP or basis set with ECPs "
                                 "(e.g. \\code{\"lanl2dz\"}), or the path of a file "
                                 "with ECPs in NWChem format.",
        "symb": "Character. Element symbol, e.g. \\code{\"I\"}.",
    },
    "pyscf.gto.loads": {
        "molstr": "Character. A JSON string written by \\code{mol$dumps()}.",
    },
    "pyscf.gto.uncontracted_basis": {
        "_basis": "A basis set in PySCF's internal format (a list of shells), e.g. "
                  "\\code{mol$`_basis`[[\"He\"]]} or from \\code{\\link{gto_load}}.",
    },
    "pyscf.gto.unpack": {
        "moldic": "A named list of \\code{Mole} attributes, as produced by "
                  "\\code{mol$pack()}.",
    },
    "pyscf.scf.mom_occ_": {
        "mf": "An unrestricted, restricted open-shell or general SCF object (e.g. "
              "from \\code{\\link{scf_UHF}}); modified in place.",
        "occorb": "Orbital coefficients of the reference (initial) orbitals: for UHF "
                  "a list or array of the alpha and beta coefficient matrices, for "
                  "ROHF one matrix.",
        "setocc": "Occupation numbers of the reference orbitals: for UHF and ROHF "
                  "two vectors (alpha, beta) of 0/1 values, for GHF one vector.",
    },
    "pyscf.scf.smearing": {
        "sigma": "Smearing width (electronic temperature) in Hartree, e.g. 0.01. "
                 "\\code{NULL} or 0 means no smearing (integer occupations).",
        "method": "Character. \\code{\"fermi\"} for Fermi-Dirac smearing; any "
                  "other value (e.g. \\code{\"gaussian\"}) gives Gaussian smearing.",
        "mu0": "Chemical potential (Fermi level) in Hartree. \\code{NULL} (default): "
               "mu is optimized so that the occupations sum to the number of "
               "electrons. A value fixes mu instead (one value, or two values for "
               "alpha and beta with \\code{fix_spin = TRUE}).",
        "fix_spin": "Logical. For UHF/UKS: \\code{TRUE} keeps the numbers of alpha "
                    "and beta electrons fixed, with separate Fermi levels; "
                    "\\code{FALSE} uses one common Fermi level.",
    },
    "pyscf.scf.float_occ_": {
        "mf": "An unrestricted SCF object (e.g. from \\code{\\link{scf_UHF}}); "
              "modified in place.",
    },
    "pyscf.scf.project_dm_nr2nr": {"mol1": _PROJ_MOL1, "dm1": _DM1, "mol2": _PROJ_MOL2},
    "pyscf.scf.project_dm_nr2r": {"mol1": _PROJ_MOL1, "dm1": _DM1, "mol2": _PROJ_MOL2},
    "pyscf.scf.project_dm_r2r": {"mol1": _PROJ_MOL1, "dm1": _DM1, "mol2": _PROJ_MOL2},
    "pyscf.scf.project_mo_nr2nr": {"mol1": _PROJ_MOL1, "mo1": _MO1, "mol2": _PROJ_MOL2},
    "pyscf.scf.project_mo_nr2r": {"mol1": _PROJ_MOL1, "mo1": _MO1, "mol2": _PROJ_MOL2},
    "pyscf.scf.project_mo_r2r": {"mol1": _PROJ_MOL1, "mo1": _MO1, "mol2": _PROJ_MOL2},
    "pyscf.dft.original_becke": {
        "g": "Numeric vector of the elliptical coordinate differences mu (between -1 "
             "and 1) of Becke's atomic partition; the function is applied to them.",
    },
    "pyscf.dft.stratmann": {
        "g": "Numeric vector of the elliptical coordinate differences mu (between -1 "
             "and 1) of the atomic partition; the function is applied to them.",
    },
    "pyscf.lo.lowdin": {
        "s": "Overlap matrix (symmetric, positive definite), e.g. "
             "\\code{mol$intor(\"int1e_ovlp\")}. The result is S^(-1/2).",
    },
    "pyscf.md.set_seed": {
        "seed": "Integer seed for the random number generator of the molecular "
                "dynamics module (initial velocities, thermostats).",
    },
    "pyscf.qmmm.qmmm_grad_for_scf": {
        "scf_grad": "A gradients object of a QM/MM SCF calculation, e.g. "
                    "\\code{mf$nuc_grad_method()} where \\code{mf} comes from "
                    "\\code{\\link{qmmm_mm_charge}}.",
    },
    "pyscf.symm.alias_axes": {
        "axes": "3 x 3 numeric matrix; its rows are the x, y and z axes to rename.",
        "ref": "3 x 3 numeric matrix; reference axes (rows), e.g. \\code{diag(3)}.",
    },
    "pyscf.symm.eigh": {
        "h": "Symmetric (Hermitian) matrix in a symmetry-adapted basis, e.g. a Fock "
             "or core Hamiltonian matrix transformed with \\code{mol$symm_orb}.",
    },
    "pyscf.symm.is_identical_geometry": {
        "coords1": "Numeric matrix of the first geometry, one row (x, y, z) per atom.",
        "coords2": "Numeric matrix of the second geometry, same shape as \\code{coords1}.",
        "weights": "Numeric vector with one weight per atom (PySCF uses the nuclear "
                   "charges), used in the Casimir tensors that are compared.",
    },
    "pyscf.symm.linearmole_symm_descent": {
        "gpname": "Character. Point group of the linear molecule, \\code{\"Dooh\"} or "
                  "\\code{\"Coov\"}.",
        "irrep_id": "Integer irrep ID(s) in the linear group; the result is the ID "
                    "in D2h or C2v.",
    },
    "pyscf.symm.rotation_mat": {
        "vec": "Numeric vector of length 3, the rotation axis (normalized internally).",
        "theta": "Rotation angle in radians.",
    },
    "pyscf.symm.route": {
        "target": "Integer irrep ID of the wanted determinant (product of the "
                  "occupied orbitals' irreps).",
        "nelec": "Integer. Number of orbitals (electrons) to pick.",
    },
    "pyscf.symm.std_symb": {
        "gpname": "Character. Point group symbol in any letter case, e.g. "
                  "\\code{\"d2h\"}; returned as \\code{\"D2h\"}.",
    },
    "pyscf.symm.symm_identical_atoms": {
        "atoms": "Atoms in PySCF's internal format, as in \\code{mol$`_atom`}: a list "
                 "of \\code{list(symbol, c(x, y, z))}, in the symmetry frame.",
    },
}


MARK_SOURCE = "[Reconstructed based on pyscf source code, tested to work.]"
MARK_PROSE = "[Taken from pyscf help prose]"
MARK_UNTESTED = "[Reconstructed based on pyscf source code, not tested.]"


def _apply_tests(group, descriptions, by_function, common=None):
    """Apply tools/param_tests_<group>.py (R tests of the Part A/B texts):
    CORRECTIONS replace texts, and each text gets the marker of its BASIS
    (tested) or MARK_UNTESTED. Keys: argument name, "__description__" for a
    DESCRIPTIONS entry, path "COMMON" for COMMON texts."""
    try:
        t = _importlib.import_module("param_tests_" + group)
    except ImportError:
        return
    def target(path, key):
        if path == "COMMON":
            return common, key
        if key == "__description__":
            return descriptions, path
        return by_function.get(path), key
    for path, d in t.CORRECTIONS.items():
        for key, text in d.items():
            dct, k = target(path, key)
            assert dct is not None and k in dct, f"{group}: no text {path} {key}"
            dct[k] = text
    for src, tested in ((t.TESTS, True), (t.UNTESTED, False)):
        for path, d in src.items():
            for key in d:
                dct, k = target(path, key)
                assert dct is not None and k in dct, f"{group}: no text {path} {key}"
                if "[Reconstructed" in dct[k] or "[Taken from" in dct[k]:
                    continue
                basis = t.BASIS.get(path, {}).get(key, "source")
                mark = (MARK_PROSE if basis == "prose" else MARK_SOURCE) if tested else MARK_UNTESTED
                dct[k] = dct[k].rstrip() + " " + mark


import importlib as _importlib  # noqa: E402
_apply_tests("partb", {}, BY_FUNCTION, COMMON)

DESCRIPTIONS = {}

# Texts for objects without any docstring (help pages that had only "See the
# PySCF documentation."), one file per group of modules, written from the
# PySCF 2.15.0 source: param_docs_core.py (gto, scf, dft, lo, hessian,
# geomopt), param_docs_symm.py, param_docs_mcscf.py (mcscf, mcpdft, mrpt),
# param_docs_post.py (cc, ci, fci, mp, eph, gw, qmmm, tddft, tdscf),
# param_docs_desc.py (pages whose docstring has no opening sentence).
import importlib as _importlib  # noqa: E402

for _part in ("core", "symm", "mcscf", "post", "desc"):
    _m = _importlib.import_module("param_docs_" + _part)
    _apply_tests(_part, _m.DESCRIPTIONS, _m.BY_FUNCTION)
    _dup = set(DESCRIPTIONS) & set(_m.DESCRIPTIONS)
    assert not _dup, f"duplicate descriptions: {_dup}"
    DESCRIPTIONS.update(_m.DESCRIPTIONS)
    for _k, _v in _m.BY_FUNCTION.items():
        BY_FUNCTION.setdefault(_k, {}).update(_v)


# Texts for arguments that PySCF 2.15.0 leaves undocumented (also when the
# object has a docstring), one file per group of modules: args_docs_gto.py
# (gto, symm), args_docs_scf.py (scf, dft, df, sgx, lo, grad, hessian,
# ao2mo, solvent, qmmm), args_docs_corr.py (cc, ci, adc, agf2, mp),
# args_docs_mc.py (mcscf, fci, mrpt, tddft, tdscf). Each defines TEXTS
# (tested in R; the tests are in TESTS and in tools/args_tests_<group>.R),
# UNTESTED and BASIS ("source" or "prose"). A marker is appended to each text.
ARG_TEXTS = {}          # python path -> {arg: Rd text with marker}
for _part in ("gto", "scf", "corr", "mc"):
    try:
        _m = _importlib.import_module("args_docs_" + _part)
    except ImportError:
        continue
    _basis = getattr(_m, "BASIS", {})
    for _path, _args in _m.TEXTS.items():
        for _a, _t in _args.items():
            _mk = MARK_PROSE if _basis.get(_path, {}).get(_a) == "prose" else MARK_SOURCE
            ARG_TEXTS.setdefault(_path, {})[_a] = f"{_t.rstrip()} {_mk}"
    for _path, _args in getattr(_m, "UNTESTED", {}).items():
        for _a, (_t, _why) in _args.items():
            _mk = MARK_PROSE if _basis.get(_path, {}).get(_a) == "prose" else MARK_UNTESTED
            ARG_TEXTS.setdefault(_path, {})[_a] = f"{_t.rstrip()} {_mk}"
