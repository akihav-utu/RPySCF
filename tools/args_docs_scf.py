"""Tested argument descriptions for RPySCF help pages (SCF-related group).

Texts for arguments that PySCF 2.15.0 does not document in its docstrings.
Each text in TEXTS was written from the PySCF source (or, where BASIS says
"prose", from PySCF's own help prose) and checked by the R test in TESTS,
which uses the RPySCF wrappers. The generator appends the provenance marker.

TEXTS    = {python path: {arg: Rd text}}
TESTS    = {python path: {arg: R test code}}            (same keys as TEXTS)
UNTESTED = {python path: {arg: (Rd text, reason)}}
BASIS    = {python path: {arg: "prose" | "source"}}     (TEXTS and UNTESTED)
"""

# Shared R snippets (prepended to tests where used).
_H2 = 'mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)\n'
_H2O = ('mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", '
        'basis = "sto-3g", verbose = 0)\n')
_H2O631 = ('mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", '
           'basis = "6-31g", verbose = 0)\n')
_ERR = 'is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")\n'
# near-linearly-dependent H4 chain (normalized overlap eigenvalues down to 5.6e-8)
_H4 = ('m4 <- gto_M(atom = "H 0 0 0; H 0 0 0.05; H 0 0 0.1; H 0 0 0.8", '
       'basis = "6-31g", verbose = 0)\nS <- m4$intor("int1e_ovlp")\n'
       'Sn <- S / sqrt(outer(diag(S), diag(S)))\nev <- eigen(Sn, symmetric = TRUE)$values\n')

TEXTS = {}
TESTS = {}
BASIS = {}
UNTESTED = {}


def add(path, arg, text, test, basis="source"):
    TEXTS.setdefault(path, {})[arg] = text
    TESTS.setdefault(path, {})[arg] = test
    BASIS.setdefault(path, {})[arg] = basis


def untested(path, arg, text, reason, basis="source"):
    UNTESTED.setdefault(path, {})[arg] = (text, reason)
    BASIS.setdefault(path, {})[arg] = basis


# ---------------------------------------------------------------- DIIS family
_DEV = ("Object whose \\code{verbose} and \\code{stdout} settings the DIIS object "
        "takes over, normally the SCF object that will use it (e.g. from "
        "\\code{\\link{scf_RHF}}). With \\code{NULL} the print level is 4 (INFO) "
        "and output goes to the standard output.")
_UNUSED_FILE = ("Accepted for compatibility with the general DIIS class but not used: "
                "{cls} keeps its density and Fock matrices in memory and writes no file.")
_UNUSED_INCORE = ("Accepted for compatibility with the general DIIS class but not used: "
                  "{cls} always keeps its density and Fock matrices in memory.")

for _cls in ("ADIIS", "EDIIS"):
    _p = "pyscf.scf." + _cls
    _f = "scf_" + _cls
    add(_p, "dev", _DEV, _H2 + f'''mf <- scf_RHF(mol); mf$verbose <- 7L
d <- {_f}(dev = mf)
stopifnot(d$verbose == 7L)
stopifnot({_f}()$verbose == 4L)
''')
    add(_p, "filename", _UNUSED_FILE.format(cls=_cls), _H2O + f'''e0 <- scf_RHF(mol)$kernel()
tmp <- tempfile(fileext = ".h5")
mf <- scf_RHF(mol); mf$diis <- {_f}(dev = mf, filename = tmp)
e <- mf$kernel()
stopifnot(abs(e - e0) < 1e-7, !file.exists(tmp))
''')
    add(_p, "incore", _UNUSED_INCORE.format(cls=_cls), _H2O + f'''mf1 <- scf_RHF(mol); mf1$diis <- {_f}(dev = mf1, incore = TRUE)
mf2 <- scf_RHF(mol); mf2$diis <- {_f}(dev = mf2, incore = FALSE)
e1 <- mf1$kernel(); e2 <- mf2$kernel()
stopifnot(abs(e1 - e2) < 1e-9, length(mf1$diis$`_buffer`$fock) > 0)
''')

add("pyscf.scf.CDIIS", "filename",
    "Character. Name of an HDF5 file to which the DIIS vectors and error vectors "
    "are written during the SCF iterations, so that the DIIS state can be "
    "restored later with the \\code{$restore()} method of a DIIS object. With "
    "\\code{NULL} they are kept in memory (very large ones in a temporary file).",
    _H2O + '''e0 <- scf_RHF(mol)$kernel()
tmp <- tempfile(fileext = ".h5")
mf <- scf_RHF(mol); mf$diis <- scf_DIIS(mf, filename = tmp)
e <- mf$kernel()
stopifnot(abs(e - e0) < 1e-7, file.exists(tmp))
d2 <- scf_DIIS(mf); d2$restore(tmp)
stopifnot(length(d2$`_bookkeep`) > 0)
mf3 <- scf_RHF(mol); d3 <- scf_DIIS(mf3); mf3$diis <- d3; mf3$kernel()
stopifnot(is.null(d3$`_diisfile`))
''')

add("pyscf.scf.CDIIS", "Corth",
    "Matrix of orbital coefficients (AOs in rows) of an orthonormal basis, e.g. "
    "\\code{mf$mo_coeff}, in which the DIIS error vector t(C) (FDS - SDF) C is "
    "formed (F Fock, D density, S overlap matrix). With \\code{NULL} the error "
    "vector FDS - SDF is formed in the AO basis.",
    _H2O + '''mf <- scf_RHF(mol); e0 <- mf$kernel()
C <- mf$mo_coeff; S <- mf$get_ovlp(); D <- 0.9 * mf$make_rdm1()
F <- mf$get_fock(dm = D)
dmod <- reticulate::import("pyscf.scf.diis")
ev <- dmod$get_err_vec(S, D, F, C)
ref <- t(C) %*% (F %*% D %*% S - S %*% D %*% F) %*% C
stopifnot(max(abs(ev - as.vector(t(ref)))) < 1e-10)
ev0 <- dmod$get_err_vec(S, D, F, NULL)
ref0 <- F %*% D %*% S - S %*% D %*% F
stopifnot(max(abs(ev0 - as.vector(t(ref0)))) < 1e-10)
mf2 <- scf_RHF(mol); d <- scf_DIIS(mf2, Corth = C); mf2$diis <- d
stopifnot(abs(mf2$kernel() - e0) < 1e-8, max(abs(d$Corth - C)) == 0)
''')

# ---------------------------------------------------------------- convert_to_*
_CONV = {
    "ghf": ("GHF (or GKS)", "scf_GHF", "scf_UHF", ""),
    "rhf": ("RHF, ROHF, RKS or ROKS", "scf_RHF", "scf_UHF",
            " A GHF object \\code{mf} raises an error also when \\code{out} is given."),
    "uhf": ("UHF (or UKS)", "scf_UHF", "scf_RHF",
            " A GHF object \\code{mf} raises an error also when \\code{out} is given."),
}
for _k, (_types, _ok, _bad, _extra) in _CONV.items():
    _test = _ERR + _H2 + f'''mf <- scf_RHF(mol); mf$kernel()
out <- {_ok}(mol)
res <- scf_convert_to_{_k}(mf, out = out)
stopifnot(reticulate::py_id(res) == reticulate::py_id(out))
stopifnot(abs(out$e_tot - mf$e_tot) < 1e-12, !is.null(out$mo_coeff))
stopifnot(is_err(scf_convert_to_{_k}(mf, out = {_bad}(mol))))
'''
    if _k == "ghf":
        _test += 'stopifnot(nrow(out$mo_coeff) == 2 * mol$nao)\n'
    else:
        _test += ('g <- scf_GHF(mol); g$kernel()\n'
                  f'stopifnot(is_err(scf_convert_to_{_k}(g, out = {_ok}(mol))))\n')
    add(f"pyscf.scf.convert_to_{_k}", "out",
        f"An existing {_types} object (e.g. from \\code{{\\link{{{_ok}}}}}) to fill "
        "instead of creating a new one: the attributes of \\code{mf} are copied "
        "into it, its orbitals are set to the converted orbitals of \\code{mf}, and "
        "this same object is returned. An object of another type raises an error."
        + _extra, _test)

