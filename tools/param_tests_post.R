#!/usr/bin/env Rscript
# Tests of curated RPySCF help texts (cc, ci, fci, mp, eph, gw, qmmm, tddft, tdscf objects).
# Generated from param_tests_post.py (TESTS). Run: Rscript param_tests_post.R
suppressPackageStartupMessages(library(RPySCF))
tests <- list(
  list(path = "pyscf.cc.BCCD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); mo0 <- mf$mo_coeff
b <- cc_BCCD(mf)
stopifnot(inherits(b, "pyscf.cc.ccsd.CCSD"))
e <- b$kernel()
ref <- cc_CCSD(scf_RHF(mol)$run()); ref$kernel()
stopifnot(is.numeric(e), length(e) == 1, abs(e - b$e_tot) < 1e-12, b$conv_tol == 1e-3,
          sqrt(sum(b$t1^2)) < 1e-5, max(abs(mf$mo_coeff - mo0)) > 1e-3,
          abs(e - ref$e_tot) < 1e-3, e < mf$e_tot)
)---"),
  list(path = "pyscf.cc.BCCD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(cc_BCCD(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(cc_BCCD(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
b1 <- cc_BCCD(mf, frozen = 1L); b1$kernel()
stopifnot(identical(dim(b1$t1), c(4L, 2L)), sqrt(sum(b1$t1^2)) < 1e-5)
)---"),
  list(path = "pyscf.cc.BCCD", key = "u", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
b0 <- cc_BCCD(scf_RHF(mol)$run()); e0 <- b0$kernel()
G <- diag(7); th <- 0.05; G[5, 5] <- G[6, 6] <- cos(th); G[5, 6] <- sin(th); G[6, 5] <- -sin(th)
b <- cc_BCCD(mf, u = G); e <- b$kernel()
stopifnot(sqrt(sum(b$t1^2)) < 1e-5, abs(e - e0) < 1e-6)
mu <- scf_UHF(mol); mu$kernel()
U <- array(0, c(2, 7, 7)); U[1, , ] <- G; U[2, , ] <- G
bu <- cc_BCCD(mu, u = U); eu <- bu$kernel()
stopifnot(sqrt(sum(bu$t1[[1]]^2) + sum(bu$t1[[2]]^2)) < 1e-5, abs(eu - e0) < 1e-6)
)---"),
  list(path = "pyscf.cc.BCCD", key = "conv_tol_normu", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
for (tol in c(1e-3, 1e-6)) {
  b <- cc_BCCD(scf_RHF(mol)$run(), conv_tol_normu = tol); b$kernel()
  stopifnot(sqrt(sum(b$t1^2)) < tol)
}
)---"),
  list(path = "pyscf.cc.BCCD", key = "max_cycle", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
b1 <- cc_BCCD(scf_RHF(mol)$run(), max_cycle = 1L, diis = FALSE); b1$kernel()
b20 <- cc_BCCD(scf_RHF(mol)$run(), diis = FALSE); b20$kernel()
stopifnot(sqrt(sum(b1$t1^2)) > 1e-5, sqrt(sum(b20$t1^2)) < 1e-5)
)---"),
  list(path = "pyscf.cc.BCCD", key = "diis", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
bt <- cc_BCCD(scf_RHF(mol)$run(), diis = TRUE); et <- bt$kernel()
bf <- cc_BCCD(scf_RHF(mol)$run(), diis = FALSE); ef <- bf$kernel()
stopifnot(sqrt(sum(bt$t1^2)) < 1e-5, sqrt(sum(bf$t1^2)) < 1e-5, abs(et - ef) < 1e-6)
)---"),
  list(path = "pyscf.cc.BCCD", key = "canonicalization", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
offd <- function(canon) {
  mf <- scf_RHF(mol); mf$kernel()
  b <- cc_BCCD(mf, canonicalization = canon); b$kernel()
  C <- b$mo_coeff; F <- t(C) %*% mf$get_fock(dm = mf$make_rdm1(C, mf$mo_occ)) %*% C
  foo <- F[1:5, 1:5]; fvv <- F[6:7, 6:7]
  c(max(abs(foo[upper.tri(foo)])), abs(fvv[1, 2]))
}
stopifnot(max(offd(TRUE)) < 1e-6, max(offd(FALSE)) > 1e-4)
)---"),
  list(path = "pyscf.cc.CCSDT", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- cc_CCSDT(mf); stopifnot(inherits(x, "pyscf.cc.rccsdt.RCCSDT"))
xu <- cc_CCSDT(scf_UHF(oh)$run()); stopifnot(inherits(xu, "pyscf.cc.uccsdt.UCCSDT"))
xr <- cc_CCSDT(scf_ROHF(oh)$run())
stopifnot(inherits(xr, "pyscf.cc.uccsdt.UCCSDT"), inherits(xr$`_scf`, "pyscf.scf.uhf.UHF"))
stopifnot(is_err(cc_CCSDT(scf_GHF(mol)$run())))
x$kernel(); c2 <- cc_CCSD(mf); c2$kernel()
stopifnot(x$e_corr < c2$e_corr)
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); a <- cc_CCSDT(m2); a$kernel(); b <- cc_CCSD(m2); b$kernel()
stopifnot(abs(a$e_corr - b$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.cc.CCSDT", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(cc_CCSDT(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(cc_CCSDT(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
)---"),
  list(path = "pyscf.cc.CCSDT", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(nrow(C) == mol$nao)
C2 <- C[, c(1, 2, 3, 5, 4, 6, 7)]
x <- cc_CCSDT(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- cc_CCSDT(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_RHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- cc_CCSDT(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L, mol$nao, 7L)))
C2 <- C; C2[2, , ] <- C[2, , c(1, 2, 3, 5, 4, 6, 7)]
x <- cc_CCSDT(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- cc_CCSDT(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_UHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- cc_CCSDT(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.cc.CCSDT", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
occ <- c(2, 2, 2, 2, 0, 2, 0)
x <- cc_CCSDT(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- cc_CCSDT(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
occ <- rbind(c(1, 1, 1, 1, 1, 0, 0), c(1, 1, 1, 1, 0, 1, 0))
x <- cc_CCSDT(mf, mo_occ = occ); stopifnot(identical(dim(x$mo_occ), c(2L, 7L)), max(abs(x$mo_occ - occ)) == 0)
y <- cc_CCSDT(mf); stopifnot(max(abs(y$mo_occ - mf$mo_occ)) == 0)
)---"),
  list(path = "pyscf.cc.CCSDT", key = "compact_tamps", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
a <- cc_CCSDT(mf, compact_tamps = TRUE); a$kernel()
b <- cc_CCSDT(mf, compact_tamps = FALSE); b$kernel()
stopifnot(inherits(a, "pyscf.cc.rccsdt.RCCSDT"), inherits(b, "pyscf.cc.rccsdt_highm.RCCSDT"))
# nocc = 5: number of i <= j <= k combinations is choose(7, 3) = 35
stopifnot(identical(dim(a$tamps[[3]]), c(35L, 2L, 2L, 2L)),
          identical(dim(b$tamps[[3]]), c(5L, 5L, 5L, 2L, 2L, 2L)),
          abs(a$e_corr - b$e_corr) < 1e-8)
)---"),
  list(path = "pyscf.cc.CCSDTQ", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- cc_CCSDTQ(mf, frozen = 1L); stopifnot(inherits(x, "pyscf.cc.rccsdtq.RCCSDTQ"))
stopifnot(is_err(cc_CCSDTQ(scf_UHF(oh)$run())), is_err(cc_CCSDTQ(scf_ROHF(oh)$run())),
          is_err(cc_CCSDTQ(scf_GHF(mol)$run())))
x$kernel(); y <- cc_CCSDT(mf, frozen = 1L); y$kernel()
stopifnot(is.numeric(x$e_corr), x$e_corr < 0, abs(x$e_corr - y$e_corr) < 1e-3)
)---"),
  list(path = "pyscf.cc.CCSDTQ", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(cc_CCSDTQ(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
)---"),
  list(path = "pyscf.cc.CCSDTQ", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(nrow(C) == mol$nao)
C2 <- C[, c(1, 2, 3, 5, 4, 6, 7)]
x <- cc_CCSDTQ(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- cc_CCSDTQ(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_RHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- cc_CCSDTQ(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.cc.CCSDTQ", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
occ <- c(2, 2, 2, 2, 0, 2, 0)
x <- cc_CCSDTQ(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- cc_CCSDTQ(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.cc.CCSDTQ", key = "compact_tamps", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
a <- cc_CCSDTQ(mf, frozen = 1L, compact_tamps = TRUE); a$kernel()
b <- cc_CCSDTQ(mf, frozen = 1L, compact_tamps = FALSE); b$kernel()
stopifnot(inherits(a, "pyscf.cc.rccsdtq.RCCSDTQ"), inherits(b, "pyscf.cc.rccsdtq_highm.RCCSDTQ"))
# nocc = 4: number of i <= j <= k <= l combinations is choose(7, 4) = 35
stopifnot(identical(dim(a$tamps[[4]]), c(35L, 2L, 2L, 2L, 2L)),
          identical(dim(b$tamps[[4]]), c(4L, 4L, 4L, 4L, 2L, 2L, 2L, 2L)),
          abs(a$e_corr - b$e_corr) < 1e-8)
)---"),
  list(path = "pyscf.cc.GCCSD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- cc_GCCSD(mf); stopifnot(inherits(x, "pyscf.cc.gccsd.GCCSD"), inherits(x$`_scf`, "pyscf.scf.ghf.GHF"))
g <- cc_GCCSD(scf_GHF(mol)$run()); stopifnot(inherits(g, "pyscf.cc.gccsd.GCCSD"))
stopifnot(is_err(cc_GCCSD(scf_RHF(mol)$density_fit()$run())))
x$kernel(); r <- cc_CCSD(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.cc.GCCSD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(cc_GCCSD(mf, frozen = fr)$get_frozen_mask())
stopifnot(length(m(NULL)) == 14, all(m(NULL)),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, 12))),
          identical(m(c(0L, 1L, 13L)), c(FALSE, FALSE, rep(TRUE, 11), FALSE)))
)---"),
  list(path = "pyscf.cc.GCCSD", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L * mol$nao, 14L)))
C2 <- C[, c(1:9, 11, 10, 12:14)]
x <- cc_GCCSD(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- cc_GCCSD(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_GHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- cc_GCCSD(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.cc.GCCSD", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel()
occ <- c(rep(1, 9), 0, 1, 0, 0, 0)
x <- cc_GCCSD(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- cc_GCCSD(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.ci.GCISD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- ci_GCISD(mf); stopifnot(inherits(x, "pyscf.ci.gcisd.GCISD"), inherits(x$`_scf`, "pyscf.scf.ghf.GHF"))
g <- ci_GCISD(scf_GHF(mol)$run()); stopifnot(inherits(g, "pyscf.ci.gcisd.GCISD"))
stopifnot(is_err(ci_GCISD(scf_RHF(mol)$density_fit()$run())))
x$kernel(); r <- ci_CISD(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.ci.GCISD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(ci_GCISD(mf, frozen = fr)$get_frozen_mask())
stopifnot(length(m(NULL)) == 14, all(m(NULL)),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, 12))),
          identical(m(c(0L, 1L, 13L)), c(FALSE, FALSE, rep(TRUE, 11), FALSE)))
)---"),
  list(path = "pyscf.ci.GCISD", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L * mol$nao, 14L)))
C2 <- C[, c(1:9, 11, 10, 12:14)]
x <- ci_GCISD(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- ci_GCISD(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_GHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- ci_GCISD(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.ci.GCISD", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel()
occ <- c(rep(1, 9), 0, 1, 0, 0, 0)
x <- ci_GCISD(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- ci_GCISD(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.mp.GMP2", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- mp_GMP2(mf); stopifnot(inherits(x, "pyscf.mp.gmp2.GMP2"), inherits(x$`_scf`, "pyscf.scf.ghf.GHF"))
g <- mp_GMP2(scf_GHF(mol)$run()); stopifnot(inherits(g, "pyscf.mp.gmp2.GMP2"))
d <- mp_GMP2(scf_RHF(mol)$density_fit()$run()); stopifnot(inherits(d, "pyscf.mp.dfgmp2.DFGMP2"))
x$kernel(); r <- mp_MP2(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.mp.GMP2", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(mp_GMP2(mf, frozen = fr)$get_frozen_mask())
stopifnot(length(m(NULL)) == 14, all(m(NULL)),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, 12))),
          identical(m(c(0L, 1L, 13L)), c(FALSE, FALSE, rep(TRUE, 11), FALSE)))
)---"),
  list(path = "pyscf.mp.GMP2", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L * mol$nao, 14L)))
C2 <- C[, c(1:9, 11, 10, 12:14)]
x <- mp_GMP2(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- mp_GMP2(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_GHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- mp_GMP2(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.mp.GMP2", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol); mf$kernel()
occ <- c(rep(1, 9), 0, 1, 0, 0, 0)
x <- mp_GMP2(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- mp_GMP2(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.cc.UCCSD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
x <- cc_UCCSD(mf); stopifnot(inherits(x, "pyscf.cc.uccsd.UCCSD"), inherits(x$`_scf`, "pyscf.scf.uhf.UHF"))
u <- cc_UCCSD(scf_UHF(mol)$run()); stopifnot(inherits(u, "pyscf.cc.uccsd.UCCSD"))
d <- cc_UCCSD(scf_RHF(mol)$density_fit()$run()); stopifnot(inherits(d, "pyscf.cc.dfuccsd.UCCSD"))
x$kernel(); r <- cc_CCSD(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.cc.UCCSD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(cc_UCCSD(mf, frozen = fr)$get_frozen_mask())
a <- m(1L); stopifnot(identical(a[[1]], c(FALSE, rep(TRUE, 6))), identical(a[[2]], a[[1]]))
b <- m(c(0L, 6L)); stopifnot(identical(b[[1]], c(FALSE, rep(TRUE, 5), FALSE)), identical(b[[2]], b[[1]]))
d <- m(list(c(0L, 1L), c(0L, 6L)))
stopifnot(identical(d[[1]], c(FALSE, FALSE, rep(TRUE, 5))), identical(d[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
z <- m(NULL); stopifnot(all(z[[1]]), all(z[[2]]))
)---"),
  list(path = "pyscf.cc.UCCSD", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L, mol$nao, 7L)))
C2 <- C; C2[2, , ] <- C[2, , c(1, 2, 3, 5, 4, 6, 7)]
x <- cc_UCCSD(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- cc_UCCSD(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_UHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- cc_UCCSD(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.cc.UCCSD", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
occ <- rbind(c(1, 1, 1, 1, 1, 0, 0), c(1, 1, 1, 1, 0, 1, 0))
x <- cc_UCCSD(mf, mo_occ = occ); stopifnot(identical(dim(x$mo_occ), c(2L, 7L)), max(abs(x$mo_occ - occ)) == 0)
y <- cc_UCCSD(mf); stopifnot(max(abs(y$mo_occ - mf$mo_occ)) == 0)
)---"),
  list(path = "pyscf.ci.UCISD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
x <- ci_UCISD(mf); stopifnot(inherits(x, "pyscf.ci.ucisd.UCISD"), inherits(x$`_scf`, "pyscf.scf.uhf.UHF"))
u <- ci_UCISD(scf_UHF(mol)$run()); stopifnot(inherits(u, "pyscf.ci.ucisd.UCISD"))
f <- tempfile()
md <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 3, output = f)
d <- ci_UCISD(scf_RHF(md)$density_fit()$run()); md$stdout$flush()
stopifnot(inherits(d, "pyscf.ci.ucisd.UCISD"), !inherits(d, "pyscf.df.df_jk._DFHF"),
          any(grepl("DF-UCISD", readLines(f))))
x$kernel(); r <- ci_CISD(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.ci.UCISD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(ci_UCISD(mf, frozen = fr)$get_frozen_mask())
a <- m(1L); stopifnot(identical(a[[1]], c(FALSE, rep(TRUE, 6))), identical(a[[2]], a[[1]]))
b <- m(c(0L, 6L)); stopifnot(identical(b[[1]], c(FALSE, rep(TRUE, 5), FALSE)), identical(b[[2]], b[[1]]))
d <- m(list(c(0L, 1L), c(0L, 6L)))
stopifnot(identical(d[[1]], c(FALSE, FALSE, rep(TRUE, 5))), identical(d[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
z <- m(NULL); stopifnot(all(z[[1]]), all(z[[2]]))
)---"),
  list(path = "pyscf.ci.UCISD", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L, mol$nao, 7L)))
C2 <- C; C2[2, , ] <- C[2, , c(1, 2, 3, 5, 4, 6, 7)]
x <- ci_UCISD(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- ci_UCISD(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_UHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- ci_UCISD(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.ci.UCISD", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
occ <- rbind(c(1, 1, 1, 1, 1, 0, 0), c(1, 1, 1, 1, 0, 1, 0))
x <- ci_UCISD(mf, mo_occ = occ); stopifnot(identical(dim(x$mo_occ), c(2L, 7L)), max(abs(x$mo_occ - occ)) == 0)
y <- ci_UCISD(mf); stopifnot(max(abs(y$mo_occ - mf$mo_occ)) == 0)
)---"),
  list(path = "pyscf.mp.UMP2", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
x <- mp_UMP2(mf); stopifnot(inherits(x, "pyscf.mp.ump2.UMP2"), inherits(x$`_scf`, "pyscf.scf.uhf.UHF"))
u <- mp_UMP2(scf_UHF(mol)$run()); stopifnot(inherits(u, "pyscf.mp.ump2.UMP2"))
d <- mp_UMP2(scf_RHF(mol)$density_fit()$run()); stopifnot(inherits(d, "pyscf.mp.dfump2.DFUMP2"))
x$kernel(); r <- mp_MP2(mf); r$kernel()
stopifnot(abs(x$e_corr - r$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.mp.UMP2", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(mp_UMP2(mf, frozen = fr)$get_frozen_mask())
a <- m(1L); stopifnot(identical(a[[1]], c(FALSE, rep(TRUE, 6))), identical(a[[2]], a[[1]]))
b <- m(c(0L, 6L)); stopifnot(identical(b[[1]], c(FALSE, rep(TRUE, 5), FALSE)), identical(b[[2]], b[[1]]))
d <- m(list(c(0L, 1L), c(0L, 6L)))
stopifnot(identical(d[[1]], c(FALSE, FALSE, rep(TRUE, 5))), identical(d[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
z <- m(NULL); stopifnot(all(z[[1]]), all(z[[2]]))
)---"),
  list(path = "pyscf.mp.UMP2", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L, mol$nao, 7L)))
C2 <- C; C2[2, , ] <- C[2, , c(1, 2, 3, 5, 4, 6, 7)]
x <- mp_UMP2(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- mp_UMP2(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_UHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- mp_UMP2(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.mp.UMP2", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
occ <- rbind(c(1, 1, 1, 1, 1, 0, 0), c(1, 1, 1, 1, 0, 1, 0))
x <- mp_UMP2(mf, mo_occ = occ); stopifnot(identical(dim(x$mo_occ), c(2L, 7L)), max(abs(x$mo_occ - occ)) == 0)
y <- mp_UMP2(mf); stopifnot(max(abs(y$mo_occ - mf$mo_occ)) == 0)
)---"),
  list(path = "pyscf.ci.RCISD", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
x <- ci_RCISD(mf); stopifnot(inherits(x, "pyscf.ci.cisd.RCISD"))
u <- ci_RCISD(scf_UHF(mol)$run()); stopifnot(inherits(u$`_scf`, "pyscf.scf.hf.RHF"), !inherits(u$`_scf`, "pyscf.scf.uhf.UHF"))
f <- tempfile()
md <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 3, output = f)
d <- ci_RCISD(scf_RHF(md)$density_fit()$run()); md$stdout$flush()
stopifnot(inherits(d, "pyscf.ci.cisd.RCISD"), any(grepl("DF-RCISD", readLines(f))))
e <- x$kernel(); stopifnot(is.numeric(x$e_corr), x$e_corr < 0)
)---"),
  list(path = "pyscf.ci.RCISD", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(ci_RCISD(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
)---"),
  list(path = "pyscf.ci.RCISD", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(nrow(C) == mol$nao)
C2 <- C[, c(1, 2, 3, 5, 4, 6, 7)]
x <- ci_RCISD(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- ci_RCISD(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_RHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- ci_RCISD(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.ci.RCISD", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
occ <- c(2, 2, 2, 2, 0, 2, 0)
x <- ci_RCISD(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- ci_RCISD(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.eph.EPH", key = "__description__", code = r"---(
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
m <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
stopifnot(inherits(eph_EPH(scf_RHF(m)$run()), "pyscf.eph.rhf.EPH"),
          inherits(eph_EPH(scf_UHF(m)$run()), "pyscf.eph.uhf.EPH"),
          inherits(eph_EPH(dft_RKS(m)$run()), "pyscf.eph.rks.EPH"),
          inherits(eph_EPH(dft_UKS(m)$run()), "pyscf.eph.uks.EPH"),
          inherits(eph_EPH(scf_ROHF(m)$run()), "pyscf.eph.rhf.EPH"),
          inherits(eph_EPH(dft_ROKS(m)$run()), "pyscf.eph.rhf.EPH"),
          is_err(eph_EPH(scf_GHF(m)$run())))
ep <- eph_EPH(scf_RHF(m)$run()); stopifnot(inherits(ep, "pyscf.hessian.rhf.Hessian"))
r <- ep$kernel()
stopifnot(is.list(r), length(r) == 2, dim(r[[1]])[1] == length(r[[2]]), identical(dim(r[[1]])[2:3], c(2L, 2L)))
e2 <- eph_EPH(scf_RHF(m)$run(), cutoff_frequency = 100, keep_imag_frequency = TRUE)
stopifnot(e2$cutoff_frequency == 100, isTRUE(e2$keep_imag_frequency), ep$cutoff_frequency == 80)
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "__description__", code = r"---(
np <- reticulate::np_array
f <- fci_make_diag_precond(c(1, 2, 3), NULL, NULL, NULL, level_shift = 0.5)
out <- f(np(c(1, 1, 1)), 1.5)        # denominators 0, 1, 2
stopifnot(max(abs(out - c(1e8, 1, 0.5))) < 1e-6)
out2 <- f(np(c(1, 1, 1)), 1.5 - 1e-9)   # denominator 1e-9 -> 1e-8
stopifnot(abs(out2[1] - 1e8) < 1)
g <- fci_make_diag_precond(c(1, 2, 3), "x", 42, list(), level_shift = 0.5)
stopifnot(max(abs(g(np(c(1, 1, 1)), 1.5) - out)) < 1e-12)
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "hdiag", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
stopifnot(length(hd) == 16, abs(min(hd) - m2$e_tot + m2$energy_nuc()) < 1e-8)
f <- fci_make_diag_precond(hd, NULL, NULL, NULL)
r <- seq(0.1, 1.6, by = 0.1); e <- -2
stopifnot(max(abs(f(np(r), e) - r / (hd - e))) < 1e-12)
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "pspaceig", code = r"---(
np <- reticulate::np_array
hd <- c(1, 2, 3, 4)
f0 <- fci_make_diag_precond(hd, NULL, NULL, NULL, level_shift = 0.1)
f1 <- fci_make_diag_precond(hd, c(5, 6), diag(2), c(0L, 3L), level_shift = 0.1)
f2 <- fci_make_diag_precond(hd, "a", "b", "c", level_shift = 0.1)
r <- np(c(1, -1, 2, 0.5))
stopifnot(identical(f0(r, 0.3), f1(r, 0.3)), identical(f0(r, 0.3), f2(r, 0.3)))
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "pspaceci", code = r"---(
np <- reticulate::np_array
hd <- c(1, 2, 3, 4)
f0 <- fci_make_diag_precond(hd, NULL, NULL, NULL, level_shift = 0.1)
f1 <- fci_make_diag_precond(hd, c(5, 6), diag(2), c(0L, 3L), level_shift = 0.1)
f2 <- fci_make_diag_precond(hd, "a", "b", "c", level_shift = 0.1)
r <- np(c(1, -1, 2, 0.5))
stopifnot(identical(f0(r, 0.3), f1(r, 0.3)), identical(f0(r, 0.3), f2(r, 0.3)))
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "addr", code = r"---(
np <- reticulate::np_array
hd <- c(1, 2, 3, 4)
f0 <- fci_make_diag_precond(hd, NULL, NULL, NULL, level_shift = 0.1)
f1 <- fci_make_diag_precond(hd, c(5, 6), diag(2), c(0L, 3L), level_shift = 0.1)
f2 <- fci_make_diag_precond(hd, "a", "b", "c", level_shift = 0.1)
r <- np(c(1, -1, 2, 0.5))
stopifnot(identical(f0(r, 0.3), f1(r, 0.3)), identical(f0(r, 0.3), f2(r, 0.3)))
)---"),
  list(path = "pyscf.fci.make_diag_precond", key = "level_shift", code = r"---(
np <- reticulate::np_array
hd <- c(1, 2, 3, 4); r <- c(1, -1, 2, 0.5); e <- 0.3
for (ls in c(0, 0.2, 1)) {
  f <- fci_make_diag_precond(hd, NULL, NULL, NULL, level_shift = ls)
  stopifnot(max(abs(f(np(r), e) - r / (hd - (e - ls)))) < 1e-12)
}
f0 <- fci_make_diag_precond(hd, NULL, NULL, NULL)
stopifnot(max(abs(f0(np(r), e) - r / (hd - e))) < 1e-12)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "__description__", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)), level_shift = 0.01)
out <- f(np(r), e0, np(x0))
stopifnot(max(abs(out - ref(r, e0, x0, 0.01))) < 1e-10)
# the final vector uses only the inverse diagonal (not the P-space inverse)
e1 <- sum((out - r / (hd - (e0 - 0.01))) / (-x0 / (hd - (e0 - 0.01)))) / 16
stopifnot(max(abs(out - (r - e1 * x0) / (hd - (e0 - 0.01)))) < 1e-10)
# cap at 1e8: a denominator of 1e-10 gives 1e8, not 1e10
hd2 <- hd; hd2[16] <- e0 + 1e-10
g <- fci_make_pspace_precond(hd2, np(w), V, np(as.integer(addr)))
o2 <- g(np(r), e0, np(x0)); hd <- hd2
stopifnot(max(abs(o2 - ref(r, e0, x0, 0))) < 1e-6 * max(abs(o2)), abs(o2[16]) < 1e9)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "hdiag", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
stopifnot(length(hd) == 16, max(abs(diag(h0) - hd[addr + 1])) < 1e-12)
f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)))
stopifnot(max(abs(f(np(r), e0, np(x0)) - ref(r, e0, x0, 0))) < 1e-10)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "pspaceig", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
stopifnot(identical(dim(h0), c(5L, 5L)), max(abs(h0 - t(h0))) < 1e-12)
f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)))
stopifnot(max(abs(f(np(r), e0, np(x0)) - ref(r, e0, x0, 0))) < 1e-10)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "pspaceci", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
stopifnot(max(abs(h0 %*% V - V %*% diag(w))) < 1e-10)
f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)))
stopifnot(max(abs(f(np(r), e0, np(x0)) - ref(r, e0, x0, 0))) < 1e-10)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "addr", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
stopifnot(length(addr) == 5, all(addr >= 0), all(addr < 16), max(abs(diag(h0) - hd[addr + 1])) < 1e-12,
          all(hd[addr + 1] <= sort(hd)[5]))
f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)))
stopifnot(max(abs(f(np(r), e0, np(x0)) - ref(r, e0, x0, 0))) < 1e-10)
)---"),
  list(path = "pyscf.fci.make_pspace_precond", key = "level_shift", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); C <- m2$mo_coeff
h1 <- t(C) %*% m2$get_hcore() %*% C; eri <- ao2mo_kernel(h2, C)
s <- fci_solver(); hd <- s$make_hdiag(h1, eri, 4L, c(1L, 1L))
ps <- s$pspace(h1, eri, 4L, c(1L, 1L), hd, np = 5L); addr <- ps[[1]]; h0 <- ps[[2]]
ev <- eigen(h0, symmetric = TRUE); w <- ev$values; V <- ev$vectors
np <- reticulate::np_array
ref <- function(r, e0, x0, ls) {
  hdi <- 1 / (hd - (e0 - ls)); hdi[abs(hdi) > 1e8] <- 1e8
  Minv <- V %*% diag(1 / (w - (e0 - ls))) %*% t(V)
  hx <- x0 * hdi; hx[addr + 1] <- Minv %*% x0[addr + 1]
  hr <- r * hdi; hr[addr + 1] <- Minv %*% r[addr + 1]
  e1 <- sum(x0 * hr) / sum(x0 * hx)
  (r - e1 * x0) * hdi
}
set.seed(1); r <- rnorm(16); x0 <- rnorm(16); e0 <- min(hd) - 0.05
for (ls in c(0, 0.01, 0.3)) {
  f <- fci_make_pspace_precond(hd, np(w), V, np(as.integer(addr)), level_shift = ls)
  stopifnot(max(abs(f(np(r), e0, np(x0)) - ref(r, e0, x0, ls))) < 1e-10)
}
)---"),
  list(path = "pyscf.fci.reorder_rdm", key = "__description__", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); fs <- fci_FCI(m2); r <- fs$kernel()
d <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = FALSE)
d1 <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = TRUE)
out <- fci_reorder_rdm(d[[1]], d[[2]])
stopifnot(is.list(out), length(out) == 2, max(abs(out[[1]] - d[[1]])) == 0,
          max(abs(out[[2]] - d1[[2]])) < 1e-12)
x <- d[[2]]; for (k in 1:4) x[, k, k, ] <- x[, k, k, ] - t(d[[1]])
x <- (x + aperm(x, c(3, 4, 1, 2))) / 2
stopifnot(max(abs(out[[2]] - x)) < 1e-12)
)---"),
  list(path = "pyscf.fci.reorder_rdm", key = "rdm1", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); fs <- fci_FCI(m2); r <- fs$kernel()
d <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = FALSE)
d1 <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = TRUE)
stopifnot(identical(dim(d[[1]]), c(4L, 4L)))
out <- fci_reorder_rdm(d[[1]], d[[2]]); stopifnot(identical(out[[1]], d[[1]]))
)---"),
  list(path = "pyscf.fci.reorder_rdm", key = "rdm2", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); fs <- fci_FCI(m2); r <- fs$kernel()
d <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = FALSE)
d1 <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = TRUE)
stopifnot(identical(dim(d[[2]]), c(4L, 4L, 4L, 4L)), max(abs(d[[2]] - d1[[2]])) > 1e-3)
out <- fci_reorder_rdm(d[[1]], d[[2]]); stopifnot(max(abs(out[[2]] - d1[[2]])) < 1e-12)
)---"),
  list(path = "pyscf.fci.reorder_rdm", key = "inplace", code = r"---(
h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
m2 <- scf_RHF(h2)$run(); fs <- fci_FCI(m2); r <- fs$kernel()
d <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = FALSE)
d1 <- fs$make_rdm12(r[[2]], 4L, c(1L, 1L), reorder = TRUE)
y <- d[[2]]; o1 <- fci_reorder_rdm(d[[1]], y, inplace = TRUE)
stopifnot(identical(y, d[[2]]))
x <- reticulate::np_array(d[[2]]); o2 <- fci_reorder_rdm(d[[1]], x, inplace = TRUE)
after <- reticulate::py_to_r(x)
stopifnot(max(abs(after - d[[2]])) > 1e-3, max(abs(after - o2[[2]])) > 1e-3)
z <- reticulate::np_array(d[[2]]); o3 <- fci_reorder_rdm(d[[1]], z, inplace = FALSE)
stopifnot(identical(reticulate::py_to_r(z), d[[2]]))
stopifnot(max(abs(o1[[2]] - o3[[2]])) < 1e-14, max(abs(o2[[2]] - o3[[2]])) < 1e-14)
)---"),
  list(path = "pyscf.fci.solver", key = "__description__", code = r"---(
ms <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mn <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
cl <- function(s) class(s)[1]
stopifnot(cl(fci_solver(ms)) == "pyscf.fci.direct_spin1_symm.FCISolver",
          cl(fci_solver(ms, singlet = TRUE)) == "pyscf.fci.direct_spin0_symm.FCISolver",
          cl(fci_solver(mn)) == "pyscf.fci.direct_spin1.FCISolver",
          cl(fci_solver(mn, singlet = TRUE)) == "pyscf.fci.direct_spin0.FCISolver",
          cl(fci_solver(ms, symm = FALSE)) == "pyscf.fci.direct_spin1.FCISolver",
          cl(fci_solver(mn, symm = TRUE)) == "pyscf.fci.direct_spin1_symm.FCISolver")
)---"),
  list(path = "pyscf.fci.solver", key = "singlet", code = r"---(
ms <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mn <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
cl <- function(s) class(s)[1]
stopifnot(cl(fci_solver(singlet = TRUE)) == "pyscf.fci.direct_spin0.FCISolver",
          cl(fci_solver(singlet = FALSE)) == "pyscf.fci.direct_spin1.FCISolver",
          cl(fci_solver(ms, singlet = TRUE)) == "pyscf.fci.direct_spin0_symm.FCISolver",
          cl(fci_solver(ms, singlet = FALSE)) == "pyscf.fci.direct_spin1_symm.FCISolver")
)---"),
  list(path = "pyscf.fci.solver", key = "symm", code = r"---(
ms <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", symmetry = TRUE, verbose = 0)
mn <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
cl <- function(s) class(s)[1]
stopifnot(cl(fci_solver(symm = TRUE)) == "pyscf.fci.direct_spin1_symm.FCISolver",
          cl(fci_solver(symm = TRUE, singlet = TRUE)) == "pyscf.fci.direct_spin0_symm.FCISolver",
          cl(fci_solver(ms)) == "pyscf.fci.direct_spin1_symm.FCISolver",
          cl(fci_solver(mn)) == "pyscf.fci.direct_spin1.FCISolver",
          cl(fci_solver()) == "pyscf.fci.direct_spin1.FCISolver",
          cl(fci_solver(ms, symm = FALSE)) == "pyscf.fci.direct_spin1.FCISolver")
)---"),
  list(path = "pyscf.gw.GW", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
k <- dft_RKS(mol); k$kernel(); u <- dft_UKS(mol); u$kernel()
r <- scf_RHF(mol); r$kernel(); uh <- scf_UHF(mol); uh$kernel()
stopifnot(inherits(gw_GW(k), "pyscf.gw.gw_ac.GWAC"), inherits(gw_GW(r), "pyscf.gw.gw_ac.GWAC"),
          inherits(gw_GW(k, "cd"), "pyscf.gw.gw_cd.GWCD"), inherits(gw_GW(k, "exact"), "pyscf.gw.gw_exact.GWExact"))
for (m in list(k, r)) for (fi in c("ac", "cd")) {
  g <- gw_GW(m, fi); invisible(g$kernel())
  stopifnot(length(g$mo_energy) == 7, abs(g$mo_energy[5] - m$mo_energy[5]) > 1e-3)
}
g <- gw_GW(k, "exact"); invisible(g$kernel()); stopifnot(abs(g$mo_energy[5] - k$mo_energy[5]) > 1e-3)
stopifnot(is_err(gw_GW(r, "exact")$kernel()))
stopifnot(is_err(gw_GW(scf_GHF(mol)$run())), is_err(gw_GW(u, "cd")), is_err(gw_GW(u, "exact")),
          is_err(gw_GW(uh, "cd")), is_err(gw_GW(uh, "exact")))
gu <- gw_GW(u); stopifnot(identical(class(gu)[1], "pyscf.gw.gw_ac.GWAC"), is_err(gu$kernel()))
stopifnot(is_err(gw_GW(uh)$kernel()))
)---"),
  list(path = "pyscf.gw.GW", key = "freq_int", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
k <- dft_RKS(mol); k$kernel()
stopifnot(inherits(gw_GW(k, freq_int = "AC"), "pyscf.gw.gw_ac.GWAC"),
          inherits(gw_GW(k, freq_int = "Cd"), "pyscf.gw.gw_cd.GWCD"),
          inherits(gw_GW(k, freq_int = "EXACT"), "pyscf.gw.gw_exact.GWExact"),
          inherits(gw_GW(k), "pyscf.gw.gw_ac.GWAC"), is_err(gw_GW(k, freq_int = "xyz")))
)---"),
  list(path = "pyscf.gw.GW", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
k <- dft_RKS(mol); k$kernel()
m <- function(fr, fi = "ac") as.vector(gw_GW(k, freq_int = fi, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, 6))), identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, 5), FALSE)),
          all(m(NULL)))
g <- gw_GW(k, frozen = 1L); invisible(g$kernel()); g0 <- gw_GW(k); invisible(g0$kernel())
stopifnot(abs(g$mo_energy[5] - g0$mo_energy[5]) > 1e-6, abs(g$mo_energy[5] - k$mo_energy[5]) > 1e-3)
stopifnot(is_err(gw_GW(k, "cd", frozen = 1L)$kernel()), is_err(gw_GW(k, "exact", frozen = 1L)$kernel()))
)---"),
  list(path = "pyscf.gw.GW", key = "tdmf", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
k <- dft_RKS(mol); k$kernel()
g <- gw_GW(k, freq_int = "exact"); invisible(g$kernel())
td <- reticulate::py_get_attr(g, "_tdscf")
stopifnot(inherits(td, "pyscf.tdscf.rks.dRPA"), td$nstates == 5 * 2, length(td$e) == 10)
td2 <- tdscf_dRPA(k); td2$nstates <- 10L; invisible(td2$kernel())
g2 <- gw_GW(k, freq_int = "exact", tdmf = td2); invisible(g2$kernel())
stopifnot(max(abs(g2$mo_energy - g$mo_energy)) < 1e-6)
td3 <- tdscf_dRPA(k); td3$nstates <- 4L; invisible(td3$kernel())
g3 <- gw_GW(k, freq_int = "exact", tdmf = td3); invisible(g3$kernel())
stopifnot(max(abs(g3$mo_energy - g$mo_energy)) > 1e-6)
)---"),
  list(path = "pyscf.mp.MP2", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
r <- mp_MP2(scf_RHF(mol)$run()); u <- mp_MP2(scf_UHF(mol)$run()); g <- mp_MP2(scf_GHF(mol)$run())
stopifnot(inherits(r, "pyscf.mp.mp2.RMP2"), inherits(u, "pyscf.mp.ump2.UMP2"), inherits(g, "pyscf.mp.gmp2.GMP2"))
r$kernel(); u$kernel(); g$kernel()
stopifnot(r$e_corr < 0, abs(r$e_corr - u$e_corr) < 1e-6, abs(r$e_corr - g$e_corr) < 1e-6)
)---"),
  list(path = "pyscf.mp.MP2", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(mp_MP2(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(mp_MP2(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
a <- mp_MP2(mf, frozen = 1L); a$kernel(); b <- mp_MP2(mf); b$kernel()
stopifnot(a$e_corr > b$e_corr)
)---"),
  list(path = "pyscf.mp.MP2", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(nrow(C) == mol$nao)
C2 <- C[, c(1, 2, 3, 5, 4, 6, 7)]
x <- mp_MP2(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- mp_MP2(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_RHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- mp_MP2(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(identical(dim(C), c(2L, mol$nao, 7L)))
C2 <- C; C2[2, , ] <- C[2, , c(1, 2, 3, 5, 4, 6, 7)]
x <- mp_MP2(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- mp_MP2(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_UHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- mp_MP2(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.mp.MP2", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
occ <- c(2, 2, 2, 2, 0, 2, 0)
x <- mp_MP2(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- mp_MP2(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_UHF(mol); mf$kernel()
occ <- rbind(c(1, 1, 1, 1, 1, 0, 0), c(1, 1, 1, 1, 0, 1, 0))
x <- mp_MP2(mf, mo_occ = occ); stopifnot(identical(dim(x$mo_occ), c(2L, 7L)), max(abs(x$mo_occ - occ)) == 0)
y <- mp_MP2(mf); stopifnot(max(abs(y$mo_occ - mf$mo_occ)) == 0)
)---"),
  list(path = "pyscf.mp.RMP2", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
mf <- scf_RHF(mol); mf$kernel()
x <- mp_RMP2(mf); stopifnot(inherits(x, "pyscf.mp.mp2.RMP2"))
stopifnot(inherits(mp_RMP2(scf_RHF(mol)$density_fit()$run()), "pyscf.mp.dfmp2.DFRMP2"),
          inherits(mp_RMP2(dft_RKS(mol)$run()), "pyscf.mp.mp2.RMP2"),
          is_err(mp_RMP2(scf_UHF(mol)$run())), is_err(mp_RMP2(scf_GHF(mol)$run())))
ro <- scf_ROHF(oh); ro$kernel()
stopifnot(inherits(mp_RMP2(ro), "pyscf.mp.romp2.ROMP2"),
          inherits(mp_RMP2(ro, mo_coeff = ro$mo_coeff), "pyscf.mp.ump2.UMP2"),
          inherits(mp_RMP2(ro, mo_occ = ro$mo_occ), "pyscf.mp.ump2.UMP2"))
x$kernel(); stopifnot(is.numeric(x$e_corr), x$e_corr < 0)
)---"),
  list(path = "pyscf.mp.RMP2", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(mp_RMP2(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
)---"),
  list(path = "pyscf.mp.RMP2", key = "mo_coeff", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); C <- mf$mo_coeff
stopifnot(nrow(C) == mol$nao)
C2 <- C[, c(1, 2, 3, 5, 4, 6, 7)]
x <- mp_RMP2(mf, mo_coeff = C2); stopifnot(max(abs(x$mo_coeff - C2)) < 1e-14)
y <- mp_RMP2(mf); stopifnot(max(abs(y$mo_coeff - C)) < 1e-14)
mf2 <- scf_RHF(mol); stopifnot(is.null(mf2$mo_coeff))
z <- mp_RMP2(mf2); stopifnot(!is.null(mf2$mo_coeff), max(abs(z$mo_coeff - mf2$mo_coeff)) < 1e-14)
)---"),
  list(path = "pyscf.mp.RMP2", key = "mo_occ", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
occ <- c(2, 2, 2, 2, 0, 2, 0)
x <- mp_RMP2(mf, mo_occ = occ); stopifnot(identical(as.numeric(x$mo_occ), occ))
y <- mp_RMP2(mf); stopifnot(identical(as.numeric(y$mo_occ), as.numeric(mf$mo_occ)))
)---"),
  list(path = "pyscf.qmmm.QMMM", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
q <- qmmm_QMMM(); bi <- reticulate::import_builtins()
extra <- setdiff(bi$dir(q), bi$dir(bi$object()))
stopifnot(all(extra %in% c("__dict__", "__module__", "__name_mixin__", "__weakref__")))
stopifnot(inherits(qmmm_mm_charge(scf_RHF(mol), crd, chg), "pyscf.qmmm.itrf.QMMM"),
          inherits(qmmm_qmmm_for_scf(scf_RHF(mol), mm), "pyscf.qmmm.itrf.QMMM"),
          !inherits(mf, "pyscf.qmmm.itrf.QMMM"))
)---"),
  list(path = "pyscf.qmmm.QMMMGrad", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
q <- qmmm_mm_charge(scf_RHF(mol), crd, chg); q$kernel()
g <- q$nuc_grad_method(); stopifnot(inherits(g, "pyscf.qmmm.itrf.QMMMGrad"))
gm <- g$grad_hcore_mm(q$make_rdm1()); stopifnot(identical(dim(gm), c(2L, 3L)))
g0 <- mf$nuc_grad_method(); stopifnot(max(abs(g$get_hcore() - g0$get_hcore())) > 1e-4)
stopifnot(inherits(qmmm_qmmm_grad_for_scf(q$nuc_grad_method()), "pyscf.qmmm.itrf.QMMMGrad"),
          inherits(qmmm_mm_charge_grad(q$nuc_grad_method(), crd, chg), "pyscf.qmmm.itrf.QMMMGrad"))
b <- qmmm_QMMMGrad(g0)
stopifnot(identical(class(b)[1], "pyscf.qmmm.itrf.QMMMGrad"), !reticulate::py_has_attr(b, "kernel"),
          b$mol$natm == 3)
)---"),
  list(path = "pyscf.qmmm.QMMMGrad", key = "scf_grad", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
g0 <- mf$nuc_grad_method(); b <- qmmm_QMMMGrad(g0)
stopifnot(b$mol$natm == g0$mol$natm, inherits(b$base, "pyscf.scf.hf.RHF"),
          is_err(b$grad_hcore_mm(mf$make_rdm1())))
q <- qmmm_mm_charge(scf_RHF(mol), crd, chg); q$kernel()
b2 <- qmmm_QMMMGrad(q$nuc_grad_method())
stopifnot(identical(dim(b2$grad_hcore_mm(q$make_rdm1())), c(2L, 3L)))
)---"),
  list(path = "pyscf.qmmm.QMMMPostSCF", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
mc <- mcscf_CASCI(mf, 2L, 2L); p <- qmmm_QMMMPostSCF(mc, mm)
stopifnot(inherits(p, "pyscf.qmmm.itrf.QMMMPostSCF"), p$ncas == 2,
          inherits(p$`_scf`, "pyscf.qmmm.itrf.QMMMSCF"), isTRUE(p$`_scf`$converged),
          abs(p$`_scf`$e_tot - mf$e_tot) > 1e-4,
          max(abs(p$mo_coeff - p$`_scf`$mo_coeff)) == 0, max(abs(p$mo_energy - p$`_scf`$mo_energy)) == 0)
x <- qmmm_qmmm_for_scf(mcscf_CASCI(mf, 2L, 2L), mm)
stopifnot(inherits(x, "pyscf.qmmm.itrf.QMMMPostSCF"), inherits(x, "pyscf.mcscf.casci.CASCI"))
e <- x$kernel(); stopifnot(is.numeric(e[[1]]))
)---"),
  list(path = "pyscf.qmmm.QMMMPostSCF", key = "method", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
mc <- mcscf_CASCI(mf, 2L, 2L); mc$fcisolver$conv_tol <- 1e-11
p <- qmmm_QMMMPostSCF(mc, mm)
stopifnot(p$ncas == 2, identical(p$nelecas, mc$nelecas), p$fcisolver$conv_tol == 1e-11,
          reticulate::py_has_attr(mc, "_scf"))
)---"),
  list(path = "pyscf.qmmm.QMMMPostSCF", key = "mm_mol", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
p <- qmmm_QMMMPostSCF(mcscf_CASCI(mf, 2L, 2L), mm)
stopifnot(p$`_scf`$mm_mol$natm == 2, max(abs(p$`_scf`$mm_mol$atom_charges() - chg)) < 1e-12)
stopifnot(is_err(qmmm_QMMMPostSCF(mcscf_CASCI(mf, 2L, 2L))))
)---"),
  list(path = "pyscf.qmmm.QMMMSCF", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
q <- qmmm_mm_charge(scf_RHF(mol), crd, chg); q$kernel()
stopifnot(inherits(q, "pyscf.qmmm.itrf.QMMMSCF"), abs(q$energy_nuc() - mf$energy_nuc()) > 1e-4,
          max(abs(q$get_hcore() - mf$get_hcore())) > 1e-4, q$mm_mol$charge_model == "point")
qg <- qmmm_mm_charge(scf_RHF(mol), crd, chg, radii = c(1, 1)); qg$kernel()
stopifnot(qg$mm_mol$charge_model == "gaussian", abs(qg$e_tot - q$e_tot) > 1e-6)
s <- qmmm_QMMMSCF(mf, mm)
stopifnot(identical(class(s)[1], "pyscf.qmmm.itrf.QMMMSCF"), s$mm_mol$natm == 2, s$mol$natm == 3)
stopifnot(inherits(qmmm_qmmm_for_scf(scf_RHF(mol), mm), "pyscf.qmmm.itrf.QMMMSCF"))
)---"),
  list(path = "pyscf.qmmm.QMMMSCF", key = "method", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
s <- qmmm_QMMMSCF(mf, mm)
stopifnot(s$mol$natm == 3, max(abs(s$mo_energy - mf$mo_energy)) == 0, abs(s$e_tot - mf$e_tot) == 0)
)---"),
  list(path = "pyscf.qmmm.QMMMSCF", key = "mm_mol", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel()
crd <- matrix(c(0, 0, 3, 0, 3, 0), ncol = 3, byrow = TRUE); chg <- c(0.5, -0.5)
mm <- qmmm_create_mm_mol(crd, chg)
s <- qmmm_QMMMSCF(mf, mm); stopifnot(s$mm_mol$natm == 2)
s0 <- qmmm_QMMMSCF(mf); stopifnot(inherits(s0$mm_mol, "pyscf.gto.mole.Mole"), s0$mm_mol$natm == 0)
)---"),
  list(path = "pyscf.tddft.TDHF", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tddft_TDHF(r); stopifnot(inherits(x, "pyscf.tdscf.rhf.TDHF"))
stopifnot(inherits(tddft_TDHF(ro), "pyscf.tdscf.uhf.TDHF"), is_err(tddft_TDHF(b3)), is_err(tddft_TDHF(lda)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0), all(diff(x$e) >= 0))
)---"),
  list(path = "pyscf.tddft.TDHF", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_TDHF(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tddft_TDHF(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_TDHF(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tddft_TDHF(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tddft.TDA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tddft_TDA(r); stopifnot(inherits(x, "pyscf.tdscf.rhf.TDA"))
stopifnot(inherits(tddft_TDA(b3), "pyscf.tdscf.rks.TDA"), inherits(tddft_TDA(ro), "pyscf.tdscf.uhf.TDA"),
          inherits(tddft_TDA(rk), "pyscf.tdscf.uks.TDA"))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tddft.TDA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_TDA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tddft_TDA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_TDA(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tddft_TDA(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tddft.TDDFT", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
stopifnot(inherits(tddft_TDDFT(b3), "pyscf.tdscf.rks.TDDFT"), !inherits(tddft_TDDFT(b3), "pyscf.tdscf.rks.CasidaTDDFT"),
          inherits(tddft_TDDFT(lda), "pyscf.tdscf.rks.CasidaTDDFT"), inherits(tddft_TDDFT(ulda), "pyscf.tdscf.uks.CasidaTDDFT"),
          inherits(tddft_TDDFT(rk), "pyscf.tdscf.uks.CasidaTDDFT"), inherits(tddft_TDDFT(r), "pyscf.tdscf.rhf.TDHF"),
          inherits(tddft_TDDFT(ro), "pyscf.tdscf.uhf.TDHF"))
x <- tddft_TDDFT(b3); x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tddft.TDDFT", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_TDDFT(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tddft_TDDFT(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_TDDFT(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tddft_TDDFT(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tddft.RPA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
stopifnot(inherits(tddft_RPA(b3), "pyscf.tdscf.rks.TDDFT"), !inherits(tddft_RPA(b3), "pyscf.tdscf.rks.CasidaTDDFT"),
          inherits(tddft_RPA(lda), "pyscf.tdscf.rks.CasidaTDDFT"), inherits(tddft_RPA(ulda), "pyscf.tdscf.uks.CasidaTDDFT"),
          inherits(tddft_RPA(rk), "pyscf.tdscf.uks.CasidaTDDFT"), inherits(tddft_RPA(r), "pyscf.tdscf.rhf.TDHF"),
          inherits(tddft_RPA(ro), "pyscf.tdscf.uhf.TDHF"))
x <- tddft_RPA(b3); x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
y <- tddft_TDDFT(b3); y$nstates <- 3L; y$kernel(); stopifnot(max(abs(x$e - y$e)) < 1e-8)
z <- tddft_RPA(r); z$nstates <- 2L; z$kernel(); w <- tddft_TDHF(r); w$nstates <- 2L; w$kernel()
stopifnot(max(abs(z$e - w$e)) < 1e-8)
)---"),
  list(path = "pyscf.tddft.RPA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_RPA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tddft_RPA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_RPA(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tddft_RPA(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tddft.dRPA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tddft_dRPA(b3)
stopifnot(inherits(x, "pyscf.tdscf.rks.dRPA"), x$`_scf`$xc == "", b3$xc == "b3lyp",
          inherits(tddft_dRPA(rk), "pyscf.tdscf.uks.dRPA"), is_err(tddft_dRPA(r)), is_err(tddft_dRPA(ro)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tddft.dRPA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_dRPA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- dft_UKS(mol); mu$kernel()
fm <- lapply(tddft_dRPA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_dRPA(mf, frozen = 1L); stopifnot(identical(as.integer(t1$frozen), 1L))
)---"),
  list(path = "pyscf.tddft.dTDA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tddft_dTDA(b3)
stopifnot(inherits(x, "pyscf.tdscf.rks.dTDA"), x$`_scf`$xc == "", b3$xc == "b3lyp",
          inherits(tddft_dTDA(rk), "pyscf.tdscf.uks.dTDA"), is_err(tddft_dTDA(r)), is_err(tddft_dTDA(ro)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tddft.dTDA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tddft_dTDA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- dft_UKS(mol); mu$kernel()
fm <- lapply(tddft_dTDA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tddft_dTDA(mf, frozen = 1L); stopifnot(identical(as.integer(t1$frozen), 1L))
)---"),
  list(path = "pyscf.tdscf.TDHF", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tdscf_TDHF(r); stopifnot(inherits(x, "pyscf.tdscf.rhf.TDHF"))
stopifnot(inherits(tdscf_TDHF(ro), "pyscf.tdscf.uhf.TDHF"), is_err(tdscf_TDHF(b3)), is_err(tdscf_TDHF(lda)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0), all(diff(x$e) >= 0))
)---"),
  list(path = "pyscf.tdscf.TDHF", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_TDHF(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tdscf_TDHF(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_TDHF(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tdscf_TDHF(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tdscf.TDA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tdscf_TDA(r); stopifnot(inherits(x, "pyscf.tdscf.rhf.TDA"))
stopifnot(inherits(tdscf_TDA(b3), "pyscf.tdscf.rks.TDA"), inherits(tdscf_TDA(ro), "pyscf.tdscf.uhf.TDA"),
          inherits(tdscf_TDA(rk), "pyscf.tdscf.uks.TDA"))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tdscf.TDA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_TDA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tdscf_TDA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_TDA(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tdscf_TDA(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tdscf.TDDFT", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
stopifnot(inherits(tdscf_TDDFT(b3), "pyscf.tdscf.rks.TDDFT"), !inherits(tdscf_TDDFT(b3), "pyscf.tdscf.rks.CasidaTDDFT"),
          inherits(tdscf_TDDFT(lda), "pyscf.tdscf.rks.CasidaTDDFT"), inherits(tdscf_TDDFT(ulda), "pyscf.tdscf.uks.CasidaTDDFT"),
          inherits(tdscf_TDDFT(rk), "pyscf.tdscf.uks.CasidaTDDFT"), inherits(tdscf_TDDFT(r), "pyscf.tdscf.rhf.TDHF"),
          inherits(tdscf_TDDFT(ro), "pyscf.tdscf.uhf.TDHF"))
x <- tdscf_TDDFT(b3); x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tdscf.TDDFT", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_TDDFT(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tdscf_TDDFT(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_TDDFT(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tdscf_TDDFT(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tdscf.RPA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
stopifnot(inherits(tdscf_RPA(b3), "pyscf.tdscf.rks.TDDFT"), !inherits(tdscf_RPA(b3), "pyscf.tdscf.rks.CasidaTDDFT"),
          inherits(tdscf_RPA(lda), "pyscf.tdscf.rks.CasidaTDDFT"), inherits(tdscf_RPA(ulda), "pyscf.tdscf.uks.CasidaTDDFT"),
          inherits(tdscf_RPA(rk), "pyscf.tdscf.uks.CasidaTDDFT"), inherits(tdscf_RPA(r), "pyscf.tdscf.rhf.TDHF"),
          inherits(tdscf_RPA(ro), "pyscf.tdscf.uhf.TDHF"))
x <- tdscf_RPA(b3); x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
y <- tdscf_TDDFT(b3); y$nstates <- 3L; y$kernel(); stopifnot(max(abs(x$e - y$e)) < 1e-8)
z <- tdscf_RPA(r); z$nstates <- 2L; z$kernel(); w <- tdscf_TDHF(r); w$nstates <- 2L; w$kernel()
stopifnot(max(abs(z$e - w$e)) < 1e-8)
)---"),
  list(path = "pyscf.tdscf.RPA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_RPA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- scf_UHF(mol); mu$kernel()
fm <- lapply(tdscf_RPA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_RPA(mf, frozen = 1L); t1$nstates <- 2L; t1$kernel()
t0 <- tdscf_RPA(mf); t0$nstates <- 2L; t0$kernel(); stopifnot(length(t1$e) == 2, max(abs(t1$e - t0$e)) > 1e-6)
)---"),
  list(path = "pyscf.tdscf.dRPA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tdscf_dRPA(b3)
stopifnot(inherits(x, "pyscf.tdscf.rks.dRPA"), x$`_scf`$xc == "", b3$xc == "b3lyp",
          inherits(tdscf_dRPA(rk), "pyscf.tdscf.uks.dRPA"), is_err(tdscf_dRPA(r)), is_err(tdscf_dRPA(ro)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tdscf.dRPA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_dRPA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- dft_UKS(mol); mu$kernel()
fm <- lapply(tdscf_dRPA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_dRPA(mf, frozen = 1L); stopifnot(identical(as.integer(t1$frozen), 1L))
)---"),
  list(path = "pyscf.tdscf.dTDA", key = "__description__", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")
r <- scf_RHF(mol); r$kernel()
b3 <- dft_RKS(mol); b3$xc <- "b3lyp"; b3$kernel()
lda <- dft_RKS(mol); lda$kernel(); ulda <- dft_UKS(mol); ulda$kernel()
ro <- scf_ROHF(oh); ro$kernel(); rk <- dft_ROKS(oh); rk$kernel()
x <- tdscf_dTDA(b3)
stopifnot(inherits(x, "pyscf.tdscf.rks.dTDA"), x$`_scf`$xc == "", b3$xc == "b3lyp",
          inherits(tdscf_dTDA(rk), "pyscf.tdscf.uks.dTDA"), is_err(tdscf_dTDA(r)), is_err(tdscf_dTDA(ro)))
x$nstates <- 3L; x$kernel(); stopifnot(length(x$e) == 3, all(x$e > 0))
)---"),
  list(path = "pyscf.tdscf.dTDA", key = "frozen", code = r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol); mf$kernel(); n <- 7
mk <- function(x) if (is.list(x)) lapply(x, as.vector) else as.vector(x)
m <- function(fr) mk(tdscf_dTDA(mf, frozen = fr)$get_frozen_mask())
stopifnot(identical(m(1L), c(FALSE, rep(TRUE, n - 1))),
          identical(m(2L), c(FALSE, FALSE, rep(TRUE, n - 2))),
          identical(m(c(0L, 6L)), c(FALSE, rep(TRUE, n - 2), FALSE)),
          length(m(NULL)) == n, all(m(NULL)))
mu <- dft_UKS(mol); mu$kernel()
fm <- lapply(tdscf_dTDA(mu, frozen = list(c(0L, 1L), c(0L, 6L)))$get_frozen_mask(), as.vector)
stopifnot(identical(fm[[1]], c(FALSE, FALSE, rep(TRUE, 5))),
          identical(fm[[2]], c(FALSE, rep(TRUE, 5), FALSE)))
t1 <- tdscf_dTDA(mf, frozen = 1L); stopifnot(identical(as.integer(t1$frozen), 1L))
)---")
)
nfail <- 0L
for (t in tests) {
  env <- new.env(parent = globalenv())
  msg <- NULL
  ok <- tryCatch({ eval(parse(text = t$code), envir = env); TRUE },
                 error = function(e) { msg <<- conditionMessage(e); FALSE })
  if (ok) cat("PASS", t$path, t$key, "\n") else {
    nfail <- nfail + 1L
    cat("FAIL", t$path, t$key, ":", gsub("\n", " ", msg), "\n")
  }
}
cat(sprintf("%d tests, %d failed\n", length(tests), nfail))
quit(status = if (nfail > 0L) 1L else 0L)
