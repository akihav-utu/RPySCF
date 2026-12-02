"""R tests for the curated help texts in param_docs_core.py (RPySCF, PySCF 2.15.0).

TESTS       = {python path: {key: R test code}}   key = argument name or "__description__"
BASIS       = {python path: {key: "source" | "prose"}}   (every key in TESTS and UNTESTED)
UNTESTED    = {python path: {key: reason}}
CORRECTIONS = {python path: {key: corrected Rd text}}   (TESTS tests the corrected text)

Each test is self-contained: it builds its own molecules and uses only base R
(stopifnot) plus the RPySCF wrappers (and reticulate for class / identity checks).
"""

_H2 = 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)\n'
_H2O = ('mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", '
        'basis = "sto-3g", verbose = 0)\n')
_OH = 'oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)\n'
_H2OSYM = ('msym <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", '
           'basis = "sto-3g", symmetry = TRUE, verbose = 0)\n')
_ERR = 'is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")\n'
_ERRMSG = ('err_msg <- function(expr) tryCatch({expr; ""}, '
           'error = function(e) conditionMessage(e))\n')
_ISA = 'isa <- function(obj, cls) reticulate::import_builtins()$isinstance(obj, cls)\n'
_SAME = 'same <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)\n'

TESTS, BASIS, UNTESTED, CORRECTIONS = {}, {}, {}, {}


def add(path, key, test, basis="source", correction=None):
    TESTS.setdefault(path, {})[key] = test
    BASIS.setdefault(path, {})[key] = basis
    if correction is not None:
        CORRECTIONS.setdefault(path, {})[key] = correction


def untested(path, key, reason, basis="source"):
    UNTESTED.setdefault(path, {})[key] = reason
    BASIS.setdefault(path, {})[key] = basis


D = "__description__"

# ------------------------------------------------------------------ gto
add("pyscf.gto.charge", D, '''stopifnot(gto_charge("O") == 8, gto_charge("Xe") == 54)
stopifnot(gto_charge("GHOST-O") == 0, gto_charge("Ghost-O") == 0)
stopifnot(gto_charge("X") == 0, gto_charge("X1") == 0)
stopifnot(identical(gto_charge(8.5), 8.5), identical(gto_charge(3L), 3L))
''')
add("pyscf.gto.charge", "symb_or_chg", '''stopifnot(gto_charge("O") == 8, gto_charge("Ghost-O") == 0, gto_charge("X") == 0)
stopifnot(identical(gto_charge(8), 8), identical(gto_charge(0L), 0L))
''')

add("pyscf.gto.core_configuration", D, _ERR + '''cc <- gto_core_configuration(10)
stopifnot(is.integer(cc), length(cc) == 4, identical(cc, c(2L, 1L, 0L, 0L)))
stopifnot(identical(gto_core_configuration(28), c(3L, 2L, 1L, 0L)))
stopifnot(is_err(gto_core_configuration(11)))
''')
add("pyscf.gto.core_configuration", "nelec_core", _ERR + '''stopifnot(identical(gto_core_configuration(2), c(1L, 0L, 0L, 0L)))
stopifnot(identical(gto_core_configuration(18L), c(3L, 2L, 0L, 0L)))
stopifnot(identical(gto_core_configuration(60), c(4L, 3L, 2L, 1L)))
stopifnot(is_err(gto_core_configuration(3)))
''')
add("pyscf.gto.core_configuration", "atom_symbol", _ERR + '''stopifnot(identical(gto_core_configuration(47, "La"), c(4L, 3L, 2L, 1L)))
stopifnot(identical(gto_core_configuration(58, "Yb"), c(4L, 3L, 2L, 1L)))
stopifnot(identical(gto_core_configuration(79, "Ac"), c(5L, 4L, 3L, 2L)))
stopifnot(identical(gto_core_configuration(90, "No"), c(5L, 4L, 3L, 2L)))
# outside the ranges / not an f element: no f-in-core configuration
stopifnot(is_err(gto_core_configuration(50, "Lu")), is_err(gto_core_configuration(80, "Lr")))
stopifnot(is_err(gto_core_configuration(50)), is_err(gto_core_configuration(50, "Ba")))
stopifnot(is_err(gto_core_configuration(46.5, "Ce")), is_err(gto_core_configuration(59, "Ce")))
''', correction=(
    "Character. Element symbol of the atom, e.g. \\code{\"Ce\"}. For the "
    "lanthanides La to Yb and the actinides Ac to No (Lu and Lr are not "
    "included) it enables the f-in-core ECP core configurations (47-58 and "
    "79-90 core electrons, respectively)."))