# ---------------------------------------------------------------- fast_newton
_FN_SETUP = '''atm <- "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59"
ref <- scf_RHF(gto_M(atom = atm, basis = "6-31g", verbose = 0)); e0 <- ref$kernel()
run_logged <- function(...) {
  log <- tempfile(fileext = ".log")
  m <- gto_M(atom = atm, basis = "6-31g", verbose = 3L, output = log)
  mf <- scf_RHF(m)
  scf_fast_newton(mf, ...)
  m$stdout$flush()
  list(mf = mf, guess = any(grepl("Generating initial guess", readLines(log))))
}
'''
add("pyscf.scf.fast_newton", "mo_coeff",
    "Initial orbital coefficients (AOs in rows; for UHF an array of the alpha and "
    "beta matrices) for the Newton solver. Used only together with \\code{mo_occ}: "
    "if either is \\code{NULL}, \\code{mf$mo_coeff} and \\code{mf$mo_occ} are used, "
    "and if those are \\code{NULL} too, the initial guess is first made by a "
    "loosely converged density-fitted SCF run. Ignored if \\code{dm0} is given.",
    _FN_SETUP + '''r1 <- run_logged(mo_coeff = ref$mo_coeff, mo_occ = ref$mo_occ)
stopifnot(!r1$guess, abs(r1$mf$e_tot - e0) < 1e-8)
r2 <- run_logged(mo_coeff = ref$mo_coeff)
stopifnot(r2$guess, abs(r2$mf$e_tot - e0) < 1e-8)
r3 <- run_logged()
stopifnot(r3$guess)
r4 <- run_logged(dm0 = ref$make_rdm1(), mo_coeff = ref$mo_coeff[, 13:1], mo_occ = ref$mo_occ)
stopifnot(!r4$guess, abs(r4$mf$e_tot - e0) < 1e-8)
''')
add("pyscf.scf.fast_newton", "mo_occ",
    "Occupation numbers of the initial orbitals \\code{mo_coeff} (a vector, for UHF "
    "two rows for alpha and beta). Used only together with \\code{mo_coeff}; if "
    "either is \\code{NULL}, \\code{mf$mo_coeff} and \\code{mf$mo_occ} are used "
    "instead. Ignored if \\code{dm0} is given.",
    _FN_SETUP + '''r1 <- run_logged(mo_coeff = ref$mo_coeff, mo_occ = ref$mo_occ)
stopifnot(!r1$guess, abs(r1$mf$e_tot - e0) < 1e-8)
r2 <- run_logged(mo_occ = ref$mo_occ)
stopifnot(r2$guess)
m <- gto_M(atom = atm, basis = "6-31g", verbose = 0)
mf <- scf_RHF(m); mf$mo_coeff <- ref$mo_coeff; mf$mo_occ <- ref$mo_occ
scf_fast_newton(mf, mo_occ = ref$mo_occ)
stopifnot(abs(mf$e_tot - e0) < 1e-8)
''')
add("pyscf.scf.fast_newton", "dm0",
    "Initial density matrix in the AO basis (for UHF an array of the alpha and "
    "beta matrices). If given, the initial orbitals of the Newton solver are "
    "derived from it, and \\code{mo_coeff} and \\code{mo_occ} are ignored.",
    _FN_SETUP + '''r1 <- run_logged(dm0 = ref$make_rdm1())
stopifnot(!r1$guess, abs(r1$mf$e_tot - e0) < 1e-8)
r2 <- run_logged(dm0 = ref$make_rdm1(), mo_coeff = ref$mo_coeff[, 13:1], mo_occ = ref$mo_occ)
stopifnot(!r2$guess, abs(r2$mf$e_tot - e0) < 1e-8)
''')
add("pyscf.scf.fast_newton", "auxbasis",
    "Auxiliary basis set (a name, or a basis specification as for \\code{mol$basis}) "
    "of the density fitting used in the approximate Newton solver and in the "
    "initial-guess SCF run. With \\code{NULL} an even-tempered basis generated from "
    "the \\code{\"ahlrichs\"} fitting basis is used. The density fitting only "
    "approximates the solver: the final energy is that of \\code{mf} without "
    "density fitting.",
    _FN_SETUP + '''mdf <- scf_RHF(gto_M(atom = atm, basis = "6-31g", verbose = 0))$density_fit()
edf <- mdf$kernel()
for (ab in list(NULL, "weigend", "def2-universal-jkfit")) {
  m <- gto_M(atom = atm, basis = "6-31g", verbose = 0); mf <- scf_RHF(m)
  if (is.null(ab)) scf_fast_newton(mf) else scf_fast_newton(mf, auxbasis = ab)
  stopifnot(mf$converged, abs(mf$e_tot - e0) < 1e-8)
}
stopifnot(abs(edf - e0) > 1e-7)
''')
add("pyscf.scf.fast_newton", "dual_basis",
    "Basis set of a projected copy of the molecule on which the approximate "
    "(density-fitted) Newton solver evaluates the orbital Hessian, to make it "
    "cheaper. A basis name is applied to all elements; a named list (e.g. "
    "\\code{list(O = \"sto-3g\")}) replaces, for the listed elements only, the "
    "PySCF choice (3-21G for nuclear charge up to 10, DZP for 11-12, DZ for 13-18, "
    "DZP up to 86, STO-3G above). With \\code{NULL} the basis of \\code{mf} is used. "
    "The final energy and orbitals are in the basis of \\code{mf}.",
    _FN_SETUP + '''pm <- reticulate::import("pyscf.soscf.newton_ah")
m <- gto_M(atom = atm, basis = "6-31g", verbose = 0)
stopifnot(pm$project_mol(m, "sto-3g")$nao == 7)
p2 <- pm$project_mol(m, list(O = "sto-3g"))
stopifnot(p2$nao == 5 + 2 * 2)
for (db in list("sto-3g", list(O = "sto-3g"))) {
  mf <- scf_RHF(gto_M(atom = atm, basis = "6-31g", verbose = 0))
  scf_fast_newton(mf, dual_basis = db)
  stopifnot(mf$converged, abs(mf$e_tot - e0) < 1e-8, all(dim(mf$mo_coeff) == c(13, 13)))
}
''')

# ---------------------------------------------------------------- get_ghf_orbspin
_ORB_SETUP = '''li <- gto_M(atom = "Li 0 0 0", basis = "sto-3g", spin = 1, verbose = 0)
ro <- scf_ROHF(li); ro$kernel()
uh <- scf_UHF(li); uh$kernel()
'''
add("pyscf.scf.get_ghf_orbspin", "mo_energy",
    "Orbital energies as a numeric array: for RHF/ROHF orbitals the 1-d array "
    "\\code{mf$mo_energy} of \\code{\\link{scf_RHF}}/\\code{\\link{scf_ROHF}}, for "
    "UHF orbitals the 2-row matrix (alpha, beta) of \\code{\\link{scf_UHF}} (a plain "
    "R vector is sent to Python as a 1-d array). For UHF the "
    "occupied and then the virtual orbitals of both spins are ordered by energy; "
    "the result gives the spin (0 alpha, 1 beta) of each GHF orbital.",
    _ERR + _ORB_SETUP + '''o <- scf_get_ghf_orbspin(uh$mo_energy, uh$mo_occ)
occ <- c(uh$mo_energy[1, uh$mo_occ[1, ] > 0], uh$mo_energy[2, uh$mo_occ[2, ] > 0])
spin <- c(rep(0, sum(uh$mo_occ[1, ] > 0)), rep(1, sum(uh$mo_occ[2, ] > 0)))
stopifnot(all(o[seq_along(occ)] == spin[order(round(occ, 6))]), length(o) == 10)
stopifnot(all(scf_get_ghf_orbspin(ro$mo_energy, ro$mo_occ) == c(0, 1, 0, 1, 0, 1, 0, 1, 0, 1)))
stopifnot(all(scf_get_ghf_orbspin(as.vector(ro$mo_energy), as.vector(ro$mo_occ)) == c(0, 1, 0, 1, 0, 1, 0, 1, 0, 1)))   # plain vectors accepted
''')
add("pyscf.scf.get_ghf_orbspin", "mo_occ",
    "Occupation numbers, in the same form as \\code{mo_energy} (\\code{mf$mo_occ}). "
    "Occupied orbitals (occupation > 0) come first in the result. For RHF/ROHF, "
    "each doubly occupied orbital gives an alpha-beta pair, each singly occupied "
    "one an alpha orbital whose beta partner is placed first among the virtual "
    "orbitals, and each virtual orbital an alpha-beta pair.",
    _ORB_SETUP + '''stopifnot(all(ro$mo_occ == c(2, 1, 0, 0, 0)))
o <- scf_get_ghf_orbspin(ro$mo_energy, ro$mo_occ)
stopifnot(all(o == c(0, 1, 0, 1, 0, 1, 0, 1, 0, 1)))
occ2 <- ro$mo_occ; occ2[] <- c(2, 0, 1, 0, 0)
o2 <- scf_get_ghf_orbspin(ro$mo_energy, occ2)
stopifnot(all(o2 == c(0, 1, 0, 1, 0, 1, 0, 1, 0, 1)))
occ3 <- ro$mo_occ; occ3[] <- c(2, 2, 0, 0, 0)
stopifnot(all(scf_get_ghf_orbspin(ro$mo_energy, occ3) == rep(c(0, 1), 5)))
''')
add("pyscf.scf.get_ghf_orbspin", "is_rhf",
    "Logical. \\code{TRUE} if \\code{mo_energy} and \\code{mo_occ} are RHF/ROHF "
    "quantities (one set of orbitals for both spins), \\code{FALSE} for UHF "
    "quantities (alpha and beta sets). With \\code{NULL} this is decided from "
    "\\code{mo_energy}: a 1-d array means RHF/ROHF.",
    _ORB_SETUP + '''a <- scf_get_ghf_orbspin(ro$mo_energy, ro$mo_occ)
stopifnot(identical(a, scf_get_ghf_orbspin(ro$mo_energy, ro$mo_occ, is_rhf = TRUE)))
b <- scf_get_ghf_orbspin(uh$mo_energy, uh$mo_occ)
stopifnot(identical(b, scf_get_ghf_orbspin(uh$mo_energy, uh$mo_occ, is_rhf = FALSE)))
c2 <- scf_get_ghf_orbspin(uh$mo_energy, uh$mo_occ, is_rhf = TRUE)
stopifnot(!identical(b, c2))
''')

