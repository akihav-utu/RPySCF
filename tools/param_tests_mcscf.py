"""R tests for the help texts in param_docs_mcscf.py (mcscf, mcpdft, mrpt objects).

Every entry of DESCRIPTIONS ("__description__") and BY_FUNCTION (argument
names) of param_docs_mcscf.py is either tested (TESTS) or listed in UNTESTED.
Tests use the RPySCF wrappers (PySCF 2.15.0) and are self-contained R code.

TESTS       = {python path: {key: R test code}}
BASIS       = {python path: {key: "source" | "prose"}}   (TESTS and UNTESTED)
UNTESTED    = {python path: {key: reason}}
CORRECTIONS = {python path: {key: corrected Rd text}}     (tests test these)
"""

# ------------------------------------------------------------------ snippets
_G = '"O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59"'
_HELP = ('same <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)\n'
         'is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")\n'
         'err_msg <- function(expr) tryCatch({expr; ""}, error = function(e) conditionMessage(e))\n')
_MOL = _HELP + 'mol <- gto_M(atom = ' + _G + ', basis = "sto-3g", verbose = 0)\n'
_MF = _MOL + 'mf <- scf_RHF(mol); invisible(mf$kernel())\n'
_MOLS = 'mols <- gto_M(atom = ' + _G + ', basis = "sto-3g", symmetry = TRUE, verbose = 0)\n'
_MOLC1 = 'molc1 <- gto_M(atom = ' + _G + ', basis = "sto-3g", symmetry = "C1", verbose = 0)\n'
_MOLT = 'molt <- gto_M(atom = ' + _G + ', basis = "sto-3g", spin = 2, verbose = 0)\n'
_MOL631 = 'mol <- gto_M(atom = ' + _G + ', basis = "6-31g", verbose = 0)\nnmo <- mol$nao\n'
_TRIP = _HELP + _MOLT + ('mft <- scf_ROHF(molt); invisible(mft$kernel())\n'
                         'mc <- mcscf_CASCI(mft, 4L, 4L); invisible(mc$kernel())\n'
                         'dm <- mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)\n')

TESTS = {}
BASIS = {}
UNTESTED = {}
CORRECTIONS = {}


def add(path, key, test, basis="source"):
    TESTS.setdefault(path, {})[key] = test
    BASIS.setdefault(path, {})[key] = basis


def untested(path, key, reason, basis="source"):
    UNTESTED.setdefault(path, {})[key] = reason
    BASIS.setdefault(path, {})[key] = basis


def correct(path, key, text):
    CORRECTIONS.setdefault(path, {})[key] = text


def wrapper(path):
    return path[len("pyscf."):].replace(".", "_")


def sub(code, **kw):
    for k, v in kw.items():
        code = code.replace("{" + k + "}", v)
    return code


# Constructor call templates: {X} = SCF/Mole argument, {A} = remaining args
_CALL = {
    "pyscf.mcpdft.CASCIPDFT": 'mcpdft_CASCIPDFT({X}, "tPBE", {A})',
    "pyscf.mcpdft.CASSCFPDFT": 'mcpdft_CASSCFPDFT({X}, "tPBE", {A})',
    "pyscf.mcscf.CASCI": 'mcscf_CASCI({X}, {A})',
    "pyscf.mcscf.CASSCF": 'mcscf_CASSCF({X}, {A})',
    "pyscf.mcscf.DFCASCI": 'mcscf_DFCASCI({X}, {A})',
    "pyscf.mcscf.DFCASSCF": 'mcscf_DFCASSCF({X}, {A})',
    "pyscf.mcscf.UCASCI": 'mcscf_UCASCI({X}, {A})',
    "pyscf.mcscf.UCASSCF": 'mcscf_UCASSCF({X}, {A})',
}


def mk(path, x, a):
    return sub(_CALL[path], X=x, A=a)


_UNRESTRICTED = ("pyscf.mcscf.UCASCI", "pyscf.mcscf.UCASSCF")

# ------------------------------------------------------------------ ncas
for p in _CALL:
    scf = "scf_UHF" if p in _UNRESTRICTED else "scf_RHF"
    add(p, "ncas", _MOL + sub('''mf <- {SCF}(mol); invisible(mf$kernel())
mc <- {MK4}; stopifnot(mc$ncas == 4)
mc3 <- {MK3}; stopifnot(mc3$ncas == 3)
invisible(mc3$kernel())
stopifnot(is.matrix(mc3$ci), all(dim(mc3$ci) == c(3, 3)))   # C(3,2) alpha x C(3,2) beta strings
''', SCF=scf, MK4=mk(p, "mf", "4L, 4L"), MK3=mk(p, "mf", "3L, 4L")))

# ------------------------------------------------------------------ nelecas
for p in _CALL:
    scf = "scf_UHF" if p in _UNRESTRICTED else "scf_ROHF"
    add(p, "nelecas", _MOL + _MOLT + sub('''nel <- function(m) as.integer(unlist(m$nelecas))
stopifnot(identical(nel({MK0}), c(2L, 2L)))          # mol$spin = 0
mft <- {SCF}(molt)
stopifnot(identical(nel({MKT}), c(3L, 1L)))          # mol$spin = 2: 4 -> (3, 1)
stopifnot(identical(nel({MKV}), c(3L, 1L)))          # explicit c(nalpha, nbeta)
stopifnot(identical(nel({MKV2}), c(2L, 2L)))
''', SCF=scf, MK0=mk(p, "mol", "4L, 4L"), MKT=mk(p, "mft", "4L, 4L"),
              MKV=mk(p, "mol", "4L, c(3L, 1L)"), MKV2=mk(p, "molt", "4L, c(2L, 2L)")))

# ------------------------------------------------------------------ ncore
for p in _CALL:
    if p in _UNRESTRICTED:
        add(p, "ncore", _MOL + sub('''umf <- scf_UHF(mol); invisible(umf$kernel())
stopifnot(identical(as.integer(unlist({MK0}$ncore)), c(3L, 3L)))
molc <- gto_M(atom = {G}, basis = "sto-3g", charge = 1, spin = 1, verbose = 0)   # 9 electrons
stopifnot(identical(as.integer(unlist({MKO}$ncore)), c(3L, 2L)))  # 5 core electrons
m1 <- {MKI}; stopifnot(m1$ncore == 3)
m2 <- {MKV}; stopifnot(identical(as.integer(unlist(m2$ncore)), c(3L, 3L)))
e1 <- m1$kernel()[[1]]; e2 <- m2$kernel()[[1]]
stopifnot(abs(e1 - e2) < 1e-8)                  # integer used for both spins
''', G=_G, MK0=mk(p, "umf", "4L, 4L"), MKO=mk(p, "molc", "4L, 4L"),
              MKI=mk(p, "umf", "4L, 4L, ncore = 3L"), MKV=mk(p, "umf", "4L, 4L, ncore = c(3L, 3L)")))
    else:
        add(p, "ncore", _MOL + sub('''stopifnot({MK0}$ncore == 3)     # (10 - 4) / 2
stopifnot({MK6}$ncore == 2)     # (10 - 6) / 2
stopifnot({MKE}$ncore == 2)     # explicit value is kept
''', MK0=mk(p, "mol", "4L, 4L"), MK6=mk(p, "mol", "4L, 6L"), MKE=mk(p, "mol", "4L, 4L, ncore = 2L")))

# ------------------------------------------------------------------ frozen (corrected)
_FROZEN_NEW = ("Orbitals excluded from the orbital optimization: an integer n freezes the "
               "lowest n orbitals; an integer vector of length > 1 or a list gives the "
               "0-based indices of the frozen orbitals (give a single index i as "
               "\\code{list(i)}, because a single number is read as n). \\code{NULL} "
               "freezes nothing.")