_INERTIA_REF = '''X <- mol$atom_coords(); m <- as.vector(mol$atom_mass_list())
inertia_ref <- function(m, X) {
  Xc <- sweep(X, 2, colSums(m * X) / sum(m))
  A <- crossprod(Xc * sqrt(m))
  diag(3) * sum(diag(A)) - A
}
'''
add("pyscf.gto.inertia_moment", D, _H2O + _INERTIA_REF + '''I <- gto_inertia_moment(mol)
stopifnot(is.matrix(I), all(dim(I) == c(3, 3)), isSymmetric(I, tol = 1e-12))
stopifnot(max(abs(I - inertia_ref(m, X))) < 1e-10)
# amu Bohr^2: moving the coordinates to Angstrom scales the tensor by 0.529177^2
Ia <- gto_inertia_moment(mol, coords = X * 0.52917721092)
stopifnot(max(abs(Ia - I * 0.52917721092^2)) < 1e-10)
# translation invariance (center of mass)
stopifnot(max(abs(gto_inertia_moment(mol, coords = sweep(X, 2, c(1, 2, 3), "+")) - I)) < 1e-10)
''')
add("pyscf.gto.inertia_moment", "mass", _H2O + _INERTIA_REF + _ERR + '''I0 <- gto_inertia_moment(mol)
stopifnot(max(abs(gto_inertia_moment(mol, mass = array(m)) - I0)) < 1e-12)
m2 <- c(16, 2, 2)
stopifnot(max(abs(gto_inertia_moment(mol, mass = array(m2)) - inertia_ref(m2, X))) < 1e-10)
# a plain numeric vector (sent as a Python list) is not accepted
stopifnot(is_err(gto_inertia_moment(mol, mass = m2)))
''', correction=(
    "Atomic masses, one per atom, as a one-dimensional array, e.g. "
    "\\code{array(c(16, 2, 2))} (a plain numeric vector is passed to Python as "
    "a list and gives an error); if NULL the masses from "
    "\\code{mol$atom_mass_list()} (atomic mass units) are used."))
add("pyscf.gto.inertia_moment", "coords", _H2O + _INERTIA_REF + '''I0 <- gto_inertia_moment(mol)
stopifnot(max(abs(gto_inertia_moment(mol, coords = X) - I0)) < 1e-12)
X2 <- X; X2[1, ] <- X2[1, ] + c(0, 0, 0.3)
stopifnot(max(abs(gto_inertia_moment(mol, coords = X2) - inertia_ref(m, X2))) < 1e-10)
''')

add("pyscf.gto.is_ghost_atom", D, _ERR + '''stopifnot(isTRUE(gto_is_ghost_atom(0L)), isFALSE(gto_is_ghost_atom(8L)))
stopifnot(isTRUE(gto_is_ghost_atom("GHOST-O")), isTRUE(gto_is_ghost_atom("ghost-H")),
          isTRUE(gto_is_ghost_atom("X")), isTRUE(gto_is_ghost_atom("X1")))
stopifnot(isFALSE(gto_is_ghost_atom("Xe")), isFALSE(gto_is_ghost_atom("XE")),
          isFALSE(gto_is_ghost_atom("O")), isFALSE(gto_is_ghost_atom("x")))
# a double (R default numeric) is not accepted
stopifnot(is_err(gto_is_ghost_atom(0)), is_err(gto_is_ghost_atom(8)))
''', correction=(
    "Tests whether an atom is a ghost atom: returns TRUE for an integer "
    "charge of 0 (e.g. \\code{0L}), for a symbol containing \\code{\"GHOST\"} "
    "(in any case), or for a symbol starting with upper-case \\code{\"X\"} "
    "(except \\code{\"Xe\"} and \\code{\"XE\"}), FALSE otherwise. A charge "
    "given as a double (e.g. \\code{0}) gives an error."))