# ---------------------------------------------------------------- orthogonalization
add("pyscf.scf.canonical_orth_", "S",
    "Overlap matrix of the basis functions (numeric symmetric matrix, e.g. "
    "\\code{mol$intor(\"int1e_ovlp\")} or \\code{mf$get_ovlp()}). It is first scaled "
    "to unit diagonal; the returned matrix X (one row per basis function, one "
    "column per retained eigenvector) satisfies t(X) S X = identity.",
    _H2O + '''S <- mol$intor("int1e_ovlp")
X <- scf_canonical_orth_(S)
stopifnot(nrow(X) == 7, ncol(X) == 7, max(abs(t(X) %*% S %*% X - diag(7))) < 1e-10)
S2 <- S * 4
X2 <- scf_canonical_orth_(S2)
stopifnot(max(abs(t(X2) %*% S2 %*% X2 - diag(7))) < 1e-10)
''')
add("pyscf.scf.canonical_orth_", "thr",
    "Eigenvalue threshold: eigenvectors of the overlap matrix scaled to unit "
    "diagonal with eigenvalues below \\code{thr} are discarded, which removes "
    "(near) linear dependencies; the result has one column per eigenvalue "
    "\\code{>= thr}.",
    _H4 + '''for (thr in c(1e-10, 1e-7, 1e-4, 1e-2)) {
  X <- scf_canonical_orth_(S, thr = thr)
  stopifnot(ncol(X) == sum(ev >= thr), max(abs(t(X) %*% S %*% X - diag(ncol(X)))) < 1e-8)
}
stopifnot(ncol(scf_canonical_orth_(S, thr = 1e-10)) == 8, ncol(scf_canonical_orth_(S, thr = 1e-2)) == 5)
''')
add("pyscf.scf.partial_cholesky_orth_", "S",
    "Overlap matrix of the basis functions (numeric symmetric matrix, e.g. "
    "\\code{mol$intor(\"int1e_ovlp\")}). The basis functions selected by a pivoted "
    "Cholesky decomposition of the overlap scaled to unit diagonal are "
    "orthogonalized canonically; the rows of the result X for the dropped "
    "functions are zero, and t(X) S X = identity.",
    _H4 + '''X <- scf_partial_cholesky_orth_(S, cholthr = 1e-2)
stopifnot(nrow(X) == 8, sum(rowSums(abs(X)) == 0) > 0)
stopifnot(max(abs(t(X) %*% S %*% X - diag(ncol(X)))) < 1e-8)
X0 <- scf_partial_cholesky_orth_(S, cholthr = 1e-9, canthr = 1e-10)
stopifnot(ncol(X0) == 8, all(rowSums(abs(X0)) > 0))
''')
add("pyscf.scf.partial_cholesky_orth_", "canthr",
    "Eigenvalue threshold of the canonical orthogonalization (as \\code{thr} of "
    "\\code{\\link{scf_canonical_orth_}}) applied to the sub-basis selected by the "
    "pivoted Cholesky step.",
    _H4 + '''idx <- which(rowSums(abs(scf_partial_cholesky_orth_(S))) > 0)
for (ct in c(1e-10, 1e-6, 1e-3)) {
  X <- scf_partial_cholesky_orth_(S, canthr = ct)
  Xs <- scf_canonical_orth_(S[idx, idx], thr = ct)
  stopifnot(ncol(X) == ncol(Xs), ncol(X) == sum(ev >= ct))
  if (ct > 1e-8) stopifnot(max(abs(tcrossprod(X[idx, ]) - tcrossprod(Xs))) < 1e-6)
}
stopifnot(ncol(scf_partial_cholesky_orth_(S, canthr = 1e-3)) < 8)
''')
add("pyscf.scf.partial_cholesky_orth_", "cholthr",
    "Tolerance of the pivoted Cholesky decomposition of the overlap matrix scaled "
    "to unit diagonal: basis functions are selected until the largest remaining "
    "diagonal element falls below \\code{cholthr}. A larger value drops more "
    "basis functions (their rows of the result are zero).",
    _H4 + '''nz <- sapply(c(1e-9, 1e-3, 1e-1), function(ct)
  sum(rowSums(abs(scf_partial_cholesky_orth_(S, cholthr = ct))) == 0))
stopifnot(nz[1] == 0, nz[2] > nz[1], nz[3] > nz[2])
''')
add("pyscf.scf.remove_linear_dep_", "cholesky_threshold",
    "Tolerance of the pivoted Cholesky decomposition (as \\code{cholthr} of "
    "\\code{\\link{scf_partial_cholesky_orth_}}) used when partial Cholesky "
    "orthogonalization is applied, i.e. when the condition number of the overlap "
    "matrix reaches the inverse machine epsilon (about 4.5e15) or "
    "\\code{force_pivoted_cholesky} is \\code{TRUE}. A larger value removes more "
    "basis functions (fewer molecular orbitals).",
    _H4 + '''nmo <- sapply(c(1e-10, 1e-3, 1e-1), function(ct) {
  m <- scf_remove_linear_dep(scf_RHF(m4), cholesky_threshold = ct, force_pivoted_cholesky = TRUE)
  m$kernel(); ncol(m$mo_coeff) })
stopifnot(nmo[1] == 8, nmo[2] < nmo[1], nmo[3] < nmo[2])
m0 <- scf_RHF(m4); m0$kernel()
m <- scf_remove_linear_dep(scf_RHF(m4), cholesky_threshold = 1e-1)
m$kernel(); stopifnot(ncol(m$mo_coeff) == ncol(m0$mo_coeff))
''')
add("pyscf.scf.remove_linear_dep_", "force_pivoted_cholesky",
    "Logical. If \\code{TRUE}, partial Cholesky orthogonalization is installed "
    "in the SCF object regardless of the condition number of the overlap matrix. "
    "If \\code{FALSE}, the object is changed only when the condition number "
    "exceeds \\code{1/lindep} (then canonical orthogonalization is used, or "
    "partial Cholesky orthogonalization for condition numbers beyond the inverse "
    "machine epsilon).",
    _H4 + '''eig_str <- function(m) reticulate::py_str(reticulate::py_get_attr(m, "_eigh"))
Sraw <- eigen(S, symmetric = TRUE)$values; cond <- max(Sraw) / min(Sraw)
stopifnot(cond > 1e6, cond < 1e10)
m1 <- scf_remove_linear_dep(scf_RHF(m4))
stopifnot(!grepl("eigh_with", eig_str(m1)))
m2 <- scf_remove_linear_dep(scf_RHF(m4), lindep = 1e-6)
stopifnot(grepl("canonical_orth", eig_str(m2)))
m3 <- scf_remove_linear_dep(scf_RHF(m4), force_pivoted_cholesky = TRUE)
stopifnot(grepl("pivot_cholesky", eig_str(m3)))
m5 <- scf_remove_linear_dep(scf_RHF(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)), force_pivoted_cholesky = TRUE)
stopifnot(grepl("pivot_cholesky", eig_str(m5)))
''')

# ---------------------------------------------------------------- ao2mo / df load
_LOAD_EXTRA = (" An array (e.g. an R matrix) or an h5py Dataset is returned unchanged. "
               "The object is a context manager: \\code{$__enter__()} opens the file and "
               "returns the data, \\code{$__exit__(NULL, NULL, NULL)} closes the file; "
               "in R it can be used as \\code{with(x \\%as\\% eri, ...)} of reticulate.")