for p in ("pyscf.mcpdft.CASSCFPDFT", "pyscf.mcscf.CASSCF", "pyscf.mcscf.DFCASSCF",
          "pyscf.mcscf.UCASSCF"):
    correct(p, "frozen", _FROZEN_NEW)
    add(p, "frozen", _HELP + _MOL631 + sub('''inv <- function(m, k) any(m[k, ]) || any(m[, k])   # orbital k (1-based) rotated?
msk <- function(mc) mc$uniq_var_indices(nmo, 3L, 4L, reticulate::py_get_attr(mc, "frozen"))  # unconverted
m0 <- {MK0}; stopifnot(is.null(m0$frozen)); k0 <- msk(m0)
stopifnot(all(sapply(1:nmo, function(k) inv(k0, k))))
m3 <- msk({MKN})                                  # n = 3: lowest three
stopifnot(!inv(m3, 1), !inv(m3, 2), !inv(m3, 3), inv(m3, 4))
mv <- msk({MKV})                                  # indices 0, 1, 2
stopifnot(identical(mv, m3))
ml <- msk({MKL})                                  # single index 3 via list()
stopifnot(inv(ml, 1), inv(ml, 3), !inv(ml, 4))
''', MK0=mk(p, "mol", "4L, 4L"), MKN=mk(p, "mol", "4L, 4L, frozen = 3L"),
          MKV=mk(p, "mol", "4L, 4L, frozen = c(0L, 1L, 2L)"),
          MKL=mk(p, "mol", "4L, 4L, frozen = list(3L)")))

# ------------------------------------------------------------------ mf_or_mol (R, DF, U)
for p in ("pyscf.mcscf.CASCI", "pyscf.mcscf.CASSCF"):
    add(p, "mf_or_mol", _MF + sub('''umf <- scf_UHF(mol); invisible(umf$kernel())
mu <- {W}(umf, 4L, 4L)
stopifnot(inherits(mu$`_scf`, "pyscf.scf.hf.RHF"), !inherits(mu$`_scf`, "pyscf.scf.uhf.UHF"))
stopifnot(same({W}(mf, 4L, 4L)$`_scf`, mf))
ml <- {W}(mol, 4L, 4L)
stopifnot(inherits(ml$`_scf`, "pyscf.scf.hf.RHF"), !isTRUE(ml$`_scf`$converged), is.null(ml$`_scf`$mo_coeff))
''', W=wrapper(p)))
for p in ("pyscf.mcscf.DFCASCI", "pyscf.mcscf.DFCASSCF"):
    add(p, "mf_or_mol", _MF + sub('''umf <- scf_UHF(mol); invisible(umf$kernel())
mu <- {W}(umf, 4L, 4L)
stopifnot(inherits(mu$`_scf`, "pyscf.scf.hf.RHF"), !inherits(mu$`_scf`, "pyscf.scf.uhf.UHF"))
stopifnot(same({W}(mf, 4L, 4L)$`_scf`, mf))
ml <- {W}(mol, 4L, 4L)
stopifnot(inherits(ml$`_scf`, "pyscf.scf.hf.RHF"), !is.null(ml$`_scf`$with_df),
          !isTRUE(ml$`_scf`$converged), is.null(ml$`_scf`$mo_coeff))
''', W=wrapper(p)))
for p in _UNRESTRICTED:
    add(p, "mf_or_mol", _MF + sub('''mr <- {W}(mf, 4L, 4L)
stopifnot(inherits(mr$`_scf`, "pyscf.scf.uhf.UHF"))
umf <- scf_UHF(mol); stopifnot(same({W}(umf, 4L, 4L)$`_scf`, umf))
ml <- {W}(mol, 4L, 4L)
stopifnot(inherits(ml$`_scf`, "pyscf.scf.uhf.UHF"), !isTRUE(ml$`_scf`$converged), is.null(ml$`_scf`$mo_coeff))
molv <- gto_M(atom = {G}, basis = "sto-3g", verbose = 2)
mfd <- scf_UHF(molv)$density_fit()
out <- reticulate::py_capture_output(md <- {W}(mfd, 4L, 4L))
stopifnot(grepl("not available", out), !reticulate::py_has_attr(md$`_scf`, "with_df"),
          inherits(md$`_scf`, "pyscf.scf.uhf.UHF"))
''', W=wrapper(p), G=_G))

# ------------------------------------------------------------------ auxbasis (DFCASCI/DFCASSCF)
_AUX_TEST = '''naux <- function(b) gto_M(atom = {G}, basis = b, verbose = 0)$nao
mc <- {W}(mol, 4L, 4L); invisible(mc$kernel())
stopifnot(mc$with_df$auxmol$nao == naux("def2-svp-jkfit"))    # predefined for sto-3g
mw <- {W}(mol, 4L, 4L, auxbasis = "weigend"); invisible(mw$kernel())
stopifnot(mw$with_df$auxbasis == "weigend", mw$with_df$auxmol$nao == naux("weigend"))
ml <- {W}(mol, 4L, 4L, auxbasis = list(O = "weigend", H = "weigend")); invisible(ml$kernel())
stopifnot(abs(ml$e_tot - mw$e_tot) < 1e-6)
B <- function(el) gto$basis$load("sto-3g", el)
mole <- gto_M(atom = {G}, basis = list(O = B("O"), H = B("H")), verbose = 0)
me <- {W}(mole, 4L, 4L); invisible(me$kernel())
dfa <- reticulate::import("pyscf.df.addons")
stopifnot(me$with_df$auxmol$nao == dfa$make_auxmol(mole, dfa$aug_etb(mole))$nao)   # even-tempered
'''
for p in ("pyscf.mcscf.DFCASCI", "pyscf.mcscf.DFCASSCF"):
    add(p, "auxbasis", _MOL + sub(_AUX_TEST, W=wrapper(p), G=_G), basis="prose")

# ------------------------------------------------------------------ descriptions: CASCI/CASSCF/DF
add("pyscf.mcscf.CASCI", "__description__", _MF + _MOLS + _MOLC1 + '''mc <- mcscf_CASCI(mf, 4L, 4L)
stopifnot(class(mc)[1] == "pyscf.mcscf.casci.CASCI", !inherits(mc$fcisolver, "pyscf.fci.direct_uhf.FCISolver"))
invisible(mc$kernel()); stopifnot(mc$e_tot < mf$e_tot)
stopifnot(inherits(mcscf_CASCI(scf_RHF(mol)$density_fit(), 4L, 4L), "pyscf.mcscf.df._DFCASCI"))
stopifnot(inherits(mcscf_CASCI(scf_RHF(mols), 4L, 4L), "pyscf.mcscf.casci_symm.SymAdaptedCASCI"))
stopifnot(class(mcscf_CASCI(scf_RHF(molc1), 4L, 4L))[1] == "pyscf.mcscf.casci.CASCI")
''')
add("pyscf.mcscf.CASSCF", "__description__", _MF + _MOLS + _MOLC1 + '''mc <- mcscf_CASSCF(mf, 4L, 4L)
stopifnot(class(mc)[1] == "pyscf.mcscf.mc1step.CASSCF", !inherits(mc$fcisolver, "pyscf.fci.direct_uhf.FCISolver"))
invisible(mc$kernel()); stopifnot(isTRUE(mc$converged), mc$e_tot < mf$e_tot)
stopifnot(inherits(mcscf_CASSCF(scf_RHF(mol)$density_fit(), 4L, 4L), "pyscf.mcscf.df._DFCASSCF"))
stopifnot(inherits(mcscf_CASSCF(scf_RHF(mols), 4L, 4L), "pyscf.mcscf.mc1step_symm.SymAdaptedCASSCF"))
stopifnot(class(mcscf_CASSCF(scf_RHF(molc1), 4L, 4L))[1] == "pyscf.mcscf.mc1step.CASSCF")
''')
for p, base, cl, sym in (("pyscf.mcscf.DFCASCI", "mcscf_CASCI", "pyscf.mcscf.df._DFCASCI",
                          "pyscf.mcscf.casci_symm.SymAdaptedCASCI"),
                         ("pyscf.mcscf.DFCASSCF", "mcscf_CASSCF", "pyscf.mcscf.df._DFCASSCF",
                          "pyscf.mcscf.mc1step_symm.SymAdaptedCASSCF")):
    add(p, "__description__", _MF + _MOLS + _MOLC1 + sub('''mc <- {W}(mf, 4L, 4L)       # mf itself is not density-fitted
stopifnot(inherits(mc, "{CL}"), !is.null(mc$with_df))
e <- mc$kernel()[[1]]; e0 <- {BASE}(mf, 4L, 4L)$kernel()[[1]]
stopifnot(abs(e - e0) > 1e-8, abs(e - mcscf_density_fit({BASE}(mf, 4L, 4L))$kernel()[[1]]) < 1e-7)
ms <- {W}(scf_RHF(mols), 4L, 4L); stopifnot(inherits(ms, "{SYM}"), inherits(ms, "{CL}"))
stopifnot(!inherits({W}(scf_RHF(molc1), 4L, 4L), "{SYM}"))
''', W=wrapper(p), BASE=base, CL=cl, SYM=sym))