add("pyscf.gto.is_ghost_atom", "symb_or_chg", _ERR + '''stopifnot(isTRUE(gto_is_ghost_atom("Ghost-O")), isTRUE(gto_is_ghost_atom("X")),
          isFALSE(gto_is_ghost_atom("O")))
stopifnot(isTRUE(gto_is_ghost_atom(0L)), isFALSE(gto_is_ghost_atom(1L)))
stopifnot(is_err(gto_is_ghost_atom(0)))
''', correction=(
    "An element symbol (character, e.g. \\code{\"O\"}, \\code{\"Ghost-O\"} or "
    "\\code{\"X\"}) or a nuclear charge given as an integer (e.g. \\code{0L}; a "
    "double such as \\code{0} gives an error). An integer charge of 0 counts "
    "as a ghost atom."))

_SAO = _H2O + _ERRMSG
add("pyscf.gto.search_ao_r", D, _SAO + '''msg <- err_msg(gto_search_ao_r(mol, 0L, 1L, 1.5, 0.5, 2L))
stopifnot(grepl("RuntimeError", msg), grepl("TODO", msg))
''')
for _a, _call in (("atm_id", "gto_search_ao_r(mol, {v}, 0L, 0.5, 0.5, 1L)"),
                  ("j", "gto_search_ao_r(mol, 0L, 0L, {v}, 0.5, 1L)"),
                  ("m", "gto_search_ao_r(mol, 0L, 0L, 0.5, {v}, 1L)"),
                  ("atmshell", "gto_search_ao_r(mol, 0L, 0L, 0.5, 0.5, {v})")):
    add("pyscf.gto.search_ao_r", _a, _SAO
        + "# any value: the function always raises RuntimeError('TODO')\n"
        + "for (v in list(0L, 1L, 99L, -1)) {\n"
        + "  stopifnot(grepl(\"TODO\", err_msg(" + _call.format(v="v") + ")))\n}\n",
        basis="prose" if _a == "atmshell" else "source")

# ------------------------------------------------------------------ scf
add("pyscf.scf.density_fit", D, _H2O + _ISA + _SAME + '''df <- pyscf_import("df")
mf <- scf_RHF(mol)
dmf <- scf_density_fit(mf)
stopifnot(!same(dmf, mf), isa(dmf, df$df_jk$`_DFHF`), !isa(mf, df$df_jk$`_DFHF`))
stopifnot(isa(dmf$with_df, df$DF))
dmf2 <- mf$density_fit()
stopifnot(identical(class(dmf2), class(dmf)))
e_df <- dmf$kernel(); e_ex <- scf_RHF(mol)$kernel()
stopifnot(abs(e_df - dmf2$kernel()) < 1e-10, abs(e_df - e_ex) > 1e-6, abs(e_df - e_ex) < 1e-2)
''', basis="prose")
add("pyscf.scf.density_fit", "auxbasis", _H2O + '''d1 <- scf_density_fit(scf_RHF(mol), auxbasis = "weigend")
stopifnot(identical(d1$with_df$auxbasis, "weigend"))
d2 <- scf_density_fit(scf_RHF(mol), auxbasis = list(O = "def2-universal-jfit", H = "weigend"))
d2$kernel(); stopifnot(d2$with_df$auxmol$nbas > 0)
# NULL: chosen from the AO basis and (for DFT) the functional
m2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "def2-svp", verbose = 0)
a_hf <- scf_density_fit(scf_RHF(m2))$with_df$auxbasis
a_pbe <- scf_density_fit(dft_RKS(m2, xc = "PBE"))$with_df$auxbasis
a_b3 <- scf_density_fit(dft_RKS(m2, xc = "B3LYP"))$with_df$auxbasis
stopifnot(is.character(a_hf), is.character(a_pbe), a_hf != a_pbe, a_hf == a_b3)
stopifnot(grepl("jkfit", a_hf), !grepl("jkfit", a_pbe))
''', basis="prose")
add("pyscf.scf.density_fit", "with_df", _H2O + _SAME + '''d0 <- scf_density_fit(scf_RHF(mol), auxbasis = "weigend")
d1 <- scf_density_fit(scf_RHF(mol), with_df = d0$with_df)
stopifnot(same(d1$with_df, d0$with_df))
d2 <- scf_density_fit(scf_RHF(mol), auxbasis = "weigend")
stopifnot(!same(d2$with_df, d0$with_df), same(d2$with_df$mol, mol), identical(d2$with_df$auxbasis, "weigend"))
''')
add("pyscf.scf.density_fit", "only_dfj", _H2O + '''dm <- scf_RHF(mol)$get_init_guess()
ref <- scf_RHF(mol)
dj <- scf_density_fit(scf_RHF(mol), only_dfj = TRUE)
dd <- scf_density_fit(scf_RHF(mol))
stopifnot(isTRUE(dj$only_dfj), isFALSE(dd$only_dfj))
K_ex <- ref$get_k(mol, dm); J_ex <- ref$get_j(mol, dm)
stopifnot(max(abs(dj$get_k(mol, dm) - K_ex)) < 1e-10)     # K exact
stopifnot(max(abs(dj$get_j(mol, dm) - J_ex)) > 1e-6)      # J fitted
stopifnot(max(abs(dj$get_j(mol, dm) - dd$get_j(mol, dm))) < 1e-10)
stopifnot(max(abs(dd$get_k(mol, dm) - K_ex)) > 1e-6)      # default: K fitted too
''', basis="prose")