add("pyscf.ao2mo.load", "eri",
    "The 2-electron integrals to read: the name of an HDF5 file (character, e.g. "
    "written by \\code{\\link{ao2mo_full}} with a file name), an open h5py File or "
    "Group, or an object with a \\code{name} field holding a file name; the "
    "dataset \\code{dataname} is read from it." + _LOAD_EXTRA,
    _H2O + '''library(reticulate)
mf <- scf_RHF(mol); mf$kernel()
f <- tempfile(fileext = ".h5"); ao2mo_full(mol, mf$mo_coeff, f)
ld <- ao2mo_load(f); e <- ld$`__enter__`()
stopifnot(inherits(e, "h5py._hl.dataset.Dataset"), identical(unlist(e$shape), c(28L, 28L)))
ld$`__exit__`(NULL, NULL, NULL)
h5 <- import("h5py"); fh <- h5$File(f, "r")
e2 <- ao2mo_load(fh)$`__enter__`(); stopifnot(identical(unlist(e2$shape), c(28L, 28L))); fh$close()
x <- matrix(c(1.5, 2.5, 3.5, 4.5), 2)
stopifnot(identical(ao2mo_load(x)$`__enter__`(), x))
with(ao2mo_load(f) %as% eri, stopifnot(identical(unlist(eri$shape), c(28L, 28L))))
''')
add("pyscf.ao2mo.load", "dataname",
    "Character. Name of the dataset inside the HDF5 file or group given as "
    "\\code{eri}. With \\code{NULL} the whole file or group (an h5py object) is "
    "returned instead of a dataset.",
    _H2O + '''mf <- scf_RHF(mol); mf$kernel()
f <- tempfile(fileext = ".h5"); ao2mo_full(mol, mf$mo_coeff, f)
h5 <- reticulate::import("h5py"); fh <- h5$File(f, "a"); fh$`__setitem__`("mine", matrix(1, 3, 3)); fh$close()
ld <- ao2mo_load(f, dataname = "mine"); e <- ld$`__enter__`()
stopifnot(identical(unlist(e$shape), c(3L, 3L))); ld$`__exit__`(NULL, NULL, NULL)
ld <- ao2mo_load(f, dataname = NULL); g <- ld$`__enter__`()
stopifnot(inherits(g, "h5py._hl.files.File"), all(c("eri_mo", "mine") %in% reticulate::iterate(g$keys())))
ld$`__exit__`(NULL, NULL, NULL)
''')
add("pyscf.df.load", "eri",
    "The density-fitting 3-index (Cholesky-decomposed) integrals to read: the name "
    "of an HDF5 file (character), e.g. written by a \\code{\\link{df_DF}} object "
    "whose \\code{_cderi_to_save} field was set to a file name before "
    "\\code{$build()}, an open h5py File or Group, or an object with a "
    "\\code{name} field holding a file name; the entry \\code{dataname} is read "
    "from it (in files written by PySCF an h5py Group of blocks)." + _LOAD_EXTRA,
    _H2O + '''library(reticulate)
w <- df_DF(mol); f <- tempfile(fileext = ".h5"); w$`_cderi_to_save` <- f; w$build()
ld <- df_load(f); g <- ld$`__enter__`()
stopifnot(inherits(g, "h5py._hl.group.Group"), length(iterate(g$keys())) > 0)
ld$`__exit__`(NULL, NULL, NULL)
x <- matrix(c(1.5, 2.5, 3.5, 4.5), 2)
stopifnot(identical(df_load(x)$`__enter__`(), x))
with(df_load(f) %as% eri, stopifnot(length(iterate(eri$keys())) > 0))
''')
add("pyscf.df.load", "dataname",
    "Character. Name of the entry (dataset or group) inside the HDF5 file or "
    "group given as \\code{eri}. With \\code{NULL} the whole file or group (an "
    "h5py object) is returned.",
    _H2O + '''w <- df_DF(mol); f <- tempfile(fileext = ".h5"); w$`_cderi_to_save` <- f; w$build()
ld <- df_load(f, dataname = NULL); g <- ld$`__enter__`()
stopifnot(inherits(g, "h5py._hl.files.File"), "j3c" %in% reticulate::iterate(g$keys()))
ld$`__exit__`(NULL, NULL, NULL)
h5 <- reticulate::import("h5py"); fh <- h5$File(f, "a"); fh$`__setitem__`("mine", matrix(1, 2, 5)); fh$close()
ld <- df_load(f, dataname = "mine"); e <- ld$`__enter__`()
stopifnot(identical(unlist(e$shape), c(2L, 5L))); ld$`__exit__`(NULL, NULL, NULL)
''')
add("pyscf.ao2mo.restore", "tao",
    "Not used by the function; accepted for compatibility.",
    _H2O + '''eri <- mol$intor("int2e")
a <- ao2mo_restore(8, eri, 7L)
b <- ao2mo_restore(8, eri, 7L, tao = c(1, 2, 3))
stopifnot(identical(a, b), length(a) == 406)
stopifnot(identical(ao2mo_restore(4, eri, 7L), ao2mo_restore(4, eri, 7L, tao = "x")))
''')

# ---------------------------------------------------------------- density_fit
for _mod in ("df", "dft"):
    add(f"pyscf.{_mod}.density_fit", "obj",
        "Object with a \\code{density_fit} method: an SCF object (e.g. from "
        "\\code{\\link{scf_RHF}} or \\code{\\link{dft_RKS}}), an MCSCF object or a "
        "post-HF object (e.g. from \\code{\\link{mp_MP2}}). The function returns "
        "\\code{obj$density_fit(...)}, a density-fitted version of it; further "
        "arguments (e.g. \\code{auxbasis}) are passed on through \\code{...}.",
        _H2O + f'''mf <- scf_RHF(mol)
d <- {_mod}_density_fit(mf, auxbasis = "weigend")
stopifnot(d$with_df$auxbasis == "weigend", grepl("DF", class(d)[1]))
e1 <- d$kernel(); e2 <- mf$density_fit(auxbasis = "weigend")$kernel()
stopifnot(abs(e1 - e2) < 1e-10)
ks <- {_mod}_density_fit(dft_RKS(mol)); stopifnot(!is.null(ks$with_df))
mf$kernel(); pt <- {_mod}_density_fit(mp_MP2(mf)); stopifnot(grepl("DF", class(pt)[1]))
''')

# ---------------------------------------------------------------- make_auxbasis
add("pyscf.df.make_auxbasis", "xc",
    "Character. Name of the exchange-correlation functional the auxiliary basis is "
    "meant for. For an orbital basis with a predefined fitting basis, a hybrid "
    "functional (and \\code{\"HF\"}) selects the JK-fitting basis (e.g. "
    "\\code{\"cc-pvdz-jkfit\"}); a pure functional selects a J-fitting basis from the "
    "Basis Set Exchange if the optional Python package basis_set_exchange is "
    "installed, otherwise even-tempered Gaussians are generated. Not used when "
    "\\code{mp2fit} is \\code{TRUE}.",
    '''mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "cc-pvdz", verbose = 0)
a <- df_make_auxbasis(mol)
stopifnot(identical(unlist(a), c(O = "cc-pvdz-jkfit", H = "cc-pvdz-jkfit")[names(unlist(a))]))
stopifnot(identical(df_make_auxbasis(mol, xc = "b3lyp"), a))
p <- df_make_auxbasis(mol, xc = "lda")
stopifnot(!is.character(p$O))
if (!reticulate::py_module_available("basis_set_exchange")) stopifnot(is.list(p$O), length(p$O) > 10)
stopifnot(identical(df_make_auxbasis(mol, xc = "lda", mp2fit = TRUE), df_make_auxbasis(mol, mp2fit = TRUE)))
''')
add("pyscf.df.make_auxbasis", "mp2fit",
    "Logical. If \\code{TRUE}, the auxiliary basis for fitting the integrals of "
    "correlated methods such as MP2 (e.g. \\code{\"cc-pvdz-ri\"}) is selected "
    "instead of a J/JK-fitting basis; \\code{xc} is then not used.",
    '''mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "cc-pvdz", verbose = 0)
a <- df_make_auxbasis(mol, mp2fit = TRUE)
stopifnot(a$O == "cc-pvdz-ri", a$H == "cc-pvdz-ri")
stopifnot(identical(df_make_auxbasis(mol, xc = "lda", mp2fit = TRUE), a))
stopifnot(df_make_auxbasis(mol, mp2fit = FALSE)$O == "cc-pvdz-jkfit")
''')