# ------------------------------------------------------------------ density_fit
add("pyscf.mcscf.density_fit", "__description__", _MF + '''mc <- mcscf_CASCI(mf, 4L, 4L); e0 <- mc$kernel()[[1]]
d <- mcscf_density_fit(mc)
stopifnot(inherits(d, "pyscf.mcscf.df._DFCASCI"), !same(d, mc), !inherits(mc, "pyscf.mcscf.df._DFCAS"))
e1 <- d$kernel()[[1]]; stopifnot(abs(e1 - e0) > 1e-8, abs(e1 - e0) < 1e-2)
stopifnot(abs(mc$density_fit()$kernel()[[1]] - e1) < 1e-10)
dm <- mf$make_rdm1()
jk <- d$get_jk(mol, dm); jkdf <- d$with_df$get_jk(dm); jk0 <- mf$get_jk(mol, dm)
stopifnot(max(abs(jk[[1]] - jkdf[[1]])) < 1e-12, max(abs(jk[[2]] - jkdf[[2]])) < 1e-12,
          max(abs(jk[[1]] - jk0[[1]])) > 1e-8)
eri_df <- d$get_h2eff(mc$mo_coeff[, 4:7]); eri_ex <- mcscf_CASCI(mf, 4L, 4L)$get_h2eff(mc$mo_coeff[, 4:7])
stopifnot(max(abs(eri_df - eri_ex)) > 1e-8, max(abs(eri_df - eri_ex)) < 1e-2)
''')
add("pyscf.mcscf.density_fit", "mc", _MF + '''stopifnot(inherits(mcscf_density_fit(mcscf_CASCI(mf, 4L, 4L)), "pyscf.mcscf.df._DFCASCI"))
d <- mcscf_density_fit(mcscf_CASSCF(mf, 4L, 4L))
stopifnot(inherits(d, "pyscf.mcscf.df._DFCASSCF")); invisible(d$kernel()); stopifnot(isTRUE(d$converged))
''')
add("pyscf.mcscf.density_fit", "auxbasis", _MF + sub('''casci <- reticulate::import("pyscf.mcscf.casci")
d0 <- mcscf_density_fit(mcscf_CASCI(mf, 4L, 4L)); stopifnot(d0$with_df$auxbasis == "def2-svp-jkfit")
dw <- mcscf_density_fit(mcscf_CASCI(mf, 4L, 4L), auxbasis = "weigend"); stopifnot(dw$with_df$auxbasis == "weigend")
B <- function(el) gto$basis$load("sto-3g", el)
mole <- gto_M(atom = {G}, basis = list(O = B("O"), H = B("H")), verbose = 0)
de <- mcscf_density_fit(mcscf_CASCI(scf_RHF(mole), 4L, 4L)); invisible(de$kernel())
dfa <- reticulate::import("pyscf.df.addons")
stopifnot(de$with_df$auxmol$nao == dfa$make_auxmol(mole, dfa$aug_etb(mole))$nao)
mfd <- scf_RHF(mol)$density_fit(auxbasis = "weigend"); invisible(mfd$kernel())
mc <- casci$CASCI(mfd, 4L, 4L)                                  # non-DF CASCI on a DF SCF object
stopifnot(same(mcscf_density_fit(mc)$with_df, mfd$with_df))     # no auxbasis requested: reused
stopifnot(same(mcscf_density_fit(mc, auxbasis = "weigend")$with_df, mfd$with_df))  # same: reused
d3 <- mcscf_density_fit(mc, auxbasis = "cc-pvdz-jkfit")
stopifnot(!same(d3$with_df, mfd$with_df), d3$with_df$auxbasis == "cc-pvdz-jkfit")
''', G=_G), basis="prose")
add("pyscf.mcscf.density_fit", "with_df", _MF + '''w <- df_DF(mol, "weigend")
d <- mcscf_density_fit(mcscf_CASCI(mf, 4L, 4L), with_df = w); stopifnot(same(d$with_df, w))
invisible(d$kernel()); stopifnot(is.numeric(d$e_tot))
mfd <- scf_RHF(mol)$density_fit(auxbasis = "weigend"); invisible(mfd$kernel())
mc <- reticulate::import("pyscf.mcscf.casci")$CASCI(mfd, 4L, 4L)
stopifnot(same(mcscf_density_fit(mc)$with_df, mfd$with_df))
d2 <- mcscf_density_fit(mc, auxbasis = "cc-pvdz-jkfit")
stopifnot(!same(d2$with_df, mfd$with_df), same(d2$with_df$mol, mc$mol), d2$with_df$auxbasis == "cc-pvdz-jkfit")
d0 <- mcscf_density_fit(mcscf_CASCI(mf, 4L, 4L)); stopifnot(same(d0$with_df$mol, mol))
''')

# ------------------------------------------------------------------ get_spin_square
add("pyscf.mcscf.get_spin_square", "__description__", _TRIP + _MOL + '''ss <- mcscf_get_spin_square(dm[[1]], dm[[2]])
stopifnot(is.numeric(ss), length(ss) == 1, abs(ss - 2) < 1e-6)            # triplet
stopifnot(abs(ss - mc$fcisolver$spin_square(mc$ci, 4L, mc$nelecas)[[1]]) < 1e-8)
mf <- scf_RHF(mol); invisible(mf$kernel()); m0 <- mcscf_CASCI(mf, 4L, 4L); invisible(m0$kernel())
d0 <- m0$fcisolver$make_rdm12(m0$ci, 4L, m0$nelecas)
stopifnot(abs(mcscf_get_spin_square(d0[[1]], d0[[2]])) < 1e-6)            # singlet
''')
_SS_FORMULA = '''d1 <- dm[[1]]; d2 <- dm[[2]]
stopifnot(all(dim(d1) == c(4, 4)), all(dim(d2) == rep(4, 4)))
a <- 0; b <- 0; for (i in 1:4) for (j in 1:4) { a <- a + d2[i, j, j, i]; b <- b + d2[i, i, j, j] }
ss <- mcscf_get_spin_square(d1, d2)
stopifnot(abs(ss - (0.75 * sum(diag(d1)) - 0.5 * a - 0.25 * b)) < 1e-10)
'''
add("pyscf.mcscf.get_spin_square", "casdm1", _TRIP + _SS_FORMULA +
    'stopifnot(abs(mcscf_get_spin_square(2 * d1, d2) - ss - 0.75 * sum(diag(d1))) < 1e-10)\n')
