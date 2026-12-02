"""Help texts for object attributes that the PySCF 2.15.0 docstrings do not
describe (section 'Attributes' of a help page; they read "See the PySCF
documentation." before). Written from the PySCF source and checked by
tools/attr_tests.R.

An attribute name has the same meaning on every page; where the default or the
behaviour depends on the kind of object (e.g. what is written to `chkfile`),
FAMILY rules give the text for a group of Python paths (first match wins), and
ATTR_TEXTS is the text for all other pages.

attr_text(python_path, name) returns the Rd text (with marker) or "".
"""
MARK = " [Reconstructed based on pyscf source code, tested to work.]"
MARK_PROSE = " [Taken from pyscf help prose]"

_CHK_POST = ("Name of the HDF5 checkpoint file of this calculation. It starts as the file "
             "of the SCF object (\\code{mf$chkfile}), so the results go into the same "
             "file as the SCF results; \\code{NULL} writes nothing. ")

# (python paths or prefixes ending in "."), {name: text}
FAMILY = [
    (("pyscf.cc.BCCD",),
     {"chkfile": _CHK_POST + "Neither \\code{$kernel()} nor \\code{$dump_chk()} writes to "
                             "it for a BCCD object." + MARK}),
    (("pyscf.cc.",),
     {"chkfile": _CHK_POST + "\\code{$kernel()} does not write to it; \\code{$dump_chk()} "
                             "writes the correlation energy and the amplitudes (group "
                             "\\code{\"ccsd\"}; \\code{\"rccsdt\"}, \\code{\"rccsdtq\"} or "
                             "\\code{\"uccsdt\"} for the higher-order methods)." + MARK}),
    (("pyscf.ci.",),
     {"chkfile": _CHK_POST + "\\code{$kernel()} does not write to it; \\code{$dump_chk()} "
                             "writes the correlation energy and the CI vector (group "
                             "\\code{\"cisd\"}; \\code{\"ccsd\"} for QCISD)." + MARK}),
    (("pyscf.adc.",),
     {"chkfile": ("Name of an HDF5 checkpoint file, copied from the SCF object "
                  "(\\code{mf$chkfile}). ADC objects do not write to it (they have no "
                  "\\code{$dump_chk()} method)." + MARK),
      "scf_energy": ("Reference (SCF) energy in Hartree: \\code{mf$e_tot}. Only when "
                     "\\code{frozen} and \\code{mo_coeff} are both given (and "
                     "\\code{mo_energy} is not), it is the Hartree-Fock energy recomputed "
                     "with those orbitals. \\code{$kernel_gs()} returns the ground-state "
                     "correlation energy (also stored as \\code{e_corr}); the ground-state "
                     "total energy is \\code{scf_energy + e_corr}." + MARK)}),
    (("pyscf.agf2.",),
     {"chkfile": _CHK_POST + "\\code{$kernel()} writes the molecule and the AGF2 results "
                             "(Green's function and self-energy; groups \\code{\"mol\"} and "
                             "\\code{\"agf2\"})." + MARK,
      "e_1b": ("One-body part of the AGF2 total energy (Hartree), so that "
               "\\code{e_tot = e_1b + e_2b}. It starts as \\code{mf$e_tot} and is updated "
               "by \\code{$kernel()}." + MARK)}),
    (("pyscf.tddft.", "pyscf.tdscf."),
     {"chkfile": _CHK_POST + "\\code{$kernel()} writes the excitation energies and "
                             "vectors (\\code{\"tddft/e\"} and \\code{\"tddft/xy\"})." + MARK}),
    (("pyscf.mcscf.UCASSCF",),
     {"chkfile": ("Name of an HDF5 checkpoint file for the CASSCF results; \\code{NULL} by "
                  "default, so nothing is written. When set, \\code{$kernel()} writes the "
                  "molecule and the CASSCF results (groups \\code{\"mol\"} and "
                  "\\code{\"mcscf\"})." + MARK)}),
    (("pyscf.mcscf.",),
     {"chkfile": _CHK_POST + "\\code{$kernel()} writes the molecule and the CASSCF results "
                             "(orbitals, energies, CI vector; groups \\code{\"mol\"} and "
                             "\\code{\"mcscf\"})." + MARK}),
    (("pyscf.solvent.",),
     {"e_tot": ("Total energy in Hartree including the solvation energy, set by "
                "\\code{$kernel()}; before that the \\code{e_tot} of the SCF object passed "
                "in." + MARK)}),
    (("pyscf.qmmm.QMMMSCF",),
     {"e_tot": ("Total energy in Hartree, set by \\code{$kernel()} (0 before): the QM "
                "energy in the field of the MM charges, including the interaction of the QM "
                "nuclei with the MM charges (not the interaction of the MM charges with each "
                "other)." + MARK)}),
    (("pyscf.mrpt.NEVPT",),
     {"e_tot": ("Total energy (Hartree) of the CASCI/CASSCF reference, copied from "
                "\\code{mc$e_tot}. \\code{$kernel()} does not change it; it returns the NEVPT2 "
                "correlation energy (also stored as \\code{e_corr}), so the NEVPT2 total "
                "energy is \\code{e_tot + e_corr}." + MARK),
      "e_cas": ("Active-space (CAS) energy of the reference in Hartree, copied from "
                "\\code{mc$e_cas}." + MARK)}),
]