# ---------------------------------------------------------------- DFT grids
_RADII_TEST = '''mol <- gto_M(atom = "Li 0 0 0; H 0 0 1.6", basis = "sto-3g", verbose = 0)
rad <- as.array(seq(0.5, 5, length.out = 20))
f <- {fn}(mol, rad)
rL <- {tr}(rad[3 + 1]); rH <- {tr}(rad[1 + 1])
a01 <- 0.25 * (rH / rL - rL / rH); a01 <- max(-0.5, min(0.5, a01))
g <- 0.3
stopifnot(abs(f(0L, 1L, g) - (g + a01 * (1 - g^2))) < 1e-12)
stopifnot(abs(f(1L, 0L, g) - (g - a01 * (1 - g^2))) < 1e-12)
f2 <- {fn}(mol, rad * 2)
stopifnot(abs(f2(0L, 1L, g) - f(0L, 1L, g)) < 1e-12)
rad2 <- rad; rad2[3 + 1] <- 4
stopifnot(abs({fn}(mol, rad2)(0L, 1L, g) - f(0L, 1L, g)) > 1e-3)
stopifnot(abs({fn}(mol, as.vector(rad))(0L, 1L, g) - f(0L, 1L, g)) < 1e-12)   # plain vector accepted
'''
add("pyscf.dft.becke_atomic_radii_adjust", "atomic_radii",
    "Numeric 1-d array of atomic radii indexed by nuclear charge: the radius of the "
    "element with charge Z is at 0-based position Z (R element Z + 1), e.g. "
    "a numeric vector \\code{r} (sent to Python as a 1-d array). Only the ratios of the radii of the atoms of \\code{mol} enter "
    "the Becke size adjustment g + a (1 - g^2) of the returned function, with "
    "a = (R_j/R_i - R_i/R_j)/4 limited to [-0.5, 0.5] for atoms i, j (0-based).",
    _ERR + _RADII_TEST.format(fn="dft_becke_atomic_radii_adjust", tr=""))
add("pyscf.dft.treutler_atomic_radii_adjust", "atomic_radii",
    "Numeric 1-d array of atomic radii indexed by nuclear charge: the radius of the "
    "element with charge Z is at 0-based position Z (R element Z + 1), e.g. "
    "a numeric vector \\code{r} (sent to Python as a 1-d array). Only the ratios of the square roots of the radii of the atoms "
    "of \\code{mol} enter the Treutler size adjustment g + a (1 - g^2) of the "
    "returned function, with a = (s_j/s_i - s_i/s_j)/4 limited to [-0.5, 0.5], "
    "s = sqrt(R), for atoms i, j (0-based).",
    _ERR + _RADII_TEST.format(fn="dft_treutler_atomic_radii_adjust", tr="sqrt"))

add("pyscf.dft.delley", "n",
    "Integer. Number of radial grid points; the points lie between 0 and the "
    "outermost radius of 12 Bohr, which is the last point.",
    '''g <- dft_delley(10L)
stopifnot(length(g[[1]]) == 10, length(g[[2]]) == 10, abs(max(g[[1]]) - 12) < 1e-12)
stopifnot(abs(g[[1]][10] - 12) < 1e-12, all(diff(g[[1]]) > 0), min(g[[1]]) > 0)
''')
add("pyscf.dft.gauss_chebyshev", "n",
    "Integer. Number of radial grid points.",
    '''g <- dft_gauss_chebyshev(15L)
stopifnot(length(g[[1]]) == 15, length(g[[2]]) == 15, all(g[[1]] > 0))
stopifnot(length(dft_gauss_chebyshev(40L)[[1]]) == 40)
''')
add("pyscf.dft.mura_knowles", "n",
    "Integer. Number of radial grid points.",
    '''g <- dft_mura_knowles(20L)
stopifnot(length(g[[1]]) == 20, length(g[[2]]) == 20, all(diff(g[[1]]) > 0))
''')
add("pyscf.dft.mura_knowles", "charge",
    "Nuclear charge of the atom. For Li, Be, Na, Mg, K and Ca (charges 3, 4, 11, "
    "12, 19, 20) the radial scale factor is 7 instead of 5.2, which gives a more "
    "extended grid; any other value (or \\code{NULL}) uses 5.2.",
    '''r0 <- dft_mura_knowles(20L)[[1]]
for (z in c(3L, 4L, 11L, 12L, 19L, 20L))
  stopifnot(max(abs(dft_mura_knowles(20L, charge = z)[[1]] / r0 - 7 / 5.2)) < 1e-12)
for (z in c(1L, 8L, 18L)) stopifnot(identical(dft_mura_knowles(20L, charge = z)[[1]], r0))
''')
add("pyscf.dft.treutler_ahlrichs", "n",
    "Integer. Number of radial grid points; they are returned in increasing order "
    "of the radius.",
    '''g <- dft_treutler(30L, 1L)
stopifnot(length(g[[1]]) == 30, length(g[[2]]) == 30, all(diff(g[[1]]) > 0))
''')
add("pyscf.dft.treutler_ahlrichs", "chg",
    "Integer. Nuclear charge of the atom; it selects the atom-specific scaling "
    "factor xi of Treutler and Ahlrichs (e.g. 0.8 for H, 0.9 for He, 1.8 for Li), "
    "by which all radii are scaled. If the module setting "
    "\\code{ATOM_SPECIFIC_TREUTLER_GRIDS} of pyscf.dft.radi is switched off, xi = 1 "
    "for every atom and \\code{chg} has no effect.",
    '''rH <- dft_treutler(30L, 1L)[[1]]; rHe <- dft_treutler(30L, 2L)[[1]]; rLi <- dft_treutler(30L, 3L)[[1]]
stopifnot(max(abs(rHe / rH - 0.9 / 0.8)) < 1e-12, max(abs(rLi / rH - 1.8 / 0.8)) < 1e-12)
radi <- reticulate::import("pyscf.dft.radi")
radi$ATOM_SPECIFIC_TREUTLER_GRIDS <- FALSE
a <- dft_treutler(30L, 1L)[[1]]; b <- dft_treutler(30L, 3L)[[1]]
radi$ATOM_SPECIFIC_TREUTLER_GRIDS <- TRUE
stopifnot(identical(a, b), max(abs(rH / a - 0.8)) < 1e-12)
''')
add("pyscf.dft.treutler_prune", "radii",
    "Not used by the function; accepted for compatibility with the other pruning "
    "functions.",
    '''rads <- dft_treutler(30L, 8L)[[1]]
a <- dft_treutler_prune(8L, rads, 302L)
b <- dft_treutler_prune(8L, rads, 302L, radii = as.array(rep(1, 100)))
stopifnot(identical(a, b), all(a == c(rep(14, 10), rep(50, 5), rep(302, 15))))
''')

# ---------------------------------------------------------------- 3c methods
for _t in ("RKS", "UKS", "ROKS", "GKS"):
    add(f"pyscf.dft.{_t}3C", "method",
        "Character. Name of the composite 3c method: \\code{\"b97-3c\"} (B97 functional "
        "with D3(BJ) dispersion and SRB corrections, def2-mTZVP basis), "
        "\\code{\"r2scan-3c\"} (r2SCAN with D4 dispersion and gCP corrections, "
        "def2-mTZVPP basis) or \\code{\"wb97x-3c\"} (based on wB97X-V with D4 "
        "dispersion, vDZP basis with ECPs; needs the optional Python package "
        "basis_set_exchange). Case-insensitive; \\code{\"_\"} may replace "
        "\\code{\"-\"}. The basis set and \\code{xc} of the object are set from it, so "
        "\\code{mol} must use the default basis (STO-3G) or a basis of a 3c method; "
        "other names raise an error. Running the calculation needs the optional "
        "Python package pyscf-dispersion.",
        _ERR + f'''mk <- function() gto_M(atom = "H 0 0 0; H 0 0 0.74", spin = 0, verbose = 0)
a <- dft_{_t}3C(mk(), method = "r2scan-3c")
stopifnot(a$xc == "r2scan-3c", a$mol$basis == "def2mtzvpp", a$method3c == "r2scan-3c")
b <- dft_{_t}3C(mk(), method = "B97_3C")
stopifnot(b$mol$basis == "def2mtzvp", tolower(b$xc) %in% c("b97-3c", "b97_3c"))
stopifnot(is_err(dft_{_t}3C(mk(), method = "pbe-3c")))
stopifnot(is_err(dft_{_t}3C(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0), method = "b97-3c")))
if (!reticulate::py_module_available("basis_set_exchange"))
  stopifnot(is_err(dft_{_t}3C(mk(), method = "wb97x-3c")))
if (!reticulate::py_module_available("pyscf.dispersion"))
  stopifnot(is_err(dft_{_t}3C(mk(), method = "b97-3c")$kernel()))
''', basis="prose")