add("pyscf.mcscf.get_spin_square", "casdm2", _TRIP + _SS_FORMULA +
    'stopifnot(abs(mcscf_get_spin_square(d1, 0 * d2) - 0.75 * sum(diag(d1))) < 1e-10)\n')

# ------------------------------------------------------------------ make_rdm12
_RDM_SETUP = _MF + 'mc <- mcscf_CASCI(mf, 4L, 4L); invisible(mc$kernel())\n'
add("pyscf.mcscf.make_rdm12", "__description__", _RDM_SETUP + '''r <- mcscf_make_rdm12(mc)
stopifnot(is.list(r), length(r) == 2, all(dim(r[[1]]) == c(7, 7)), all(dim(r[[2]]) == rep(7, 4)))
S <- mol$intor("int1e_ovlp"); stopifnot(abs(sum(r[[1]] * S) - 10) < 1e-8)      # core included
stopifnot(max(abs(r[[1]] - mc$make_rdm1())) < 1e-8)
E <- sum(mf$get_hcore() * r[[1]]) + 0.5 * sum(mol$intor("int2e") * r[[2]]) + mol$energy_nuc()
stopifnot(abs(E - mc$e_tot) < 1e-8)
''')
add("pyscf.mcscf.make_rdm12", "casscf", _RDM_SETUP + '''rI <- mcscf_make_rdm12(mc, mo_coeff = diag(7))           # MO basis
cas <- mc$fcisolver$make_rdm12(mc$ci, mc$ncas, mc$nelecas)
stopifnot(max(abs(rI[[1]][1:3, 1:3] - 2 * diag(3))) < 1e-12)   # ncore = 3 doubly occupied
stopifnot(max(abs(rI[[1]][4:7, 4:7] - cas[[1]])) < 1e-12)
stopifnot(max(abs(rI[[2]][4:7, 4:7, 4:7, 4:7] - cas[[2]])) < 1e-12)
''')
add("pyscf.mcscf.make_rdm12", "mo_coeff", _RDM_SETUP + _HELP + '''rI <- mcscf_make_rdm12(mc, mo_coeff = diag(7)); C <- mf$mo_coeff
rC <- mcscf_make_rdm12(mc, mo_coeff = C)
stopifnot(max(abs(rC[[1]] - C %*% rI[[1]] %*% t(C))) < 1e-10)
r0 <- mcscf_make_rdm12(mc); stopifnot(max(abs(r0[[1]] - mcscf_make_rdm12(mc, mo_coeff = mc$mo_coeff)[[1]])) < 1e-12)
stopifnot(is_err(mcscf_make_rdm12(mc, mo_coeff = list(C, C))))
''')
add("pyscf.mcscf.make_rdm12", "ci", _RDM_SETUP + '''m2 <- mcscf_CASCI(mf, 4L, 4L); m2$fcisolver$nroots <- 2L; invisible(m2$kernel())
ci2 <- m2$ci[[2]]
rI <- mcscf_make_rdm12(mc, mo_coeff = diag(7), ci = ci2)
cas <- mc$fcisolver$make_rdm12(ci2, 4L, mc$nelecas)
stopifnot(max(abs(rI[[1]][4:7, 4:7] - cas[[1]])) < 1e-12)
r0 <- mcscf_make_rdm12(mc); stopifnot(max(abs(r0[[1]] - mcscf_make_rdm12(mc, ci = mc$ci)[[1]])) < 1e-12)
stopifnot(max(abs(r0[[1]] - mcscf_make_rdm12(mc, ci = ci2)[[1]])) > 1e-3)
''')

# ------------------------------------------------------------------ make_spin_casdm1
_SPIN_SETUP = _TRIP + 'd1 <- dm[[1]]; d2 <- dm[[2]]\nsp <- mcscf_make_spin_casdm1(d1, d2)\n'
_K = 'K <- matrix(0, 4, 4); for (i in 1:4) for (j in 1:4) K[i, j] <- sum(sapply(1:4, function(k) d2[i, k, k, j]))\n'
add("pyscf.mcscf.make_spin_casdm1", "__description__", _SPIN_SETUP + '''s <- mc$fcisolver$make_rdm1s(mc$ci, 4L, mc$nelecas)
stopifnot(is.matrix(sp), all(dim(sp) == c(4, 4)))
stopifnot(max(abs(sp - (s[[1]] - s[[2]]))) < 1e-8, abs(sum(diag(sp)) - 2) < 1e-8)   # M_S = S = 1
''')
add("pyscf.mcscf.make_spin_casdm1", "casdm1", _SPIN_SETUP + _K + '''stopifnot(all(dim(d1) == c(4, 4)))
n <- sum(diag(d1)); S <- 1
stopifnot(max(abs(sp - ((2 - n / 2) * d1 - K) / (S + 1))) < 1e-8)
''')
add("pyscf.mcscf.make_spin_casdm1", "casdm2", _SPIN_SETUP + _K + '''stopifnot(all(dim(d2) == rep(4, 4)))
sx <- mcscf_make_spin_casdm1(d1, d2, spin = 1, nelec = 4)
stopifnot(max(abs(sx - ((2 - 4 / 2) * d1 - K) / 2)) < 1e-10)
''')
add("pyscf.mcscf.make_spin_casdm1", "spin", _SPIN_SETUP + '''stopifnot(max(abs(sp - mcscf_make_spin_casdm1(d1, d2, spin = 1))) < 1e-8)   # sqrt(2 + 1/4) - 1/2 = 1
s05 <- mcscf_make_spin_casdm1(d1, d2, spin = 0.5)
stopifnot(max(abs(s05 - sp * 2 / 1.5)) < 1e-8)
''')
add("pyscf.mcscf.make_spin_casdm1", "nelec", _SPIN_SETUP + _K + '''stopifnot(max(abs(sp - mcscf_make_spin_casdm1(d1, d2, nelec = sum(diag(d1))))) < 1e-12)
s2 <- mcscf_make_spin_casdm1(d1, d2, spin = 1, nelec = 2)
stopifnot(max(abs(s2 - ((2 - 2 / 2) * d1 - K) / 2)) < 1e-10)
''')

# ------------------------------------------------------------------ newton (description corrected)
correct("pyscf.mcscf.newton", "__description__",
        "Returns a copy of a CASSCF object that uses the second-order (Newton) CASSCF "
        "algorithm (calls \\code{mc$newton()}); all attributes of \\code{mc} are copied, "
        "except that \\code{max_cycle_micro} is set to 10, and a state-averaged CASSCF "
        "stays state-averaged.")
_NEWTON = _MF + '''mc <- mcscf_CASSCF(mf, 4L, 4L); mc$conv_tol <- 1e-10; mc$max_cycle_micro <- 3L
n <- mcscf_newton(mc)
stopifnot(inherits(n, "pyscf.mcscf.newton_casscf.CASSCF"), !same(n, mc))
stopifnot(n$conv_tol == 1e-10, n$ncas == 4, n$max_cycle_micro == 10, mc$max_cycle_micro == 3)
e2 <- n$kernel()[[1]]; stopifnot(isTRUE(n$converged), e2 < mf$e_tot)
sa <- mcscf_state_average(mcscf_CASSCF(mf, 4L, 4L), c(0.5, 0.5)); ns <- mcscf_newton(sa)
stopifnot(inherits(ns, "pyscf.mcscf.addons.StateAverageMCSCFSolver"),
          inherits(ns, "pyscf.mcscf.newton_casscf.CASSCF"), all(abs(unlist(ns$weights) - 0.5) < 1e-12))
'''
add("pyscf.mcscf.newton", "__description__", _NEWTON)
add("pyscf.mcscf.newton", "mc", _NEWTON)