_KS_CHECK = _ISA + 'dft <- pyscf_import("dft")\n'
add("pyscf.scf.DKS", D, _H2 + _KS_CHECK + '''dhf <- pyscf_import("scf")$dhf
ks <- scf_DKS(mol, xc = "PBE")
stopifnot(identical(ks$xc, "PBE"), identical(scf_DKS(mol)$xc, "LDA,VWN"))
stopifnot(identical(class(ks), class(dft_DKS(mol, xc = "PBE"))))
if (is.null(dhf$zquatev)) {
  stopifnot(isa(ks, dft$UDKS), !isa(ks, dft$RDKS))
} else {
  stopifnot(isa(ks, dft$RDKS))
}
e <- ks$kernel(); stopifnot(is.numeric(e), e < -1.0, e > -1.3)
''')
add("pyscf.scf.follow_state_", D, _H2O + _SAME + '''ref <- scf_RHF(mol); ref$kernel()
C <- ref$mo_coeff; eps <- ref$mo_energy; nocc <- mol$nelectron %/% 2
mf <- scf_RHF(mol)
out <- scf_follow_state_(mf)
stopifnot(same(out, mf))                               # modified in place, returned
o1 <- mf$get_occ(eps, C)                               # first call: default (aufbau)
stopifnot(all(o1 == c(rep(2, nocc), rep(0, ncol(C) - nocc))))
perm <- c(6, 1:5, 7)                                   # reorder the orbitals
o2 <- mf$get_occ(eps, C[, perm])                       # follows the previous occupied set
stopifnot(all(o2 == c(0, 2, 2, 2, 2, 2, 0)), sum(o2 == 2) == nocc)
''')
add("pyscf.scf.follow_state_", "occorb", _H2O + '''ref <- scf_RHF(mol); ref$kernel()
C <- ref$mo_coeff; eps <- ref$mo_energy
mf <- scf_RHF(mol); scf_follow_state_(mf, occorb = C[, c(1:4, 6)])
stopifnot(all(mf$get_occ(eps, C) == c(2, 2, 2, 2, 0, 2, 0)))   # not aufbau
m0 <- scf_RHF(mol); scf_follow_state_(m0, occorb = NULL)
stopifnot(all(m0$get_occ(eps, C) == c(2, 2, 2, 2, 2, 0, 0)))   # default occupation
stopifnot(all(m0$get_occ(eps, C[, c(6, 1:5, 7)]) == c(0, 2, 2, 2, 2, 2, 0)))
''')
add("pyscf.scf.GKS", D, _H2O + _H2OSYM + _KS_CHECK + '''ks <- scf_GKS(mol, xc = "PBE")
stopifnot(isa(ks, dft$gks$GKS), !isa(ks, dft$gks_symm$GKS), identical(ks$xc, "PBE"))
stopifnot(isa(scf_GKS(msym), dft$gks_symm$GKS))
stopifnot(identical(class(scf_GKS(mol)), class(dft_GKS(mol))))
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
e <- scf_GKS(h2, xc = "PBE")$kernel(); stopifnot(abs(e - dft_RKS(h2, xc = "PBE")$kernel()) < 1e-6)
''')
add("pyscf.scf.KS", D, _H2O + _OH + _KS_CHECK + '''k0 <- scf_KS(mol, xc = "PBE"); k1 <- scf_KS(oh, xc = "PBE")
stopifnot(isa(k0, dft$rks$RKS), !isa(k0, dft$uks$UKS), isa(k1, dft$uks$UKS))
stopifnot(identical(k0$xc, "PBE"), identical(k1$xc, "PBE"))
stopifnot(identical(class(k0), class(dft_KS(mol, xc = "PBE"))))
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
stopifnot(is.numeric(scf_KS(h2)$kernel()))
''')
add("pyscf.scf.newton", D, _H2O + _OH + _ISA + _SAME + '''so <- pyscf_import("soscf")$newton_ah
mf <- scf_RHF(mol); n <- scf_newton(mf)
stopifnot(isa(n, so$`_CIAH_SOSCF`), isa(n, so$`_SecondOrderRHF`), !same(n, mf))
stopifnot(same(scf_newton(n), n))                       # already second order: unchanged
pairs <- list(list(scf_UHF(oh), "_SecondOrderUHF"), list(scf_ROHF(oh), "_SecondOrderROHF"),
              list(scf_GHF(oh), "_SecondOrderGHF"), list(scf_DHF(mol), "_SecondOrderDHF"),
              list(dft_RKS(mol), "_SecondOrderRHF"), list(dft_UKS(oh), "_SecondOrderUHF"),
              list(dft_ROKS(oh), "_SecondOrderROHF"))
for (p in pairs) stopifnot(isa(scf_newton(p[[1]]), so[[p[[2]]]]))
stopifnot(abs(n$kernel() - scf_RHF(mol)$kernel()) < 1e-8)
''')
add("pyscf.scf.RKS", D, _H2O + _OH + _KS_CHECK + '''k0 <- scf_RKS(mol, xc = "PBE"); k1 <- scf_RKS(oh, xc = "PBE")
stopifnot(isa(k0, dft$rks$RKS), isa(k1, dft$roks$ROKS), identical(k1$xc, "PBE"))
stopifnot(identical(class(k1), class(dft_RKS(oh))))
stopifnot(is.numeric(scf_RKS(oh)$kernel()))
''')
add("pyscf.scf.ROKS", D, _OH + _H2OSYM + _KS_CHECK + '''k <- scf_ROKS(oh, xc = "PBE")
stopifnot(isa(k, dft$roks$ROKS), identical(k$xc, "PBE"))
stopifnot(isa(scf_ROKS(msym), dft$rks_symm$ROKS), !isa(k, dft$rks_symm$ROKS))
stopifnot(identical(class(k), class(dft_ROKS(oh))))
stopifnot(is.numeric(k$kernel()))
''')
add("pyscf.scf.smearing_", D, _H2O + _ISA + _SAME + '''sm <- pyscf_import("scf.smearing")
mf <- scf_RHF(mol)
out <- scf_smearing_(mf, sigma = 0.1, method = "gauss", mu0 = NULL, fix_spin = FALSE)
stopifnot(same(out, mf), isa(mf, sm$`_SmearingSCF`))
stopifnot(mf$sigma == 0.1, identical(mf$smearing_method, "gauss"))
mf2 <- scf_RHF(mol); s2 <- scf_smearing(mf2, sigma = 0.1)
stopifnot(!same(s2, mf2), isa(s2, sm$`_SmearingSCF`), !isa(mf2, sm$`_SmearingSCF`))
stopifnot(identical(s2$smearing_method, "fermi"))
e <- mf$kernel(); stopifnot(is.numeric(e))
''')
add("pyscf.scf.UKS", D, _H2O + _H2OSYM + _KS_CHECK + '''k <- scf_UKS(mol, xc = "PBE")
stopifnot(isa(k, dft$uks$UKS), !isa(k, dft$uks_symm$UKS), identical(k$xc, "PBE"))
stopifnot(isa(scf_UKS(msym), dft$uks_symm$UKS))
stopifnot(identical(class(k), class(dft_UKS(mol))))
stopifnot(is.numeric(k$kernel()))
''')