ATTR_TEXTS = {
    "chkfile": ("Name of the HDF5 checkpoint file to which \\code{$kernel()} writes the "
                "molecule (group \\code{\"mol\"}) and the SCF results (group \\code{\"scf\"}: "
                "\\code{e_tot}, \\code{mo_energy}, \\code{mo_occ}, \\code{mo_coeff}). By "
                "default a new temporary file in PySCF's temporary directory; \\code{NULL} "
                "writes nothing. The results can be read back with "
                "\\code{pyscf_import(\"scf.chkfile\")$load(chkfile, \"scf\")}, or used as the "
                "initial guess of another calculation with \\code{init_guess = \"chkfile\"}."
                + MARK),
    "max_memory": ("Memory limit in MB for intermediate arrays (e.g. two-electron integrals "
                   "kept in memory). The initial value is \\code{mol$max_memory}: 4000 unless "
                   "set in \\code{gto_M(max_memory = ...)} or by the environment variable "
                   "\\code{PYSCF_MAX_MEMORY}." + MARK),
    "verbose": ("Print level of the PySCF output, from 0 (nothing) to 9: 1 errors, 2 "
                "warnings, 3 notes, 4 information such as the SCF iterations, 5 to 9 "
                "increasing debug output (the constants \\code{QUIET}, \\code{ERROR}, "
                "\\code{WARN}, \\code{NOTE}, \\code{INFO}, \\code{DEBUG} ... \\code{DEBUG4} of "
                "\\code{pyscf_import(\"lib.logger\")}). The initial value is "
                "\\code{mol$verbose}." + MARK),
    "delta_emp2": ("MP2 correction for the virtual orbitals left out by the frozen "
                   "natural orbitals (Hartree): the MP2 correlation energy with all virtual "
                   "orbitals minus that in the truncated natural-orbital space, computed when "
                   "the object is created. It is not included in \\code{e_corr} or "
                   "\\code{e_tot}; the corrected energy is \\code{e_tot + delta_emp2}." + MARK),
    "ac_pade_step_ratio": ("Ratio of the final to the initial step size of the frequency "
                           "points used in the Pade approximation of the analytic "
                           "continuation (\\code{ac = \"pade\"}); default 2/3. For an SCF "
                           "object with smearing \\code{$kernel()} sets it to 5/6." + MARK),
}


def attr_text(python, name):
    for paths, texts in FAMILY:
        if name in texts and any(python == p or (p.endswith(".") and python.startswith(p))
                                 for p in paths):
            return texts[name]
    return ATTR_TEXTS.get(name, "")