# ---------------------------------------------------------------- gradients / hessians
for _t, _scf in (("RHF", "scf_RHF"), ("UHF", "scf_UHF"), ("ROHF", "scf_ROHF"), ("GHF", "scf_GHF")):
    add(f"pyscf.grad.{_t}", "method",
        f"The {_t} object (e.g. from \\code{{\\link{{{_scf}}}}}) whose nuclear "
        "gradients are computed; it becomes \\code{$base} of the gradient object. "
        "If it has not been run yet, \\code{$kernel()} of the gradient object runs "
        "the SCF first.",
        _H2O + f'''mf <- {_scf}(mol)
g <- grad_{_t}(mf)
stopifnot(reticulate::py_id(g$base) == reticulate::py_id(mf), is.null(mf$mo_energy))
de <- g$kernel()
stopifnot(all(dim(de) == c(3, 3)), !is.null(mf$mo_energy), mf$converged)
stopifnot(max(abs(colSums(de))) < 1e-6)
''')
add("pyscf.grad.DHF", "scf_method",
    "The Dirac-Hartree-Fock object (e.g. from \\code{\\link{scf_DHF}}) whose "
    "nuclear gradients are computed; it becomes \\code{$base} of the gradient "
    "object, and if it has not been run yet, \\code{$kernel()} runs it first. "
    "Only \\code{scf_method$with_ssss = TRUE} (the full SSSS level of the "
    "small-component integrals) is supported; otherwise an error is raised.",
    _ERR + _H2 + '''mf <- scf_DHF(mol)
stopifnot(mf$with_ssss)
g <- grad_DHF(mf)
stopifnot(reticulate::py_id(g$base) == reticulate::py_id(mf), g$level == "SSSS")
de <- g$kernel()
stopifnot(all(dim(de) == c(2, 3)), !is.null(mf$mo_energy), abs(de[1, 3] + de[2, 3]) < 1e-6)
mf2 <- scf_DHF(mol); mf2$with_ssss <- FALSE
stopifnot(is_err(grad_DHF(mf2)))
''')
add("pyscf.grad.grad_nuc", "atmlst",
    "Integer vector of 0-based atom indices: only the rows of these atoms (in the "
    "given order) are returned. With \\code{NULL} all atoms are returned.",
    _H2O + '''a <- grad_grad_nuc(mol)
stopifnot(all(dim(a) == c(3, 3)))
b <- grad_grad_nuc(mol, atmlst = c(2L, 0L))
stopifnot(all(dim(b) == c(2, 3)), max(abs(b - a[c(3, 1), ])) == 0)
stopifnot(max(abs(grad_grad_nuc(mol, atmlst = 1L) - a[2, ])) == 0)
''')
for _t, _scf in (("RHF", "scf_RHF"), ("UHF", "scf_UHF")):
    add(f"pyscf.hessian.{_t}", "scf_method",
        f"The {_t} object (e.g. from \\code{{\\link{{{_scf}}}}}) whose nuclear "
        "Hessian is computed; it becomes \\code{$base} of the Hessian object. If it "
        "has not been run yet, \\code{$kernel()} of the Hessian object runs the SCF "
        "first.",
        _H2 + f'''mf <- {_scf}(mol)
h <- hessian_{_t}(mf)
stopifnot(reticulate::py_id(h$base) == reticulate::py_id(mf), is.null(mf$mo_energy))
hh <- h$kernel()
stopifnot(all(dim(hh) == c(2, 2, 3, 3)), !is.null(mf$mo_energy), mf$converged)
''')

# ---------------------------------------------------------------- localization
add("pyscf.lo.EdmistonRuedenberg", "mo_coeff",
    "Matrix of orbital coefficients (AOs in rows, one column per orbital) spanning "
    "the space to localize, e.g. the occupied columns of \\code{mf$mo_coeff}. The "
    "localized orbitals returned by \\code{$kernel()} are orthogonal rotations of "
    "these columns, so they span the same space.",
    _H2O + '''mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff[, 1:5]
er <- lo_ER(mol, C); L <- er$kernel()
stopifnot(all(dim(L) == c(7, 5)))
stopifnot(max(abs(C %*% t(C) - L %*% t(L))) < 1e-8)
U <- t(C) %*% mf$get_ovlp() %*% L
stopifnot(max(abs(t(U) %*% U - diag(5))) < 1e-8)
''')
_PMK = ("For a periodic \\code{Cell} (from \\code{\\link{pbc_M}}): the k-point "
        "(numeric vector of 3 Cartesian components, in 1/Bohr) at which the AO "
        "overlap matrix for the atomic populations is computed. For a molecule "
        "(\\code{Mole}) it is ignored.")
add("pyscf.lo.PipekMezey", "kpt",
    _PMK + " A k-point other than Gamma gives a complex overlap matrix, which needs "
    "complex orbitals and \\code{\\link{lo_PMComplex}}.",
    _ERR + _H2O + '''mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff[, 1:5]
q0 <- lo_PM(mol, C, pop_method = "mulliken")$atomic_pops(mol, C)
q1 <- lo_PM(mol, C, pop_method = "mulliken", kpt = c(0.5, 0, 0))$atomic_pops(mol, C)
stopifnot(identical(q0, q1))
cell <- pbc_M(atom = "H 0 0 0; H 0 0 0.74", basis = "gth-szv", pseudo = "gth-pade", a = diag(3) * 4, verbose = 0)
Cc <- diag(2)
p0 <- lo_PM(cell, Cc, pop_method = "mulliken")$atomic_pops(cell, Cc)
pz <- lo_PM(cell, Cc, pop_method = "mulliken", kpt = c(0, 0, 0))$atomic_pops(cell, Cc)
stopifnot(max(abs(p0 - pz)) < 1e-14)
stopifnot(is_err(lo_PM(cell, Cc, pop_method = "mulliken", kpt = c(0.5, 0, 0))$atomic_pops(cell, Cc)))
''')
add("pyscf.lo.PipekMezeyComplex", "kpt",
    _PMK,
    _H2O + '''mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff[, 1:5] + 0i
q0 <- lo_PMComplex(mol, C, pop_method = "mulliken")$atomic_pops(mol, C)
q1 <- lo_PMComplex(mol, C, pop_method = "mulliken", kpt = c(0.5, 0, 0))$atomic_pops(mol, C)
stopifnot(identical(q0, q1))
cell <- pbc_M(atom = "H 0 0 0; H 0 0 0.74", basis = "gth-szv", pseudo = "gth-pade", a = diag(3) * 4, verbose = 0)
Cz <- diag(2) + 0i
c0 <- lo_PMComplex(cell, Cz, pop_method = "mulliken")$atomic_pops(cell, Cz)
c1 <- lo_PMComplex(cell, Cz, pop_method = "mulliken", kpt = c(0.5, 0, 0))$atomic_pops(cell, Cz)
s <- reticulate::import("pyscf.lo.pipek")$get_ovlp(cell, c(0.5, 0, 0))
stopifnot(max(abs(c0 - c1)) > 1e-3, max(abs(s - reticulate::import("pyscf.lo.pipek")$get_ovlp(cell))) > 1e-6)
''')
add("pyscf.lo.orth_ao", "mf_or_mol",
    "A molecule (\\code{Mole}, e.g. from \\code{\\link{gto_M}}) or an SCF object "
    "(e.g. from \\code{\\link{scf_RHF}}), of which \\code{$mol} is used. An SCF "
    "object (run, with orbitals) is required for \\code{method = \"nao\"}.",
    _ERR + _H2O + '''mf <- scf_RHF(mol); mf$kernel()
a <- lo_orth_ao(mol); b <- lo_orth_ao(mf)
stopifnot(max(abs(a - b)) < 1e-12)
stopifnot(max(abs(lo_orth_ao(mol, method = "lowdin") - lo_orth_ao(mf, method = "lowdin"))) < 1e-12)
n <- lo_orth_ao(mf, method = "nao"); stopifnot(all(dim(n) == c(7, 7)))
stopifnot(is_err(lo_orth_ao(mol, method = "nao")))
''')
add("pyscf.lo.orth_ao", "s",
    "AO overlap matrix (the metric of the orthogonalization). With \\code{NULL} it "
    "is computed from the molecule (for a periodic \\code{Cell}, at the Gamma "
    "point). The columns of the result are orthonormal in this metric.",
    _H2O + '''S <- mol$intor("int1e_ovlp")
a <- lo_orth_ao(mol); b <- lo_orth_ao(mol, s = S)
stopifnot(max(abs(a - b)) < 1e-12, max(abs(t(a) %*% S %*% a - diag(7))) < 1e-10)
S2 <- S; S2[S2 != diag(diag(S2))] <- S2[S2 != diag(diag(S2))] * 0.5
c2 <- lo_orth_ao(mol, method = "lowdin", pre_orth_ao = NULL, s = S2)
stopifnot(max(abs(t(c2) %*% S2 %*% c2 - diag(7))) < 1e-10, max(abs(c2 - lo_orth_ao(mol, method = "lowdin", pre_orth_ao = NULL))) > 1e-3)
''')
_VL_TEST = _H2O + '''S <- mol$intor("int1e_ovlp")
set.seed(1); c0 <- matrix(rnorm(7 * 4), 7, 4)
r <- lo_vec_lowdin(c0, S)
stopifnot(all(dim(r) == c(7, 4)), max(abs(t(r) %*% S %*% r - diag(4))) < 1e-10)
M <- t(c0) %*% S %*% c0; e <- eigen(M, symmetric = TRUE)
X <- e$vectors %*% diag(1 / sqrt(e$values)) %*% t(e$vectors)
stopifnot(max(abs(r - c0 %*% X)) < 1e-10)
r1 <- lo_vec_lowdin(c0, 1)
stopifnot(max(abs(t(r1) %*% r1 - diag(4))) < 1e-10)
stopifnot(max(abs(r1 - lo_vec_lowdin(c0, diag(7)))) < 1e-10)
'''
add("pyscf.lo.vec_lowdin", "c",
    "Matrix whose columns are the vectors to orthonormalize. The result is c x with "
    "x = (t(c) s c)^(-1/2) (symmetric Lowdin orthogonalization in the metric "
    "\\code{s}), so its columns are orthonormal in that metric and span the same "
    "space as the columns of \\code{c}.", _VL_TEST, basis="prose")