# ------------------------------------------------------------------ select_mo_by_irrep
_SEL = _MF + '''mc <- mcscf_CASSCF(mf, 4L, 4L)
msg <- err_msg(mcscf_select_mo_by_irrep(mc, list(A1 = 2L)))
stopifnot(grepl("caslst_by_irrep", msg))
'''
add("pyscf.mcscf.select_mo_by_irrep", "__description__", _SEL)
add("pyscf.mcscf.select_mo_by_irrep", "casscf", _SEL + 'stopifnot(grepl("caslst_by_irrep", err_msg(mcscf_select_mo_by_irrep(NULL, NULL))))\n')
add("pyscf.mcscf.select_mo_by_irrep", "cas_occ_num", _SEL + 'stopifnot(grepl("caslst_by_irrep", err_msg(mcscf_select_mo_by_irrep(mc, "nonsense"))))\n')
add("pyscf.mcscf.select_mo_by_irrep", "mo", _SEL + 'stopifnot(grepl("caslst_by_irrep", err_msg(mcscf_select_mo_by_irrep(mc, list(A1 = 2L), mo = mf$mo_coeff))))\n')
add("pyscf.mcscf.select_mo_by_irrep", "base", _SEL + 'stopifnot(grepl("caslst_by_irrep", err_msg(mcscf_select_mo_by_irrep(mc, list(A1 = 2L), base = 0L))))\n')

# ------------------------------------------------------------------ StateAverageFCISolver
add("pyscf.mcscf.StateAverageFCISolver", "__description__", _MF + '''w <- c(0.25, 0.75)
mc <- mcscf_state_average(mcscf_CASCI(mf, 4L, 4L), w); invisible(mc$kernel())
fs <- mc$fcisolver
stopifnot(inherits(fs, "pyscf.mcscf.addons.StateAverageFCISolver"), fs$nroots == 2)
es <- unlist(fs$e_states); stopifnot(length(es) == 2, es[1] < es[2])
stopifnot(abs(mc$e_tot - sum(w * es)) < 1e-8)
ref <- mcscf_CASCI(mf, 4L, 4L); ref$fcisolver$nroots <- 2L; invisible(ref$kernel())
stopifnot(max(abs(unlist(ref$e_tot) - es)) < 1e-7)
d <- fs$make_rdm1(mc$ci, 4L, mc$nelecas); ds <- fs$states_make_rdm1(mc$ci, 4L, mc$nelecas)
stopifnot(max(abs(d - (w[1] * ds[[1]] + w[2] * ds[[2]]))) < 1e-12)
d12 <- fs$make_rdm12(mc$ci, 4L, mc$nelecas); s12 <- fs$states_make_rdm12(mc$ci, 4L, mc$nelecas)
stopifnot(max(abs(d12[[2]] - (w[1] * s12[[2]][[1]] + w[2] * s12[[2]][[2]]))) < 1e-12)
''')
_FCIBASE_T = _MF + '''fs0 <- mcscf_CASCI(mf, 4L, 4L)$fcisolver; fs0$conv_tol <- 1e-11; fs0$max_cycle <- 77L
s <- {W}(fs0, {ARG}, NULL)
stopifnot(s$conv_tol == 1e-11, s$max_cycle == 77)
s2 <- {W}(fci_solver(mol), {ARG}, NULL); stopifnot(same(s2$mol, mol))
'''
_WFNSYM_T = _MF + '''fs0 <- mcscf_CASCI(mf, 4L, 4L)$fcisolver; fs0$wfnsym <- "B2"
stopifnot({W}(fs0, {ARG}, NULL)$wfnsym == "B2")
stopifnot({W}(fs0, {ARG}, "A1")$wfnsym == "A1")
stopifnot({W}(fs0, {ARG}, 3L)$wfnsym == 3)
'''
for p, arg in (("pyscf.mcscf.StateAverageFCISolver", "c(0.5, 0.5)"),
               ("pyscf.mcscf.StateSpecificFCISolver", "1L")):
    add(p, "fcibase", sub(_FCIBASE_T, W=wrapper(p), ARG=arg))
    add(p, "wfnsym", sub(_WFNSYM_T, W=wrapper(p), ARG=arg))
add("pyscf.mcscf.StateAverageFCISolver", "weights", _MF + '''fs0 <- mcscf_CASCI(mf, 4L, 4L)$fcisolver
s <- mcscf_StateAverageFCISolver(fs0, c(0.2, 0.3, 0.5), NULL); stopifnot(s$nroots == 3)
w <- c(0.2, 0.3, 0.5)
mc <- mcscf_state_average(mcscf_CASCI(mf, 4L, 4L), w); invisible(mc$kernel())
es <- unlist(mc$e_states); stopifnot(length(es) == 3, abs(mc$e_tot - sum(w * es)) < 1e-8)
ds <- mc$fcisolver$states_make_rdm1(mc$ci, 4L, mc$nelecas)
stopifnot(max(abs(mc$fcisolver$make_rdm1(mc$ci, 4L, mc$nelecas) - (w[1] * ds[[1]] + w[2] * ds[[2]] + w[3] * ds[[3]]))) < 1e-12)
''')

# ------------------------------------------------------------------ StateAverageMCSCF
_SAMC = _MF + '''mc0 <- mcscf_CASCI(mf, 4L, 4L); mc0$conv_tol <- 1e-11
w <- c(0.25, 0.75)
mc <- mcscf_state_average(mc0, w); invisible(mc$kernel())
'''
add("pyscf.mcscf.StateAverageMCSCF", "__description__", _SAMC + '''stopifnot(inherits(mc, "pyscf.mcscf.addons.StateAverageMCSCF"), mc$conv_tol == 1e-11,
          inherits(mc$fcisolver, "pyscf.mcscf.addons.StateAverageFCISolver"))
es <- unlist(mc$e_states)
stopifnot(all(unlist(mc$weights) == w), length(es) == 2, abs(mc$e_average - sum(w * es)) < 1e-12)
u <- mc$undo_state_average()
stopifnot(!inherits(u, "pyscf.mcscf.addons.StateAverageMCSCF"),
          !inherits(u$fcisolver, "pyscf.mcscf.addons.StateAverageFCISolver"))
o <- mcscf_StateAverageMCSCF(mc0, mc$fcisolver)
stopifnot(o$conv_tol == 1e-11, o$ncas == 4, same(o$fcisolver, mc$fcisolver))
mx <- mcscf_state_average_mix(mcscf_CASCI(mf, 4L, 4L), list(fci_solver(mol, singlet = TRUE), fci_solver(mol, singlet = TRUE)), c(0.5, 0.5))
stopifnot(inherits(mx, "pyscf.mcscf.addons.StateAverageMCSCF"))
''')
add("pyscf.mcscf.StateAverageMCSCF", "my_mc", _SAMC + '''mc0$max_memory <- 1234
o <- mcscf_StateAverageMCSCF(mc0, mc$fcisolver)
stopifnot(o$conv_tol == 1e-11, o$max_memory == 1234, o$ncas == 4, same(o$`_scf`, mf))
''')
add("pyscf.mcscf.StateAverageMCSCF", "fcisolver", _SAMC + '''o <- mcscf_StateAverageMCSCF(mc0, mc$fcisolver)
stopifnot(same(o$fcisolver, mc$fcisolver), all(unlist(o$weights) == w))
stopifnot(max(abs(unlist(o$e_states) - unlist(mc$fcisolver$e_states))) == 0)
s1 <- fci_solver(mol, singlet = TRUE); s2 <- fci_solver(mol, singlet = TRUE)
mix <- mcscf_StateAverageMixFCISolver(list(s1, s2), c(0.4, 0.6))
o2 <- mcscf_StateAverageMCSCF(mc0, mix); stopifnot(same(o2$fcisolver, mix), all(unlist(o2$weights) == c(0.4, 0.6)))
''')