# ------------------------------------------------------------------ dft
add("pyscf.dft.DKS", D, _H2 + _OH + _KS_CHECK + '''dhf <- pyscf_import("scf")$dhf
k0 <- dft_DKS(mol); k1 <- dft_DKS(oh)
stopifnot(isa(k1, dft$UDKS), !isa(k1, dft$RDKS))          # open shell: always UDKS
if (is.null(dhf$zquatev)) {
  stopifnot(isa(k0, dft$UDKS), !isa(k0, dft$RDKS))        # zquatev missing
} else stopifnot(isa(k0, dft$RDKS))
e <- k0$kernel(); stopifnot(is.numeric(e), e < -1.0)
''')
add("pyscf.dft.DKS", "xc", _H2 + '''k <- dft_DKS(mol, xc = "PBE")
stopifnot(identical(k$xc, "PBE"), identical(dft_DKS(mol)$xc, "LDA,VWN"))
e1 <- k$kernel(); e2 <- dft_DKS(mol)$kernel(); stopifnot(abs(e1 - e2) > 1e-4)
''')

_PU = '''e_plain <- {plain}$kernel()
k0 <- {ctor}({m}, xc = "PBE", U_idx = list("O 2p"), U_val = list(0))
k5 <- {ctor}({m}, xc = "PBE", U_idx = list("O 2p"), U_val = list(5))
stopifnot(identical(unlist(k5$U_idx), "O 2p"), unlist(k5$U_val) == 5)
stopifnot(identical(k5$minao_ref, "MINAO"), is.null(k5$C_ao_lo))
stopifnot(abs(k0$kernel() - e_plain) < 1e-6)            # U = 0: plain KS energy
stopifnot(abs(k5$kernel() - e_plain) > 1e-4)            # U correction changes the energy
# AO indices instead of labels (O 2p AOs are 2:4, 0-based, in sto-3g)
ki <- {ctor}({m}, xc = "PBE", U_idx = list(c(2L, 3L, 4L)), U_val = list(5))
stopifnot(abs(ki$kernel() - k5$e_tot) < 1e-6)
# one value per U_idx entry; two entries can be given as a numeric vector
k2 <- {ctor}({m}, xc = "PBE", U_idx = list("O 2p", "H 1s"), U_val = c(5, 2))
stopifnot(abs(k2$kernel() - k5$e_tot) > 1e-4)
# a single U value given as a bare number (Python float) fails at run time
stopifnot(is_err({ctor}({m}, xc = "PBE", U_idx = list("O 2p"), U_val = 5)$kernel()))
km <- {ctor}({m}, xc = "PBE", U_idx = list("O 2p"), U_val = list(5), minao_ref = "MINAO")
stopifnot(identical(km$minao_ref, "MINAO"))
'''
add("pyscf.dft.RKSpU", D, _H2O + _KS_CHECK + _ERR + 'stopifnot(isa(dft_RKSpU(mol), dft$rkspu$RKSpU))\n'
    + _PU.format(ctor="dft_RKSpU", m="mol", plain='dft_RKS(mol, xc = "PBE")'), basis="prose")