add("pyscf.lo.vec_lowdin", "s",
    "Metric (overlap) matrix in which the columns of \\code{c} are orthonormalized, "
    "e.g. \\code{mol$intor(\"int1e_ovlp\")}; the number \\code{1} means the identity "
    "metric (ordinary orthonormality).", _VL_TEST, basis="prose")
_VS_TEST = _H2O + '''S <- mol$intor("int1e_ovlp")
set.seed(2); c0 <- matrix(rnorm(7 * 4), 7, 4)
r <- lo_vec_schmidt(c0, S)
stopifnot(all(dim(r) == c(7, 4)), max(abs(t(r) %*% S %*% r - diag(4))) < 1e-10)
for (k in 1:4) {
  pk <- qr.solve(c0[, 1:k, drop = FALSE], r[, k])
  stopifnot(max(abs(c0[, 1:k, drop = FALSE] %*% pk - r[, k])) < 1e-10)
}
r1 <- lo_vec_schmidt(c0, 1)
stopifnot(max(abs(t(r1) %*% r1 - diag(4))) < 1e-10)
stopifnot(max(abs(abs(r1) - abs(qr.Q(qr(c0))))) < 1e-10)
r2 <- lo_vec_schmidt(c0, diag(7))
stopifnot(max(abs(t(r2) %*% r2 - diag(4))) < 1e-10)
'''
add("pyscf.lo.vec_schmidt", "c",
    "Matrix whose columns are orthonormalized in order (Gram-Schmidt "
    "orthogonalization in the metric \\code{s}): column k of the result is a "
    "combination of the first k columns of \\code{c}.", _VS_TEST, basis="prose")
add("pyscf.lo.vec_schmidt", "s",
    "Metric (overlap) matrix in which the columns of \\code{c} are orthonormalized, "
    "e.g. \\code{mol$intor(\"int1e_ovlp\")}. If \\code{s} is not a matrix (e.g. the "
    "number \\code{1}), the identity metric is used (QR decomposition of \\code{c}, "
    "where the signs of the columns may differ).", _VS_TEST, basis="prose")

# ---------------------------------------------------------------- QM/MM
add("pyscf.qmmm.add_mm_charges_grad", "atoms_or_coords",
    "Positions of the MM point charges: a numeric matrix with one row (x, y, z) "
    "per charge, in the unit \\code{unit} (or \\code{mol$unit} if \\code{unit} is "
    "\\code{NULL}). They should be the MM charges of the QM/MM SCF calculation "
    "(e.g. from \\code{\\link{qmmm_mm_charge}}): they replace the MM charges of "
    "the SCF object \\code{scf_grad$base}, and the returned gradient object "
    "includes their effect on the QM atoms.",
    _H2O + '''xyz <- matrix(c(1, 1, 1), 1); q <- as.array(-0.3)
mfq <- qmmm_mm_charge(scf_RHF(mol), xyz, q); mfq$kernel()
g0 <- grad_RHF(mfq)$kernel()
gq <- qmmm_mm_charge_grad(grad_RHF(mfq), xyz, q); de <- gq$kernel()
gb <- qmmm_mm_charge_grad(grad_RHF(mfq), xyz / 0.52917721092, q, unit = "Bohr")$kernel()
stopifnot(max(abs(de - gb)) < 1e-8, max(abs(de - g0)) > 1e-3)
stopifnot(max(abs(mfq$mm_mol$atom_coords() - xyz / 0.52917721092)) < 1e-8)
mf0 <- scf_RHF(mol); mf0$kernel()
stopifnot(max(abs(de - grad_RHF(mf0)$kernel())) > 1e-3)
''')
add("pyscf.qmmm.qmmm_for_scf", "method",
    "The QM method to which the potential of the MM particles is added: an SCF "
    "(HF or DFT) object or a CASCI/CASSCF object; the corresponding QM/MM object "
    "is returned. If \\code{method} already is a QM/MM object, only its MM "
    "particles are replaced. Other objects raise an error.",
    _ERR + _H2O + '''mm <- qmmm_create_mm_mol(matrix(c(1, 1, 1), 1), as.array(-0.3))
mf0 <- scf_RHF(mol); e0 <- mf0$kernel()
q <- qmmm_qmmm_for_scf(scf_RHF(mol), mm)
e1 <- q$kernel(); stopifnot(abs(e1 - e0) > 1e-4, !is.null(q$mm_mol))
mm2 <- qmmm_create_mm_mol(matrix(c(2, 2, 2), 1), as.array(0.5))
q2 <- qmmm_qmmm_for_scf(q, mm2)
stopifnot(reticulate::py_id(q2) == reticulate::py_id(q), reticulate::py_id(q2$mm_mol) == reticulate::py_id(mm2))
cas <- qmmm_qmmm_for_scf(mcscf_CASCI(mf0, 2L, 2L), mm); stopifnot(!is.null(cas$kernel()))
stopifnot(is_err(qmmm_qmmm_for_scf(mol, mm)), is_err(qmmm_qmmm_for_scf(mp_MP2(mf0), mm)))
''', basis="prose")

# ---------------------------------------------------------------- SGX
add("pyscf.sgx.SGX", "auxbasis",
    "Auxiliary basis set (a name, or a basis specification as for "
    "\\code{mol$basis}) for the density-fitted Coulomb matrix J, which is used "
    "when \\code{$dfj} is \\code{TRUE}; the exchange matrix K is always "
    "evaluated seminumerically. With \\code{NULL} a default auxiliary basis for "
    "\\code{mol$basis} is chosen. Available as \\code{$auxbasis}.",
    _H2O + '''mf <- scf_RHF(mol); mf$kernel(); dm <- mf$make_rdm1()
s1 <- sgx_SGX(mol, auxbasis = "weigend"); s1$build()
s2 <- sgx_SGX(mol, auxbasis = "cc-pvdz-jkfit"); s2$build()
stopifnot(s1$auxbasis == "weigend")
jk1 <- s1$get_jk(dm); jk2 <- s2$get_jk(dm)
stopifnot(max(abs(jk1[[1]] - jk2[[1]])) > 1e-5, max(abs(jk1[[2]] - jk2[[2]])) < 1e-12)
stopifnot(s1$auxmol$nao != s2$auxmol$nao)
s3 <- sgx_SGX(mol, auxbasis = "weigend"); s3$dfj <- FALSE; s3$build()
s4 <- sgx_SGX(mol, auxbasis = "cc-pvdz-jkfit"); s4$dfj <- FALSE; s4$build()
stopifnot(max(abs(s3$get_jk(dm)[[1]] - s4$get_jk(dm)[[1]])) < 1e-12)
s0 <- sgx_SGX(mol); s0$build(); s0$get_jk(dm); stopifnot(!is.null(s0$auxmol))
''')