# ------------------------------------------------------------------ StateAverageMCSCFSolver (corrected)
correct("pyscf.mcscf.StateAverageMCSCFSolver", "__description__",
        "Marker (tag) class that defines no attributes or methods of its own; only a "
        "\\code{$Gradients()} method is attached to it when PySCF's state-averaged CASSCF "
        "gradient module (\\code{pyscf.grad.sacasscf}) is loaded. PySCF uses it to "
        "recognise state-averaged MCSCF objects (e.g. in gradients and in "
        "\\code{\\link{mcscf_newton}}); it is not used for calculations on its own.")
add("pyscf.mcscf.StateAverageMCSCFSolver", "__description__", _MF + '''mo <- reticulate::import("pyscf.mcscf"); bi <- reticulate::import_builtins()
std <- c("__module__", "__dict__", "__weakref__", "__doc__")
invisible(reticulate::import("pyscf.grad.sacasscf"))
own <- setdiff(unlist(bi$list(bi$vars(mo$StateAverageMCSCFSolver)$keys())), std)
stopifnot(identical(own, "Gradients"))
sa <- mcscf_state_average(mcscf_CASSCF(mf, 4L, 4L), c(0.5, 0.5))
stopifnot(bi$isinstance(sa, mo$StateAverageMCSCFSolver), !bi$isinstance(mcscf_CASSCF(mf, 4L, 4L), mo$StateAverageMCSCFSolver))
stopifnot(bi$isinstance(mcscf_newton(sa), mo$StateAverageMCSCFSolver))
stopifnot(!bi$isinstance(mcscf_newton(mcscf_CASSCF(mf, 4L, 4L)), mo$StateAverageMCSCFSolver))
''')

# ------------------------------------------------------------------ StateAverageMixFCISolver
add("pyscf.mcscf.StateAverageMixFCISolver", "__description__", _MF + '''s1 <- fci_solver(mol, singlet = TRUE); s1$nroots <- 2L
s2 <- fci_solver(mol, singlet = FALSE); s2$spin <- 2L
w <- c(0.3, 0.3, 0.4)
mc <- mcscf_state_average_mix(mcscf_CASCI(mf, 4L, 4L), list(s1, s2), w); invisible(mc$kernel())
stopifnot(inherits(mc$fcisolver, "pyscf.mcscf.addons.StateAverageMixFCISolver"))
es <- unlist(mc$e_states); stopifnot(length(es) == 3)
r1 <- mcscf_CASCI(mf, 4L, 4L); r1$fcisolver <- fci_solver(mol, singlet = TRUE); r1$fcisolver$nroots <- 2L
invisible(r1$kernel())
r2 <- mcscf_CASCI(mf, 4L, c(3L, 1L)); invisible(r2$kernel())
stopifnot(max(abs(es[1:2] - unlist(r1$e_tot))) < 1e-7, abs(es[3] - r2$e_tot) < 1e-7)
stopifnot(abs(mc$e_tot - sum(w * es)) < 1e-8)
''')
add("pyscf.mcscf.StateAverageMixFCISolver", "fcisolvers", _MOL + '''s1 <- fci_solver(mol, singlet = TRUE); s1$conv_tol <- 1e-11; s1$nroots <- 2L
s2 <- fci_solver(mol, singlet = FALSE); s2$conv_tol <- 1e-6
mix <- mcscf_StateAverageMixFCISolver(list(s1, s2), c(0.3, 0.3, 0.4))
stopifnot(mix$conv_tol == 1e-11, length(mix$fcisolvers) == 2, same(mix$fcisolvers[[2]], s2))
''')
add("pyscf.mcscf.StateAverageMixFCISolver", "weights", _MOL + '''s1 <- fci_solver(mol, singlet = TRUE); s1$nroots <- 2L; s2 <- fci_solver(mol, singlet = TRUE)
mix <- mcscf_StateAverageMixFCISolver(list(s1, s2), c(0.3, 0.3, 0.4))
stopifnot(mix$nroots == 3, all(unlist(mix$weights) == c(0.3, 0.3, 0.4)))
''')

# ------------------------------------------------------------------ solver_args / state_args
_ARGS_NEW = {
    "pyscf.mcscf.StateAverageMixFCISolver_solver_args":
        ("A list with one entry per FCI solver, or \\code{NULL}. A vector of length > 1 "
         "also works, but a single value must be wrapped in \\code{list()}."),
    "pyscf.mcscf.StateAverageMixFCISolver_state_args":
        ("A list with one entry per state, e.g. CI vectors, or \\code{NULL}. A vector of "
         "length > 1 also works, but a single value must be wrapped in \\code{list()}."),
}
for p, t in _ARGS_NEW.items():
    correct(p, "data", t)
add("pyscf.mcscf.StateAverageMixFCISolver_solver_args", "__description__", _MOL + '''a <- mcscf_StateAverageMixFCISolver_solver_args(list("a", "b"))
stopifnot(a$`__getitem__`(1L) == "b", is.null(mcscf_StateAverageMixFCISolver_solver_args(NULL)$`__getitem__`(0L)))
mix <- mcscf_StateAverageMixFCISolver(list(fci_solver(mol, singlet = TRUE), fci_solver(mol, singlet = TRUE)), c(0.5, 0.5))
it <- reticulate::iterate(mix$`_loop_solver`(a, 7L))
stopifnot(length(it) == 2, identical(sapply(it, function(x) x[[2]][[1]]), c("a", "b")),
          all(sapply(it, function(x) x[[2]][[2]] == 7)))
''')
add("pyscf.mcscf.StateAverageMixFCISolver_solver_args", "data", _HELP + '''f <- mcscf_StateAverageMixFCISolver_solver_args
stopifnot(f(list(5))$`__getitem__`(0L) == 5, f(c(1, 2))$`__getitem__`(1L) == 2)
stopifnot(is.null(f(NULL)$`__getitem__`(1L)), is_err(f(5)$`__getitem__`(0L)))
''')
add("pyscf.mcscf.StateAverageMixFCISolver_state_args", "__description__", _MOL + '''st <- mcscf_StateAverageMixFCISolver_state_args(list("x", "y", "z"))
stopifnot(st$`__getitem__`(2L) == "z", is.null(mcscf_StateAverageMixFCISolver_state_args(NULL)$`__getitem__`(0L)))
s1 <- fci_solver(mol, singlet = TRUE); s1$nroots <- 2L; s2 <- fci_solver(mol, singlet = TRUE)
mix <- mcscf_StateAverageMixFCISolver(list(s1, s2), c(0.3, 0.3, 0.4))
it <- reticulate::iterate(mix$`_loop_solver`(st))
stopifnot(identical(unlist(it[[1]][[2]][[1]]), c("x", "y")), identical(it[[2]][[2]][[1]], "z"))
''')
add("pyscf.mcscf.StateAverageMixFCISolver_state_args", "data", _HELP + '''f <- mcscf_StateAverageMixFCISolver_state_args
stopifnot(f(list(5))$`__getitem__`(0L) == 5, f(c(1, 2, 3))$`__getitem__`(2L) == 3)
stopifnot(is.null(f(NULL)$`__getitem__`(1L)), is_err(f(5)$`__getitem__`(0L)))
''')