add("pyscf.dft.UKSpU", D, _OH + _KS_CHECK + _ERR + 'stopifnot(isa(dft_UKSpU(oh), dft$ukspu$UKSpU))\n'
    + _PU.format(ctor="dft_UKSpU", m="oh", plain='dft_UKS(oh, xc = "PBE")'), basis="prose")
add("pyscf.dft.RKSpU", "xc", _H2O + '''k <- dft_RKSpU(mol, xc = "PBE", U_idx = list("O 2p"), U_val = list(3))
stopifnot(identical(k$xc, "PBE"), identical(dft_RKSpU(mol)$xc, "LDA,VWN"))
stopifnot(abs(k$kernel() - dft_RKSpU(mol, U_idx = list("O 2p"), U_val = list(3))$kernel()) > 1e-3)
''')
add("pyscf.dft.UKSpU", "xc", '''oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
k <- dft_UKSpU(oh, xc = "PBE", U_idx = list("O 2p"), U_val = list(3))
stopifnot(identical(k$xc, "PBE"), identical(dft_UKSpU(oh)$xc, "LDA,VWN"))
stopifnot(abs(k$kernel() - dft_UKSpU(oh, U_idx = list("O 2p"), U_val = list(3))$kernel()) > 1e-3)
''')

_PU_TXT = ("Creates {kind} Kohn-Sham DFT+U object (Dudarev's DFT+U with a "
           "Hubbard U correction on local orbitals) for the molecule \\code{{mol}}. "
           "Further named arguments of the constructor are \\code{{U_idx}} (a list "
           "whose entries are AO index vectors or labels such as \\code{{\"Ni 3d\"}} "
           "of the corrected local orbitals), \\code{{U_val}} (effective U-J values in "
           "eV, one per \\code{{U_idx}} entry; give a single value as a list, e.g. "
           "\\code{{list(5)}}, because a bare number gives an error), "
           "\\code{{C_ao_lo}} (custom local orbital coefficients) and "
           "\\code{{minao_ref}} (default \\code{{\"MINAO\"}}). Run it with "
           "\\code{{$kernel()}}.")