# ---------------------------------------------------------------- solvent models
# SMD energies need the SMD library libsolvent, which the PyPI wheel of PySCF
# 2.15.0 does not contain: build it with tools/build_libsolvent.py and set
# RPYSCF_LIBSOLVENT; the test loads it into pyscf.solvent.smd.libsolvent.
_SMD_DM_TEST = r'''lib <- Sys.getenv("RPYSCF_LIBSOLVENT")
if (!nzchar(lib) || !file.exists(lib))
  stop("this test needs the PySCF SMD library: set RPYSCF_LIBSOLVENT to a compiled libsolvent (see tools/build_libsolvent.py)")
smd <- reticulate::import("pyscf.solvent.smd")
if (is.null(smd$libsolvent))
  reticulate::py_set_attr(smd, "libsolvent", reticulate::import("numpy")$ctypeslib$load_library(basename(lib), dirname(lib)))
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf0 <- scf_RHF(mol); e_vac <- mf0$kernel(); dm0 <- mf0$make_rdm1()
water <- function() solvent_SMD(mol, "water")              # SMD object with the solvent set
a <- solvent_SMD(scf_RHF(mol), water()); ea <- a$kernel()
b <- solvent_SMD(scf_RHF(mol), water(), dm = dm0)
stopifnot(!isTRUE(a$with_solvent$frozen), isTRUE(b$with_solvent$frozen))
v_before <- b$with_solvent$v; eb <- b$kernel()
stopifnot(max(abs(v_before - b$with_solvent$v)) == 0)    # potential not updated in the SCF
stopifnot(abs(ea - e_vac) > 1e-4, abs(ea - e_vac) < 0.05, abs(eb - ea) > 1e-7, abs(eb - ea) < 0.01)   # solvent acts; frozen differs from responsive
c2 <- solvent_SMD(scf_RHF(mol), water(), dm = dm0 * 0.5); ec <- c2$kernel()
stopifnot(abs(ec - eb) > 1e-5)                            # result depends on the given dm
stopifnot(!isTRUE(solvent_SMD(mol, "water", dm = dm0)$frozen))     # Mole input: dm not used
'''


def _smd_dm(path, arg, text, test):
    add(path, arg, text, _SMD_DM_TEST)


_SOLV = {
    "ddCOSMO": ("solvent_DDCOSMO", "ddCOSMO", True),
    "ddPCM": ("solvent_DDPCM", "ddPCM", True),
    "PCM": ("solvent_PCM", "PCM", True),
    "SMD": ("solvent_SMD", "SMD", False),
}
for _p, (_f, _cls, _post) in _SOLV.items():
    _path = "pyscf.solvent." + _p
    if _post:
        _what = ("an SCF object (HF or DFT, e.g. from \\code{\\link{scf_RHF}}), a "
                 "CASCI/CASSCF object, a TDDFT object or a post-HF object (with "
                 "\\code{$_scf}), to which the solvent model is attached; the "
                 "solvated version of it is returned")
        _bad = 'stopifnot(!is.null(fn(mcscf_CASCI(mf0, 2L, 2L))$with_solvent))\n'
    else:
        _what = ("an SCF object (HF or DFT, e.g. from \\code{\\link{scf_RHF}}), to "
                 "which the solvent model is attached; the solvated SCF object is "
                 "returned. Other objects raise an error")
        _bad = 'stopifnot(is_err(fn(mcscf_CASCI(mf0, 2L, 2L))))\n'
    _pre = _ERR + _H2O + f'fn <- {_f}\nmf0 <- scf_RHF(mol); e0 <- mf0$kernel()\n'
    add(_path, "method_or_mol",
        "Either a molecule (\\code{Mole}, e.g. from \\code{\\link{gto_M}}), for which "
        f"a bare {_cls} solvent-model object is returned, or " + _what + ".",
        _pre + f'''s <- fn(mol)
stopifnot(grepl("{_cls}", class(s)[1], ignore.case = TRUE), is.null(s$e))
m <- fn(scf_RHF(mol))
stopifnot(!is.null(m$with_solvent), grepl("{_cls}", class(m$with_solvent)[1], ignore.case = TRUE))
''' + _bad)
    if _p == "SMD":
        _so = ("Solvent: a solvent name (character, e.g. \\code{\"water\"}, "
               "\\code{\"toluene\"}), for which a new SMD object with that solvent is "
               "created, or an existing SMD object (e.g. from \\code{solvent_SMD(mol)}) "
               "to attach. With \\code{NULL} a new SMD object without a solvent is "
               "created; set \\code{$with_solvent$solvent} before running. For a "
               "\\code{Mole} input only a name is used (other values are ignored).")
        _sot = _pre + '''s <- fn(mol, "toluene"); stopifnot(s$solvent == "toluene")
m <- fn(scf_RHF(mol), "toluene"); stopifnot(m$with_solvent$solvent == "toluene")
obj <- fn(mol, "water"); m2 <- fn(scf_RHF(mol), obj)
stopifnot(reticulate::py_id(m2$with_solvent) == reticulate::py_id(obj))
stopifnot(fn(scf_RHF(mol))$with_solvent$solvent == "")
stopifnot(fn(mol, fn(mol, "toluene"))$solvent == "")
'''
    else:
        _so = ("Solvent: a solvent name (character, e.g. \\code{\"water\"}, "
               f"\\code{{\"toluene\"}}), for which a new {_cls} object with the "
               "dielectric constant (\\code{$eps}) of that solvent is created, or an "
               f"existing {_cls} solvent object (e.g. from \\code{{{_f}(mol)}}) to "
               "attach. With \\code{NULL} a new object with the dielectric constant of "
               "water is created. For a \\code{Mole} input only a name is used (other "
               "values are ignored).")
        _sot = _pre + '''s <- fn(mol, "toluene"); stopifnot(abs(s$eps - 2.3741) < 1e-6)
m <- fn(scf_RHF(mol), "toluene"); stopifnot(abs(m$with_solvent$eps - 2.3741) < 1e-6)
obj <- fn(mol, "toluene"); m2 <- fn(scf_RHF(mol), obj)
stopifnot(reticulate::py_id(m2$with_solvent) == reticulate::py_id(obj))
w <- fn(scf_RHF(mol))$with_solvent$eps; stopifnot(abs(w - 78.3553) < 1e-4)
stopifnot(abs(fn(mol, fn(mol, "toluene"))$eps - 78.3553) < 1e-4)
'''
    add(_path, "solvent_obj", _so, _sot)
    _add_dm = add if _p != "SMD" else _smd_dm
    _add_dm(_path, "dm",
        "Density matrix in the AO basis (e.g. \\code{mf$make_rdm1()}) from which a "
        "frozen solvent potential is computed once: the solvent then does not "
        "respond to changes of the density during the calculation "
        "(\\code{$with_solvent$frozen} is \\code{TRUE}). Ignored for a "
        "\\code{Mole} input.",
        _pre + ('mk <- function(...) fn(scf_RHF(mol), "water", ...)\n' if _p == "SMD"
                 else 'mk <- function(...) fn(scf_RHF(mol), ...)\n') + '''a <- mk(); ea <- a$kernel(); stopifnot(!a$with_solvent$frozen)
b <- mk(dm = mf0$make_rdm1()); stopifnot(b$with_solvent$frozen)
eb <- b$kernel()
c2 <- mk(dm = mf0$make_rdm1() * 0.5); ec <- c2$kernel()
stopifnot(abs(ea - ec) > 1e-5, abs(eb - ec) > 1e-5)
s <- fn(mol, dm = mf0$make_rdm1()); stopifnot(!s$frozen)
''')

# Needs the optional Python package cppe (pip install cppe; 0.3.4 tested).
add("pyscf.solvent.PE", "dm",
    "Density matrix in the AO basis (e.g. \\code{mf$make_rdm1()}) from which a "
    "frozen polarizable-embedding potential is computed once: the environment "
    "then does not respond to changes of the density during the calculation. "
    "Not used for a \\code{Mole} input.",
    r'''if (!reticulate::py_module_available("cppe")) stop("this test needs the optional Python package cppe")
pot <- tempfile(fileext = ".pot")
writeLines(c("@COORDINATES", "3", "AA",
  "O   0.000  0.000  3.000  1", "H   0.757  0.000  3.587  2", "H  -0.757  0.000  3.587  3",
  "@MULTIPOLES", "ORDER 0", "3", "1 -0.67", "2 0.335", "3 0.335",
  "@POLARIZABILITIES", "ORDER 1 1", "3",
  "1 5.73 0 0 5.73 0 5.73", "2 2.30 0 0 2.30 0 2.30", "3 2.30 0 0 2.30 0 2.30",
  "EXCLISTS", "3 3", "1 2 3", "2 1 3", "3 1 2", "@END"), pot)
mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf0 <- scf_RHF(mol); e_vac <- mf0$kernel(); dm0 <- mf0$make_rdm1()
a <- solvent_PE(scf_RHF(mol), pot); ea <- a$kernel()
b <- solvent_PE(scf_RHF(mol), pot, dm = dm0)
stopifnot(!isTRUE(a$with_solvent$frozen), isTRUE(b$with_solvent$frozen))
v_before <- b$with_solvent$v; eb <- b$kernel()
stopifnot(max(abs(v_before - b$with_solvent$v)) == 0)    # potential not updated in the SCF
stopifnot(abs(ea - e_vac) > 1e-4, abs(eb - ea) > 1e-7)   # embedding acts; frozen differs from responsive
stopifnot(!isTRUE(solvent_PE(mol, pot, dm = dm0)$frozen)) # Mole input: dm not used
''')