# ------------------------------------------------------------------ StateSpecificFCISolver
add("pyscf.mcscf.StateSpecificFCISolver", "__description__", _MF + '''ref <- mcscf_CASCI(mf, 4L, 4L); ref$fcisolver$nroots <- 2L; invisible(ref$kernel()); er <- unlist(ref$e_tot)
mc <- mcscf_state_specific_(mcscf_CASCI(mf, 4L, 4L), state = 1L); invisible(mc$kernel())
stopifnot(inherits(mc$fcisolver, "pyscf.mcscf.addons.StateSpecificFCISolver"), mc$fcisolver$nroots == 2)
stopifnot(length(mc$e_tot) == 1, abs(mc$e_tot - er[2]) < 1e-7, is.matrix(mc$ci), all(dim(mc$ci) == c(6, 6)))
''')
add("pyscf.mcscf.StateSpecificFCISolver", "state", _MF + '''fs0 <- mcscf_CASCI(mf, 4L, 4L)$fcisolver
s <- mcscf_StateSpecificFCISolver(fs0, 2L, NULL); stopifnot(s$state == 2, s$nroots == 3)
g <- mcscf_state_specific_(mcscf_CASCI(mf, 4L, 4L), state = 0L); invisible(g$kernel())
stopifnot(g$fcisolver$nroots == 1, abs(g$e_tot - mcscf_CASCI(mf, 4L, 4L)$kernel()[[1]]) < 1e-8)
''', basis="prose")

# ------------------------------------------------------------------ UCASCI / UCASSCF descriptions
add("pyscf.mcscf.UCASCI", "__description__", _MOL + _MOLS + '''umf <- scf_UHF(mol); invisible(umf$kernel())
mc <- mcscf_UCASCI(umf, 4L, 4L)
stopifnot(class(mc)[1] == "pyscf.mcscf.ucasci.UCASCI", inherits(mc$fcisolver, "pyscf.fci.direct_uhf.FCISolver"))
invisible(mc$kernel()); stopifnot(mc$e_tot < umf$e_tot, dim(mc$mo_coeff)[1] == 2)
md <- mcscf_UCASCI(scf_UHF(mol)$density_fit(), 4L, 4L)
stopifnot(class(md)[1] == "pyscf.mcscf.ucasci.UCASCI", !reticulate::py_has_attr(md$`_scf`, "with_df"))
stopifnot(class(mcscf_UCASCI(scf_UHF(mols), 4L, 4L))[1] == "pyscf.mcscf.ucasci.UCASCI")
''')
add("pyscf.mcscf.UCASSCF", "__description__", _MOL + '''umf <- scf_UHF(mol); invisible(umf$kernel())
mc <- mcscf_UCASSCF(umf, 4L, 4L)
stopifnot(class(mc)[1] == "pyscf.mcscf.umc1step.UCASSCF", dim(umf$mo_coeff)[1] == 2)
invisible(mc$kernel()); stopifnot(isTRUE(mc$converged), mc$e_tot < umf$e_tot)
md <- mcscf_UCASSCF(scf_UHF(mol)$density_fit(), 4L, 4L)
stopifnot(class(md)[1] == "pyscf.mcscf.umc1step.UCASSCF", !reticulate::py_has_attr(md$`_scf`, "with_df"))
''')

# ------------------------------------------------------------------ sc_nevpt
_NEV = _MF + 'mc <- mcscf_CASCI(mf, 4L, 4L); invisible(mc$kernel())\n'
add("pyscf.mrpt.sc_nevpt", "__description__", _NEV + '''out <- reticulate::py_capture_output(e <- mrpt_sc_nevpt(mc))
e0 <- mrpt_NEVPT(mc)$kernel()
stopifnot(is.numeric(e), length(e) == 1, e < 0, abs(e - e0) < 1e-10, grepl("deprecated", out))
''')
add("pyscf.mrpt.sc_nevpt", "mc", _NEV + '''m2 <- mcscf_CASSCF(mf, 4L, 4L); invisible(m2$kernel())
reticulate::py_capture_output(e <- mrpt_sc_nevpt(m2))
stopifnot(abs(e - mrpt_NEVPT(m2)$kernel()) < 1e-10)
reticulate::py_capture_output(e1 <- mrpt_sc_nevpt(mc)); stopifnot(abs(e1 - mrpt_NEVPT(mc)$kernel()) < 1e-10)
''')
add("pyscf.mrpt.sc_nevpt", "ci", _NEV + '''m2 <- mcscf_CASCI(mf, 4L, 4L); m2$fcisolver$nroots <- 2L; invisible(m2$kernel())
reticulate::py_capture_output(e0 <- mrpt_sc_nevpt(mc))
out <- reticulate::py_capture_output(e1 <- mrpt_sc_nevpt(mc, ci = m2$ci[[2]]))
stopifnot(abs(e1 - e0) < 1e-12, grepl("no effects", out))
stopifnot(abs(mrpt_NEVPT(m2, root = 1L)$kernel() - e0) > 1e-6)
''')
add("pyscf.mrpt.sc_nevpt", "verbose", _NEV + '''tmp <- tempfile(); fh <- reticulate::import_builtins()$open(tmp, "w"); mc$stdout <- fh
reticulate::py_capture_output(e0 <- mrpt_sc_nevpt(mc))
reticulate::py_capture_output(e9 <- mrpt_sc_nevpt(mc, verbose = 9L)); fh$flush()
stopifnot(file.size(tmp) == 0, abs(e0 - e9) < 1e-12)      # mc$verbose = 0: no log despite verbose = 9
mc$verbose <- 5L
reticulate::py_capture_output(mrpt_sc_nevpt(mc)); fh$flush(); fh$close()
stopifnot(file.size(tmp) > 100)                             # log level taken from mc
''')