CORRECTIONS.setdefault("pyscf.dft.RKSpU", {})[D] = _PU_TXT.format(kind="a restricted")
CORRECTIONS.setdefault("pyscf.dft.UKSpU", {})[D] = _PU_TXT.format(kind="an unrestricted")

# ------------------------------------------------------------------ geomopt
# Needs the optional Python packages geomeTRIC and pyberny (pip install
# geometric pyberny; tested with geometric 1.1.1, pyberny 0.7.0).
_GEO_SETUP = '''for (p in c("geometric", "berny"))
  if (!reticulate::py_module_available(p)) stop("this test needs the optional Python package ", p)
mk <- function() gto_M(atom = "O 0 0 0; H 0 0.80 0.60; H 0 -0.80 0.60", basis = "sto-3g", verbose = 0)
'''
add("pyscf.geomopt.optimize", D, _GEO_SETUP + '''mol <- mk(); x0 <- mol$atom_coords()
m2 <- geomopt_optimize(scf_RHF(mol))
stopifnot(inherits(m2, "pyscf.gto.mole.Mole"), reticulate::py_id(m2) != reticulate::py_id(mol))
stopifnot(max(abs(mol$atom_coords() - x0)) == 0, max(abs(m2$atom_coords() - x0)) > 1e-3)
stopifnot(max(abs(grad_RHF(scf_RHF(m2)$run())$kernel())) < 1e-3)        # optimized geometry
gs <- reticulate::import("pyscf.geomopt.geometric_solver")                 # geomeTRIC by default
stopifnot(max(abs(gs$optimize(scf_RHF(mk()))$atom_coords() - m2$atom_coords())) < 1e-8)
reticulate::py_run_string("
import sys
import pyscf.geomopt as G
import pyscf.geomopt.berny_solver as B
from pyscf import gto, scf
saved = {k: sys.modules.pop(k) for k in list(sys.modules)
         if k == 'geometric' or k.startswith('geometric.') or k == 'pyscf.geomopt.geometric_solver'}
saved_attr = G.__dict__.pop('geometric_solver', None)
sys.modules['geometric'] = None
calls = []
orig = B.optimize
def spy(*a, **k):
    calls.append(1)
    return orig(*a, **k)
B.optimize = spy
try:
    m_b = G.optimize(scf.RHF(gto.M(atom='O 0 0 0; H 0 0.80 0.60; H 0 -0.80 0.60', basis='sto-3g', verbose=0)))
finally:
    B.optimize = orig
    del sys.modules['geometric']
    sys.modules.update(saved)
    if saved_attr is not None:
        G.geometric_solver = saved_attr
")
stopifnot(length(reticulate::py$calls) == 1)                               # pyberny without geomeTRIC
stopifnot(max(abs(reticulate::py$m_b$atom_coords() - m2$atom_coords())) < 2e-3)
n <- 0; cb <- function(envs) { n <<- n + 1; NULL }                          # further arguments
invisible(geomopt_optimize(scf_RHF(mk()), maxsteps = 2L, callback = cb)); stopifnot(n >= 1, n <= 3)
n <- 0; invisible(geomopt_optimize(scf_RHF(mk()), callback = cb, convergence_grms = 1e-2,
  convergence_gmax = 1e-2, convergence_drms = 1e-1, convergence_dmax = 1e-1, convergence_energy = 1e-3))
n_loose <- n; n <- 0; invisible(geomopt_optimize(scf_RHF(mk()), callback = cb)); stopifnot(n_loose < n)
''')
add("pyscf.geomopt.optimize", "method", _GEO_SETUP + '''is_mole <- function(m) inherits(geomopt_optimize(m), "pyscf.gto.mole.Mole")
stopifnot(is_mole(scf_RHF(mk())), is_mole(dft_RKS(mk(), xc = "lda,vwn")))
mf <- scf_RHF(mk()); invisible(mf$kernel()); stopifnot(is_mole(cc_CCSD(mf)))   # post-SCF
stopifnot(is_mole(grad_RHF(scf_RHF(mk()))))                                     # gradients object
stopifnot(is_mole(scf_RHF(mk())$nuc_grad_method()$as_scanner()))               # gradients scanner
stopifnot(inherits(tryCatch(geomopt_optimize(mk()), error = function(e) e), "error"))
''')

