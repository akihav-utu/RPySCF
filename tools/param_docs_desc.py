"""Descriptions for help pages whose PySCF 2.15.0 docstring has no usable
opening sentence (it starts with an example, an argument list or an attribute
list). Written from the PySCF source; every statement is checked by
tools/desc_tests.R. The first sentence is also used as the page title.

DESCRIPTIONS: python path -> description (Rd markup).
BY_FUNCTION: (none here)
"""
_M = " [Reconstructed based on pyscf source code, tested to work.]"

_KS = ("Kohn-Sham DFT mixin class: the part shared by all Kohn-Sham objects "
       "(restricted, unrestricted, relativistic). It adds the exchange-correlation "
       "settings \\code{xc}, \\code{nlc}, \\code{omega}, \\code{grids} and "
       "\\code{nlcgrids} (see the arguments) and the methods to compute the "
       "XC energy and potential. It cannot be created on its own: use "
       "\\code{\\link{dft_RKS}}, \\code{\\link{dft_UKS}}, \\code{\\link{dft_ROKS}}, "
       "\\code{\\link{dft_GKS}} or \\code{\\link{x2c_UKS}}, whose objects are all "
       "KohnShamDFT instances. \\code{pyscf.dft.KohnShamDFT}, "
       "\\code{pyscf.tddft.KohnShamDFT} and \\code{pyscf.tdscf.KohnShamDFT} are the "
       "same Python class (\\code{pyscf.dft.rks.KohnShamDFT}); in Python it is used "
       "with \\code{isinstance(mf, KohnShamDFT)} to tell DFT from Hartree-Fock "
       "objects." + _M)

DESCRIPTIONS = {
    "pyscf.gto.cart2zmat":
        "Converts Cartesian coordinates to a Z-matrix: \\code{coord} is a matrix "
        "with one row (x, y, z) per atom, and the result is a single string with "
        "one line per atom and no atom symbols. The first line is \\code{1}; the "
        "next lines give, with 1-based atom numbers, the reference atom and "
        "distance, then the reference atom and angle (degrees), then the reference "
        "atom and dihedral angle (degrees). Distances are in the units of "
        "\\code{coord}. Prefix each line with an atom symbol to get a Z-matrix "
        "that \\code{\\link{gto_from_zmatrix}} or the \\code{atom} argument of "
        "\\code{\\link{gto_M}} accepts." + _M,
    "pyscf.gto.from_zmatrix":
        "Converts a Z-matrix string to Cartesian coordinates: returns a list with "
        "one \\code{list(symbol, c(x, y, z))} per atom. Each line (lines separated "
        "by newlines or \\code{;}) has an atom symbol followed by up to three "
        "pairs of (1-based reference atom, value): distance, angle (degrees) and "
        "dihedral angle (degrees). The first atom is put at the origin, the second "
        "on the x axis and the third in the xz plane; coordinates are in the units "
        "of the distances. \\code{\\link{gto_M}} also accepts a Z-matrix directly "
        "as \\code{atom}." + _M,
    "pyscf.scf.remove_linear_dep_":
        "Deprecated: makes an SCF object handle a (nearly) linearly dependent "
        "basis, and returns the same object, modified in place. If the condition "
        "number of the overlap matrix is below \\code{1/lindep} (and "
        "\\code{force_pivoted_cholesky} is \\code{FALSE}) nothing is changed. "
        "Otherwise the generalized eigenvalue solver of the object is replaced: "
        "canonical orthogonalization that drops overlap eigenvalues below "
        "\\code{threshold}, or, for a condition number beyond machine precision or "
        "with \\code{force_pivoted_cholesky = TRUE}, partial (pivoted) Cholesky "
        "orthogonalization. PySCF now removes linear dependencies in the SCF "
        "procedure by default (settings \\code{pyscf.scf.hf.remove_overlap_zero_eigenvalue} "
        "and \\code{pyscf.scf.hf.overlap_zero_eigenvalue_threshold}), and this "
        "function issues a Python \\code{DeprecationWarning}." + _M,
    "pyscf.dft.KohnShamDFT": _KS,
    "pyscf.tddft.KohnShamDFT": _KS,
    "pyscf.tdscf.KohnShamDFT": _KS,
    "pyscf.x2c.RKS":
        "Kramers-restricted X2C relativistic Kohn-Sham object. It uses the exact "
        "two-component (X2C) Hamiltonian, for a closed-shell molecule, and needs the optional Python library \\code{zquatev} "
        "(quaternion eigenvalue solver); without it, creating the object gives "
        "an error. For a calculation without \\code{zquatev} use "
        "\\code{\\link{x2c_UKS}}." + _M,
    "pyscf.x2c.UKS":
        "Two-component X2C relativistic Kohn-Sham object. It uses the exact "
        "two-component (X2C) Hamiltonian, including scalar-relativistic and "
        "spin-orbit effects. The orbitals are complex and expanded in the j-adapted spinor "
        "basis (\\code{mol$nao_2c()} functions), so \\code{mo_coeff} is a complex "
        "matrix; set the functional with \\code{xc} and run it with "
        "\\code{$kernel()}." + _M,
}

BY_FUNCTION = {}