# ------------------------------------------------------------------ MC-PDFT
for p, base, cl in (("pyscf.mcpdft.CASCIPDFT", "mcscf_CASCI", "pyscf.mcscf.casci.CASCI"),
                    ("pyscf.mcpdft.CASSCFPDFT", "mcscf_CASSCF", "pyscf.mcscf.mc1step.CASSCF")):
    w = wrapper(p)
    alias = "mcpdft_CASCI" if "CASCI" in p else "mcpdft_CASSCF"
    pyname = "CASCI" if "CASCI" in p else "CASSCF"
    extra = ('stopifnot(!inherits(mc, "pyscf.mcscf.mc1step.CASSCF"))\n' if pyname == "CASCI" else "")
    add(p, "__description__", _MF + sub('''mc <- {W}(mf, "tPBE", 4L, 4L)
stopifnot(inherits(mc, "pyscf.mcpdft.mcpdft._PDFT"), inherits(mc, "{CL}"), inherits(mc$otfnal, "pyscf.mcpdft.otfnal.otfnal"))
{EXTRA}m <- reticulate::import("pyscf.mcpdft"); stopifnot(same(m${PY}, m${PY}PDFT))
invisible(mc$kernel())
ref <- {BASE}(mf, 4L, 4L); invisible(ref$kernel())
stopifnot(abs(mc$e_mcscf - ref$e_tot) < 1e-6, abs(mc$e_tot - ref$e_tot) > 1e-4)
m2 <- {ALIAS}(mf, "tPBE", 4L, 4L)$run(); stopifnot(abs(m2$e_tot - mc$e_tot) < 1e-6)
''', W=w, CL=cl, EXTRA=extra, PY=pyname, BASE=base, ALIAS=alias))
    add(p, "mc_or_mf_or_mol", _MF + sub('''mc0 <- {BASE}(mf, 4L, 4L); invisible(mc0$kernel()); mc0$verbose <- 3L
p <- {W}(mc0, "tPBE", 4L, 4L)
stopifnot(same(p$`_scf`, mf), max(abs(p$mo_coeff - mc0$mo_coeff)) == 0, max(abs(p$ci - mc0$ci)) == 0,
          isTRUE(p$converged), p$verbose == 3, same(p$stdout, mc0$stdout))
pm <- {W}(mf, "tPBE", 4L, 4L); stopifnot(same(pm$`_scf`, mf), !isTRUE(pm$converged))
pl <- {W}(mol, "tPBE", 4L, 4L); stopifnot(inherits(pl$`_scf`, "pyscf.scf.hf.RHF"), !isTRUE(pl$`_scf`$converged))
pu <- {W}(scf_UHF(mol), "tPBE", 4L, 4L); stopifnot(!inherits(pu$`_scf`, "pyscf.scf.uhf.UHF"))
pg <- reticulate::import("pyscf.pbc.gto"); ps <- reticulate::import("pyscf.pbc.scf")
cell <- pg$M(atom = "H 0 0 0; H 0 0 0.74", a = diag(3) * 4, basis = "sto-3g", verbose = 0L)
stopifnot(grepl("PBC", err_msg({W}(ps$RHF(cell), "tPBE", 2L, 2L))), is_err({W}(cell, "tPBE", 2L, 2L)))
''', W=w, BASE=base))
    add(p, "ot", _MF + sub('''p1 <- {W}(mf, "tPBE", 4L, 4L); p2 <- {W}(mf, "ftPBE", 4L, 4L)
stopifnot(inherits(p1$otfnal, "pyscf.mcpdft.otfnal.transfnal"), inherits(p2$otfnal, "pyscf.mcpdft.otfnal.ftransfnal"))
stopifnot(is_err({W}(mf, "PBE", 4L, 4L)))
p3 <- {W}(mf, p1$otfnal, 4L, 4L); stopifnot(same(p3$otfnal, p1$otfnal))
p4 <- {W}(mf, paste0("t", mcpdft_hyb("PBE", 0.25)), 4L, 4L)
e1 <- p1$kernel()[[1]]; e4 <- p4$kernel()[[1]]
stopifnot(is.numeric(e4), abs(e1 - e4) > 1e-4)
''', W=w))

add("pyscf.mcpdft.get_mcpdft_child_class", "__description__", _MF + '''mc <- mcscf_CASCI(mf, 4L, 4L); mc$conv_tol <- 1e-11; invisible(mc$kernel())
p <- mcpdft_get_mcpdft_child_class(mc, "tPBE")
stopifnot(inherits(p, "pyscf.mcpdft.mcpdft._PDFT"), inherits(p, "pyscf.mcscf.casci.CASCI"), !same(p, mc))
stopifnot(p$conv_tol == 1e-11, max(abs(p$ci - mc$ci)) == 0, isTRUE(p$converged))
invisible(p$kernel()); stopifnot(abs(p$e_mcscf - mc$e_tot) < 1e-7, abs(p$e_tot - mc$e_tot) > 1e-4)
''')
add("pyscf.mcpdft.get_mcpdft_child_class", "mc", _MF + '''mc <- mcscf_CASSCF(mf, 4L, 4L); mc$max_memory <- 1234
p <- mcpdft_get_mcpdft_child_class(mc, "tPBE")
stopifnot(inherits(p, "pyscf.mcscf.mc1step.CASSCF"), same(p$`_scf`, mc$`_scf`), p$ncas == mc$ncas,
          identical(unlist(p$nelecas), unlist(mc$nelecas)), p$max_memory == 1234)
''')
add("pyscf.mcpdft.get_mcpdft_child_class", "ot", _MF + '''mc <- mcscf_CASCI(mf, 4L, 4L)
p1 <- mcpdft_get_mcpdft_child_class(mc, "tPBE"); p2 <- mcpdft_get_mcpdft_child_class(mc, "ftPBE")
stopifnot(inherits(p1$otfnal, "pyscf.mcpdft.otfnal.transfnal"), inherits(p2$otfnal, "pyscf.mcpdft.otfnal.ftransfnal"))
stopifnot(is_err(mcpdft_get_mcpdft_child_class(mc, "PBE")))
p3 <- mcpdft_get_mcpdft_child_class(mc, p1$otfnal); stopifnot(same(p3$otfnal, p1$otfnal))
p4 <- mcpdft_get_mcpdft_child_class(mc, paste0("t", mcpdft_hyb("PBE", 0.25)))
e1 <- p1$kernel()[[1]]; e4 <- p4$kernel()[[1]]; stopifnot(abs(e1 - e4) > 1e-4)
''')

add("pyscf.mcpdft.MultiStateMCPDFTSolver", "__description__", _MF + '''m <- reticulate::import("pyscf.mcpdft"); bi <- reticulate::import_builtins()
std <- c("__module__", "__dict__", "__weakref__", "__doc__")
own <- setdiff(unlist(bi$list(bi$vars(m$MultiStateMCPDFTSolver)$keys())), std)
stopifnot(length(own) == 0)
mc <- mcpdft_CASSCF(mf, "tPBE", 4L, 4L)
lin <- mc$multi_state(c(0.5, 0.5)); cms <- mc$multi_state(c(0.5, 0.5), method = "CMS")
stopifnot(inherits(lin, "pyscf.mcpdft.lpdft._LPDFT"), inherits(cms, "pyscf.mcpdft.mspdft._MSPDFT"))
stopifnot(bi$isinstance(lin, m$MultiStateMCPDFTSolver), bi$isinstance(cms, m$MultiStateMCPDFTSolver),
          !bi$isinstance(mc, m$MultiStateMCPDFTSolver))
stopifnot(bi$isinstance(mcpdft_MultiStateMCPDFTSolver(), m$MultiStateMCPDFTSolver))
''')


# ------------------------------------------------------------------ stable CASSCF energies
# H2O/sto-3g CAS(4,4) CASSCF has two local minima that are reached
# non-deterministically; tests comparing CASSCF energies use CAS(2,2) instead.
def _cas22(path, key, pairs):
    code = TESTS[path][key]
    for a, b in pairs:
        assert a in code, (path, key, a)
        code = code.replace(a, b)
    TESTS[path][key] = code


_cas22("pyscf.mcpdft.CASSCFPDFT", "__description__", [("4L, 4L", "2L, 2L")])
_cas22("pyscf.mcscf.DFCASSCF", "__description__", [("4L, 4L", "2L, 2L")])
_cas22("pyscf.mcscf.DFCASSCF", "auxbasis", [("4L, 4L", "2L, 2L")])
_cas22("pyscf.mcscf.UCASSCF", "ncore", [
    ("m1 <- mcscf_UCASSCF(umf, 4L, 4L, ncore = 3L); stopifnot(m1$ncore == 3)",
     "m1 <- mcscf_UCASSCF(umf, 2L, 2L, ncore = 4L); stopifnot(m1$ncore == 4)"),
    ("m2 <- mcscf_UCASSCF(umf, 4L, 4L, ncore = c(3L, 3L)); stopifnot(identical(as.integer(unlist(m2$ncore)), c(3L, 3L)))",
     "m2 <- mcscf_UCASSCF(umf, 2L, 2L, ncore = c(4L, 4L)); stopifnot(identical(as.integer(unlist(m2$ncore)), c(4L, 4L)))")])

del p, w, t, arg, base, cl, sym, scf, alias, pyname, extra