# ------------------------------------------------------------------ hessian
_HN_REF = '''X <- mol$atom_coords(); Z <- as.vector(mol$atom_charges()); n <- mol$natm
enuc <- function(X) { e <- 0; for (i in 1:(n-1)) for (j in (i+1):n)
  e <- e + Z[i] * Z[j] / sqrt(sum((X[i, ] - X[j, ])^2)); e }
fd <- array(0, c(n, n, 3, 3)); d <- 1e-4
for (a in 1:n) for (x in 1:3) for (b in 1:n) for (y in 1:3) {
  f <- function(s1, s2) { Y <- X; Y[a, x] <- Y[a, x] + s1; Y[b, y] <- Y[b, y] + s2; enuc(Y) }
  fd[a, b, x, y] <- (f(d, d) - f(d, -d) - f(-d, d) + f(-d, -d)) / (4 * d^2) }
'''
add("pyscf.hessian.hess_nuc", D, _H2O + _HN_REF + '''h <- hessian_hess_nuc(mol)
stopifnot(identical(dim(h), c(3L, 3L, 3L, 3L)))
stopifnot(max(abs(h - fd)) < 1e-5)                       # Hartree/Bohr^2
h2 <- hessian_hess_nuc(mol, atmlst = c(0L, 2L))
stopifnot(identical(dim(h2), c(2L, 2L, 3L, 3L)), max(abs(h2 - h[c(1, 3), c(1, 3), , ])) < 1e-12)
''')
add("pyscf.hessian.hess_nuc", "atmlst", _H2O + _ERR + '''h <- hessian_hess_nuc(mol)
stopifnot(identical(hessian_hess_nuc(mol, atmlst = NULL), h))
h2 <- hessian_hess_nuc(mol, atmlst = c(2L, 0L))
stopifnot(identical(dim(h2), c(2L, 2L, 3L, 3L)), max(abs(h2 - h[c(3, 1), c(3, 1), , ])) < 1e-12)
h1 <- hessian_hess_nuc(mol, atmlst = array(1L))
stopifnot(identical(dim(h1), c(1L, 1L, 3L, 3L)), max(abs(h1[1, 1, , ] - h[2, 2, , ])) < 1e-12)
stopifnot(length(dim(hessian_hess_nuc(mol, atmlst = 1L))) < 4)   # bare scalar drops dims
stopifnot(is_err(hessian_hess_nuc(mol, atmlst = c(0, 2))))     # doubles are rejected
''', correction=(
    "Integer vector of atom indices (0-based), e.g. \\code{c(0L, 2L)}; if given, "
    "only the blocks for these atoms are returned (a double vector such as "
    "\\code{c(0, 2)} gives an error). For a single atom use \\code{array(0L)} "
    "to keep the four dimensions. If NULL, all atoms are included."))

# ------------------------------------------------------------------ lo
add("pyscf.lo.schmidt", D, _H2O + '''S <- mol$intor_symmetric("int1e_ovlp")
c <- lo_schmidt(S)
stopifnot(is.matrix(c), all(dim(c) == dim(S)))
stopifnot(max(abs(c[lower.tri(c)])) < 1e-12)              # upper triangular
stopifnot(max(abs(t(Conj(c)) %*% S %*% c - diag(nrow(S)))) < 1e-10)
L <- t(chol(S))                                           # lower Cholesky factor
stopifnot(max(abs(c - t(Conj(solve(L))))) < 1e-10)
''')
add("pyscf.lo.schmidt", "s", '''mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g", verbose = 0)
S <- mol$intor_symmetric("int1e_ovlp"); c <- lo_schmidt(S)
stopifnot(max(abs(t(c) %*% S %*% c - diag(nrow(S)))) < 1e-9)
Sc <- matrix(c(2, 0.5i, -0.5i, 1), 2)                     # Hermitian positive definite
cc <- lo_schmidt(Sc)
stopifnot(max(Mod(t(Conj(cc)) %*% Sc %*% cc - diag(2))) < 1e-12)
''')
