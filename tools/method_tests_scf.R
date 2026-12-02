# RPySCF: tests of the reconstructed help summaries for methods of
# pyscf.scf, dft, grad, hessian, df, x2c, soscf, solvent, qmmm, sgx objects.
# Usage: Rscript method_tests_scf.R   (requires RPySCF with PySCF 2.15.0)
suppressPackageStartupMessages({library(RPySCF); library(reticulate)})
set.seed(1)
tests <- list()
tests[["pyscf.df.df.DF.ao2mo"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
d <- df_DF(mol)
v <- d$get_mo_eri(mf$mo_coeff)
stopifnot(is.matrix(v), all(dim(v) == c(28, 28)), isTRUE(all.equal(v, t(v))))
v4 <- d$get_mo_eri(list(mf$mo_coeff, mf$mo_coeff, mf$mo_coeff, mf$mo_coeff), compact = FALSE)
stopifnot(all(dim(v4) == c(49, 49)))
]---"
tests[["pyscf.df.df.DF.build"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
d <- df_DF(mol)
r <- d$build()
stopifnot(reticulate::py_id(r) == reticulate::py_id(d), !is.null(d$auxmol))
cd <- d$`_cderi`
stopifnot(is.matrix(cd), nrow(cd) == d$auxmol$nao_nr(), ncol(cd) == 7 * 8 / 2)
]---"
tests[["pyscf.df.df.DF.get_eri"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
d <- df_DF(mol)
e <- d$get_ao_eri()
stopifnot(is.numeric(e), is.null(dim(e)) || length(dim(e)) == 1, length(e) == 28 * 29 / 2)
eref <- mol$intor("int2e", aosym = "s8")
stopifnot(max(abs(e - eref)) < 0.05)
]---"
tests[["pyscf.df.df.DF.get_jk"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
dm <- mf$make_rdm1()
d <- df_DF(mol)
jk <- d$get_jk(dm)
ref <- mf$get_jk(mol, dm)
stopifnot(is.list(jk), length(jk) == 2, all(dim(jk[[1]]) == c(7, 7)),
          max(abs(jk[[1]] - ref[[1]])) < 0.05, max(abs(jk[[2]] - ref[[2]])) < 0.05)
jk2 <- df_DF(mol)$get_jk(dm, with_k = FALSE)
stopifnot(is.null(jk2[[2]]), max(abs(jk2[[1]] - jk[[1]])) < 1e-10)
jk3 <- d$get_jk(dm, with_k = FALSE)
stopifnot(all(jk3[[2]] == 0), max(abs(jk3[[1]] - jk[[1]])) < 1e-10)
]---"
tests[["pyscf.df.df.DF.get_naoaux"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
d <- df_DF(mol)
n <- d$get_naoaux()
stopifnot(is.numeric(n), length(n) == 1, n == d$auxmol$nao_nr(), !is.null(d$`_cderi`))
d4 <- df_DF4C(mol)
err <- tryCatch({d4$get_naoaux(); FALSE}, error = function(e) grepl("Unknown eri type", conditionMessage(e)))
stopifnot(isTRUE(err))
]---"
tests[["pyscf.df.df.DF.loop"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
d <- df_DF(mol)
stopifnot(is.null(d$`_cderi`))
g <- d$loop(blksize = 30L)
stopifnot(inherits(g, "python.builtin.generator"))
blks <- reticulate::iterate(g)
naux <- d$get_naoaux()
stopifnot(length(blks) == ceiling(naux / 30), all(sapply(blks, nrow) <= 30),
          sum(sapply(blks, nrow)) == naux, all(sapply(blks, ncol) == 28))
]---"
tests[["pyscf.df.df.DF.prange"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
for (d in list(df_DF(mol), df_DF4C(mol))) {
  p <- reticulate::iterate(d$prange(0L, 10L, 4L))
  stopifnot(length(p) == 3, identical(unlist(p), c(0L, 4L, 4L, 8L, 8L, 10L)))
}
]---"
tests[["pyscf.df.df.DF4C.ao2mo"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
d4 <- df_DF4C(mol)
err <- tryCatch({d4$get_mo_eri(diag(4)); FALSE}, error = function(e) grepl("NotImplementedError", conditionMessage(e)))
stopifnot(isTRUE(err))
]---"
tests[["pyscf.df.df.DF4C.build"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
d4 <- df_DF4C(mol)
r <- d4$build()
stopifnot(reticulate::py_id(r) == reticulate::py_id(d4), !is.null(d4$auxmol))
cd <- d4$`_cderi`
n2c <- mol$nao_2c()
stopifnot(is.list(cd), length(cd) == 2, is.complex(cd[[1]]),
          dim(cd[[1]])[1] == d4$auxmol$nao_nr(), dim(cd[[1]])[2] == n2c * (n2c + 1) / 2)
]---"
tests[["pyscf.df.df.DF4C.get_eri"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
d4 <- df_DF4C(mol)
err <- tryCatch({d4$get_ao_eri(); FALSE}, error = function(e) grepl("NotImplementedError", conditionMessage(e)))
stopifnot(isTRUE(err))
]---"
tests[["pyscf.df.df.DF4C.get_jk"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- scf_DHF(mol)
dm <- mf$get_init_guess()
d4 <- df_DF4C(mol)
jk <- d4$get_jk(dm)
n4 <- 2 * mol$nao_2c()
stopifnot(is.list(jk), length(jk) == 2, is.complex(jk[[1]]), all(dim(jk[[1]]) == c(n4, n4)),
          all(dim(jk[[2]]) == c(n4, n4)))
ref <- mf$get_jk(mol, dm)
stopifnot(max(abs(jk[[1]] - ref[[1]])) < 0.05)
]---"
tests[["pyscf.df.df.DF4C.loop"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
d4 <- df_DF4C(mol)
blks <- reticulate::iterate(d4$loop())
n2c <- mol$nao_2c()
stopifnot(length(blks) >= 1, all(sapply(blks, length) == 2), is.complex(blks[[1]][[1]]),
          is.complex(blks[[1]][[2]]), dim(blks[[1]][[1]])[2] == n2c * (n2c + 1) / 2)
]---"
tests[["pyscf.dft.dks.KohnShamDFT.to_dks"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
for (mf in list(dft_DKS(mol), dft_UDKS(mol), x2c_UKS(mol))) {
  r <- mf$to_dks()
  stopifnot(reticulate::py_id(r) == reticulate::py_id(mf))
  r2 <- mf$to_dks(xc = "PBE")
  stopifnot(reticulate::py_id(r2) == reticulate::py_id(mf), mf$xc == "LDA,VWN")
}
if (!reticulate::py_module_available("zquatev"))
  stopifnot(isTRUE(tryCatch({dft_RDKS(mol); FALSE}, error = function(e) grepl("zquatev", conditionMessage(e)))))
]---"
tests[["pyscf.dft.dks.RDKS.TDA"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- dft_DKS(mol)$run()  # same method as on dft_RDKS (which needs zquatev)
td <- mf$TDA()
stopifnot(inherits(td, "pyscf.tdscf.dks.TDA"), reticulate::py_id(td$`_scf`) == reticulate::py_id(mf))
e <- td$kernel(nstates = 2L)[[1]]
stopifnot(length(e) == 2, all(e > 0))
]---"
tests[["pyscf.dft.dks.RDKS.TDDFT"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- dft_DKS(mol)$run()  # same method as on dft_RDKS (which needs zquatev)
td <- mf$TDDFT()
stopifnot(inherits(td, "pyscf.tdscf.dks.TDDFT"), reticulate::py_id(td$`_scf`) == reticulate::py_id(mf))
e <- td$kernel(nstates = 2L)[[1]]
stopifnot(length(e) == 2, all(e > 0))
]---"
tests[["pyscf.dft.gen_grid.Grids.build"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
g <- dft_Grids(mol); g$level <- 1L
stopifnot(is.null(g$coords))
r <- g$build()
stopifnot(reticulate::py_id(r) == reticulate::py_id(g), is.matrix(g$coords), ncol(g$coords) == 3,
          length(g$weights) == nrow(g$coords), length(g$atm_idx) == nrow(g$coords),
          length(g$quadrature_weights) == nrow(g$coords), is.null(g$non0tab))
g$build(with_non0tab = TRUE)
stopifnot(!is.null(g$non0tab))
mf <- scf_RHF(mol)$run()
ao <- mol$eval_gto("GTOval", g$coords)
rho <- rowSums((ao %*% mf$make_rdm1()) * ao)
stopifnot(abs(sum(rho * g$weights) - 10) < 0.01)
]---"
tests[["pyscf.dft.rks.KohnShamDFT.check_sanity"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol)
stopifnot(reticulate::py_id(mf$check_sanity()) == reticulate::py_id(mf))
mf$xc <- "wB97M-V"; mf$disp <- "d3bj"
w <- reticulate::import("warnings")
nwarn <- reticulate::py_run_string("
import warnings
def _count(f):
    with warnings.catch_warnings(record=True) as rec:
        warnings.simplefilter('always')
        f()
    return sum('double counting' in str(x.message) for x in rec)
")$`_count`(mf$check_sanity)
stopifnot(nwarn == 1)
]---"
tests[["pyscf.dft.rks.KohnShamDFT.reset"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.80", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol)$run()
stopifnot(!is.null(mf$grids$coords))
r <- mf$reset(mol2)
stopifnot(reticulate::py_id(r) == reticulate::py_id(mf), is.null(mf$grids$coords),
          reticulate::py_id(mf$mol) == reticulate::py_id(mol2),
          reticulate::py_id(mf$grids$mol) == reticulate::py_id(mol2),
          reticulate::py_id(mf$nlcgrids$mol) == reticulate::py_id(mol2))
]---"
tests[["pyscf.dft.rks.define_xc_"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- dft_RKS(mol)
r <- mf$define_xc_("B88,LYP", "GGA")
stopifnot(reticulate::py_id(r) == reticulate::py_id(mf))
e1 <- mf$kernel()
ref <- dft_RKS(mol, xc = "BLYP")$kernel()
stopifnot(abs(e1 - ref) < 1e-6)
]---"
tests[["pyscf.grad.dhf.Gradients.get_veff"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- scf_DHF(mol)$run()
g <- grad_DHF(mf)
v <- g$get_veff(mol, mf$make_rdm1())
n4 <- 2 * mol$nao_2c()
stopifnot(is.complex(v), all(dim(v) == c(3, n4, n4)))
]---"
tests[["pyscf.grad.dhf.GradientsBase.hcore_generator"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- scf_DHF(mol)$run()
g <- grad_DHF(mf)
hd <- g$hcore_generator(mol)
stopifnot(is.function(hd))
h0 <- hd(0L)
n4 <- 2 * mol$nao_2c()
stopifnot(is.complex(h0), all(dim(h0) == c(3, n4, n4)))
]---"
tests[["pyscf.grad.dhf.grad_elec"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- scf_DHF(mol)$run()
g <- grad_DHF(mf)
ge <- g$grad_elec()
stopifnot(is.matrix(ge), all(dim(ge) == c(2, 3)))
tot <- g$kernel()
stopifnot(max(abs(ge + g$grad_nuc() - tot)) < 1e-8)
]---"
tests[["pyscf.grad.rhf.GradientsBase.get_j"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
g <- grad_RHF(mf)
vj <- g$get_j()
stopifnot(is.array(vj), all(dim(vj) == c(3, 7, 7)))
vj2 <- g$get_j(mol, mf$make_rdm1())
stopifnot(max(abs(vj - vj2)) < 1e-12)
ip <- mol$intor("int2e_ip1", comp = 3L)
dm <- mf$make_rdm1()
ref <- array(0, c(3, 7, 7))
for (x in 1:3) for (i in 1:7) for (j in 1:7) ref[x, i, j] <- -sum(ip[x, i, j, , ] * dm)
stopifnot(max(abs(vj - ref)) < 1e-10)
mold <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
gd <- grad_DHF(scf_DHF(mold)$run())
stopifnot(isTRUE(tryCatch({suppressWarnings(gd$get_j()); FALSE}, error = function(e) TRUE)))
]---"
tests[["pyscf.grad.rhf.GradientsBase.get_k"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
g <- grad_RHF(mf)
vk <- g$get_k()
stopifnot(is.array(vk), all(dim(vk) == c(3, 7, 7)))
ip <- mol$intor("int2e_ip1", comp = 3L)
dm <- mf$make_rdm1()
ref <- array(0, c(3, 7, 7))
for (x in 1:3) for (i in 1:7) for (l in 1:7) ref[x, i, l] <- -sum(ip[x, i, , , l] * dm)
stopifnot(max(abs(vk - ref)) < 1e-10)
mold <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
gd <- grad_DHF(scf_DHF(mold)$run())
stopifnot(isTRUE(tryCatch({suppressWarnings(gd$get_k()); FALSE}, error = function(e) TRUE)))
]---"
tests[["pyscf.grad.rhf.grad"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
g <- grad_RHF(mf)
stopifnot(is.null(g$de) || length(g$de) == 0)
d1 <- g$grad()
stopifnot(is.matrix(d1), all(dim(d1) == c(3, 3)), max(abs(g$de - d1)) < 1e-12,
          max(abs(d1 - grad_RHF(mf)$kernel())) < 1e-10, max(abs(colSums(d1))) < 1e-6)
]---"
tests[["pyscf.grad.rhf.hcore_generator"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
g <- grad_RHF(mf)
hd <- g$hcore_generator(mol)
stopifnot(is.function(hd))
hs <- lapply(0:2, function(a) hd(as.integer(a)))
stopifnot(all(sapply(hs, function(h) all(dim(h) == c(3, 7, 7)))))
stopifnot(max(abs(hs[[1]] + hs[[2]] + hs[[3]])) < 1e-8)
]---"
tests[["pyscf.hessian.dispersion.get_dispersion"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
h <- hessian_RHF(mf)
hd <- h$get_dispersion()
stopifnot(is.array(hd), all(dim(hd) == c(3, 3, 3, 3)), all(hd == 0))
mf$disp <- "d3bj"
err <- tryCatch({h$get_dispersion(); FALSE}, error = function(e) grepl("dispersion", conditionMessage(e)))
stopifnot(isTRUE(err))
]---"
tests[["pyscf.hessian.gcp.get_gcp"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
h <- hessian_RHF(mf)
hg <- h$get_gcp()
stopifnot(is.array(hg), all(dim(hg) == c(3, 3, 3, 3)), all(hg == 0))
err <- tryCatch({h$get_gcp(gcp = "b973c"); FALSE}, error = function(e) grepl("dispersion", conditionMessage(e)))
stopifnot(isTRUE(err))
]---"
tests[["pyscf.hessian.rhf.HessianBase.hcore_generator"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
for (h in list(hessian_RHF(mf), hessian_UHF(scf_UHF(mol)$run()))) {
  hc <- h$hcore_generator(mol)
  stopifnot(is.function(hc))
  h01 <- hc(0L, 1L); h00 <- hc(0L, 0L)
  stopifnot(all(dim(h01) == c(3, 3, 7, 7)), all(dim(h00) == c(3, 3, 7, 7)))
}
]---"
tests[["pyscf.hessian.rhf.HessianBase.hess_nuc"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)
h <- hessian_RHF(mf)
hn <- h$hess_nuc()
stopifnot(is.array(hn), all(dim(hn) == c(3, 3, 3, 3)))
s <- apply(hn, c(1, 3, 4), sum)
stopifnot(max(abs(s)) < 1e-10)
]---"
tests[["pyscf.hessian.rhf.gen_hop"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
h <- hessian_RHF(mf)
H <- h$kernel()
Hm <- matrix(aperm(H, c(3, 1, 4, 2)), 9, 9)
hop <- h$gen_hop()
stopifnot(is.list(hop), length(hop) == 2, is.function(hop[[1]]), length(hop[[2]]) == 9)
x <- c(0.1, 0, 0, 0, 0.2, 0, 0, 0, -0.3)
stopifnot(max(abs(as.vector(hop[[1]](reticulate::np_array(x))) - as.vector(Hm %*% x))) < 1e-5)
]---"
tests[["pyscf.hessian.rhf.hess_elec"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
h <- hessian_RHF(mf)
he <- h$hess_elec()
stopifnot(is.array(he), all(dim(he) == c(3, 3, 3, 3)))
stopifnot(max(abs(he + h$hess_nuc() - h$kernel())) < 1e-6)
]---"
tests[["pyscf.hessian.rhf.make_h1"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
h <- hessian_RHF(mf)
h1 <- h$make_h1(mf$mo_coeff, mf$mo_occ)
stopifnot(is.list(h1), length(h1) == 3, all(sapply(h1, function(a) all(dim(a) == c(3, 7, 7)))))
]---"
tests[["pyscf.hessian.uhf.Hessian.solve_mo1"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
h <- hessian_UHF(mf)
h1 <- h$make_h1(mf$mo_coeff, mf$mo_occ)
r <- h$solve_mo1(mf$mo_energy, mf$mo_coeff, mf$mo_occ, h1)
stopifnot(is.list(r), length(r) == 2, length(r[[1]]) == 2, length(r[[2]]) == 2)
mo1a <- r[[1]][[1]]; moe1a <- r[[2]][[1]]
stopifnot(length(mo1a) == 2, all(dim(mo1a[[1]]) == c(3, 6, 5)), all(dim(moe1a[[1]]) == c(3, 5, 5)),
          all(dim(r[[1]][[2]][[1]]) == c(3, 6, 4)))
]---"
tests[["pyscf.hessian.uhf.gen_hop"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
h <- hessian_UHF(mf)
H <- h$kernel()
Hm <- matrix(aperm(H, c(3, 1, 4, 2)), 6, 6)
hop <- h$gen_hop()
stopifnot(is.list(hop), length(hop) == 2, is.function(hop[[1]]), length(hop[[2]]) == 6)
x <- c(0.1, 0, 0.2, 0, -0.1, 0.3)
stopifnot(max(abs(as.vector(hop[[1]](reticulate::np_array(x))) - as.vector(Hm %*% x))) < 1e-5)
]---"
tests[["pyscf.hessian.uhf.hess_elec"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
h <- hessian_UHF(mf)
he <- h$hess_elec()
stopifnot(is.array(he), all(dim(he) == c(2, 2, 3, 3)))
stopifnot(max(abs(he + h$hess_nuc() - h$kernel())) < 1e-6)
]---"
tests[["pyscf.hessian.uhf.make_h1"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
h <- hessian_UHF(mf)
h1 <- h$make_h1(mf$mo_coeff, mf$mo_occ)
stopifnot(is.list(h1), length(h1) == 2, length(h1[[1]]) == 2, length(h1[[2]]) == 2,
          all(dim(h1[[1]][[1]]) == c(3, 6, 6)), all(dim(h1[[2]][[2]]) == c(3, 6, 6)))
]---"
tests[["pyscf.hessian.uhf.partial_hess_elec"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
h <- hessian_UHF(mf)
p <- h$partial_hess_elec()
stopifnot(is.array(p), all(dim(p) == c(2, 2, 3, 3)))
he <- h$hess_elec()
stopifnot(max(abs(he - p)) > 1e-3)
]---"
tests[["pyscf.qmmm.itrf.QMMMPostSCF.undo_qmmm"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
mm <- qmmm_create_mm_mol(matrix(c(3, 0, 0, 0, 3, 0), 2, byrow = TRUE), charges = c(0.5, -0.5))
mc <- qmmm_qmmm_for_scf(mcscf_CASCI(mf, 2L, 2L), mm)
stopifnot(inherits(mc, "pyscf.qmmm.itrf.QMMMPostSCF"), inherits(mc$`_scf`, "pyscf.qmmm.itrf.QMMMSCF"))
r <- mc$undo_qmmm()
stopifnot(!inherits(r, "pyscf.qmmm.itrf.QMMM"), inherits(r, "pyscf.mcscf.casci.CASCI"),
          !inherits(r$`_scf`, "pyscf.qmmm.itrf.QMMM"), inherits(r$`_scf`, "pyscf.scf.hf.RHF"),
          inherits(mc, "pyscf.qmmm.itrf.QMMMPostSCF"))
]---"
tests[["pyscf.qmmm.itrf.QMMMSCF.undo_qmmm"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- qmmm_mm_charge(scf_RHF(mol), matrix(c(3, 0, 0, 0, 3, 0), 2, byrow = TRUE), c(0.5, -0.5))
stopifnot(inherits(mf, "pyscf.qmmm.itrf.QMMMSCF"))
e_qmmm <- mf$kernel()
r <- mf$undo_qmmm()
stopifnot(!inherits(r, "pyscf.qmmm.itrf.QMMM"), inherits(r, "pyscf.scf.hf.RHF"),
          !reticulate::py_has_attr(r, "mm_mol"), abs(r$e_tot - e_qmmm) < 1e-12)
e0 <- r$kernel()
stopifnot(abs(e0 - scf_RHF(mol)$kernel()) < 1e-8, abs(e0 - e_qmmm) > 1e-4)
]---"
tests[["pyscf.qmmm.mm_mole.Mole.get_zetas"]] <- r"---[xyz <- matrix(c(3, 0, 0, 0, 3, 0), 2, byrow = TRUE)
mm <- qmmm_create_mm_mol(xyz, charges = c(0.5, -0.5))
z <- mm$get_zetas()
stopifnot(mm$charge_model == "point", length(z) == 2, all(z == 1e16))
mm2 <- qmmm_create_mm_mol(xyz, charges = c(0.5, -0.5), radii = c(1, 1.5))
z2 <- mm2$get_zetas()
stopifnot(mm2$charge_model == "gaussian", length(z2) == 2, all(z2 < 1), z2[1] > z2[2])
]---"
tests[["pyscf.scf.dhf.DHF.build"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- dft_DKS(mol)  # same method as on dft_RDKS (which needs zquatev)
r <- mf$build()
stopifnot(reticulate::py_id(r) == reticulate::py_id(mf), is.null(mf$mo_coeff))
]---"
tests[["pyscf.scf.dhf.DHF.init_direct_scf"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mf <- dft_DKS(mol)  # same method as on dft_RDKS (which needs zquatev)
o <- mf$init_direct_scf()
stopifnot(is.list(o), length(o) == 5, all(sapply(o[1:3], inherits, "pyscf.scf._vhf._VHFOpt")),
          is.null(o[[4]]), is.null(o[[5]]))
mf$with_gaunt <- TRUE
o2 <- mf$init_direct_scf()
stopifnot(!is.null(o2[[4]]), !is.null(o2[[5]]))
]---"
tests[["pyscf.scf.dhf.RDHF.check_linear_dependency"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
if (reticulate::py_module_available("zquatev")) {
  mf <- dft_RDKS(mol); s <- mf$get_ovlp()
  x <- mf$check_linear_dependency(s)
  stopifnot(max(abs(Conj(t(x)) %*% s %*% x - diag(ncol(x)))) < 1e-8)
} else {
  stopifnot(isTRUE(tryCatch({dft_RDKS(mol); FALSE}, error = function(e) grepl("zquatev", conditionMessage(e)))))
  dhf <- pyscf_import("scf.dhf")
  mf <- dft_DKS(mol)$view(dhf$RDHF)   # bypasses the constructor check
  stopifnot(isTRUE(tryCatch({mf$check_linear_dependency(mf$get_ovlp()); FALSE}, error = function(e) TRUE)))
}
]---"
tests[["pyscf.scf.diis.CDIIS.get_num_vec"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)
cd <- scf_CDIIS(mf)
stopifnot(cd$get_num_vec() == 0)
mf$diis <- cd
mf$kernel()
n <- cd$get_num_vec()
stopifnot(n >= 1, n <= cd$space, n == length(cd$`_bookkeep`))
]---"
tests[["pyscf.scf.ghf.GHF.stability"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol)$run()
mo <- mf$stability()
stopifnot(is.matrix(mo), all(dim(mo) == c(14, 14)))
r <- mf$stability(return_status = TRUE)
stopifnot(is.list(r), length(r) == 2, isTRUE(r[[2]]), max(abs(r[[1]] - mf$mo_coeff)) < 1e-12)
r2 <- mf$stability(internal = FALSE, external = TRUE, return_status = TRUE)
stopifnot(length(r2) == 2)
]---"
tests[["pyscf.scf.ghf.get_occ"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_GHF(mol)$run()
mf$scf_summary <- reticulate::dict()
occ <- mf$get_occ(mf$mo_energy)
stopifnot(is.numeric(occ), length(occ) == 14, sum(occ) == 10, all(occ[order(mf$mo_energy)][1:10] == 1),
          !is.null(mf$scf_summary$gap))
]---"
tests[["pyscf.scf.hf.SCF.get_init_guess"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
for (mf in list(x2c_UHF(mol), x2c_UKS(mol))) {  # x2c_RHF/x2c_RKS share the method but need zquatev
  dm <- mf$get_init_guess()
  n2 <- mol$nao_2c()
  stopifnot(is.matrix(dm), all(dim(dm) == c(n2, n2)))
  dm1 <- mf$get_init_guess(key = "1e")
  stopifnot(abs(sum(diag(Re(dm1 %*% mf$get_ovlp()))) - 2) < 1e-8)
  stopifnot(identical(mf$get_init_guess(key = dm1), dm1))
}
mf <- dft_DKS(mol); dm4 <- mf$get_init_guess(key = "1e")
stopifnot(all(dim(dm4) == 2 * c(mol$nao_2c(), mol$nao_2c())))
]---"
tests[["pyscf.scf.hf.dump_scf_summary"]] <- r"---[log <- tempfile()
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 4, output = log)
mf <- x2c_UHF(mol)
mf$kernel()
r <- mf$dump_scf_summary()
stopifnot(is.null(r))
txt <- readLines(log)
stopifnot(sum(grepl("SCF Summaries", txt)) >= 1, any(grepl("Total Energy", txt)))
mf2 <- x2c_UHF(mol); mf2$scf_summary <- reticulate::dict()
n0 <- length(readLines(log)); mf2$dump_scf_summary(); stopifnot(length(readLines(log)) == n0)
]---"
tests[["pyscf.scf.uhf.get_fock"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
f <- mf$get_fock()
stopifnot(is.array(f), all(dim(f) == c(2, 6, 6)))
dm <- mf$make_rdm1()
ref <- mf$get_hcore()
fa <- ref + mf$get_veff(mol, dm)[1, , ]
stopifnot(max(abs(f[1, , ] - fa)) < 1e-10)
fs <- mf$get_fock(dm = dm, cycle = 0L, level_shift_factor = 0.5, diis_start_cycle = 5L)
stopifnot(max(abs(fs - f)) > 0.1)
]---"
tests[["pyscf.scf.uhf.get_occ"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "sto-3g", spin = 1, verbose = 0)
mf <- scf_UHF(mol)$run()
occ <- mf$get_occ(mf$mo_energy)
stopifnot(is.matrix(occ), all(dim(occ) == c(2, 6)), all(rowSums(occ) == c(5, 4)),
          !is.null(mf$scf_summary$gap))
]---"
tests[["pyscf.sgx.sgx.SGX.build"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
s <- sgx_SGX(mol)
stopifnot(is.null(s$grids))
r <- s$build()
stopifnot(reticulate::py_id(r) == reticulate::py_id(s), inherits(s$grids, "pyscf.dft.gen_grid.Grids"),
          is.matrix(s$grids$coords))
n1 <- nrow(s$grids$coords); s$build(level = 1L)
stopifnot(nrow(s$grids$coords) < n1)
]---"
tests[["pyscf.sgx.sgx.SGX.get_jk"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run(); dm <- mf$make_rdm1()
s <- sgx_SGX(mol)$build()
jk <- s$get_jk(dm)
ref <- mf$get_jk(mol, dm)
stopifnot(is.list(jk), length(jk) == 2, all(dim(jk[[2]]) == c(7, 7)),
          max(abs(jk[[1]] - ref[[1]])) < 0.05, max(abs(jk[[2]] - ref[[2]])) < 0.05)
jk2 <- s$get_jk(dm, with_j = FALSE)
stopifnot(is.null(jk2[[1]]), is.matrix(jk2[[2]]))
]---"
tests[["pyscf.solvent._attach_solvent.SCFWithSolvent.energy_elec"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- solvent_PCM(scf_RHF(mol))$run()
dm <- mf$make_rdm1()
e <- mf$energy_elec(dm)
e0 <- scf_RHF(mol)$energy_elec(dm)
es <- mf$with_solvent$kernel(dm)[[1]]
stopifnot(is.list(e), length(e) == 2, abs(e[[1]] - e0[[1]] - es) < 1e-8,
          abs(mf$scf_summary$e_solvent - es) < 1e-8)
]---"
tests[["pyscf.solvent._attach_solvent.SCFWithSolvent.get_fock"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- solvent_PCM(scf_RHF(mol))$run()
dm <- mf$make_rdm1()
f <- mf$get_fock(dm = dm)
f0 <- scf_RHF(mol)$get_fock(dm = dm)
vs <- mf$with_solvent$kernel(dm)[[2]]
stopifnot(is.matrix(f), max(abs(f - f0 - vs)) < 1e-8, max(abs(vs)) > 1e-4)
]---"
tests[["pyscf.solvent._attach_solvent.SCFWithSolvent.get_veff"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- solvent_PCM(scf_RHF(mol))$run()
dm <- mf$make_rdm1()
mf$with_solvent$e <- NULL
v <- mf$get_veff(mol, dm)
stopifnot(is.matrix(v), max(abs(v - scf_RHF(mol)$get_veff(mol, dm))) < 1e-10, !is.null(mf$with_solvent$e))
bi <- reticulate::import_builtins(convert = FALSE)
vp <- bi$getattr(mf, "get_veff")(mol, dm)
stopifnot(reticulate::py_has_attr(vp, "e_solvent"), reticulate::py_has_attr(vp, "v_solvent"))
mf$with_solvent$frozen <- TRUE; mf$with_solvent$e <- 123
mf$get_veff(mol, dm); stopifnot(mf$with_solvent$e == 123)
]---"
tests[["pyscf.solvent._attach_solvent.SCFWithSolvent.stability"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- solvent_PCM(scf_RHF(mol))$run()
r <- mf$stability()
stopifnot(is.list(r), length(r) == 2, all(dim(r[[1]]) == c(7, 7)))
r2 <- mf$stability(return_status = TRUE)
stopifnot(length(r2) == 4, isTRUE(r2[[3]]))
stopifnot(isFALSE(mf$with_solvent$equilibrium_solvation))
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.extract_rotation"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5])
dr <- reticulate::np_array(seq(0.01, 0.1, length.out = lb$pdim))
u <- lb$extract_rotation(dr)
stopifnot(is.matrix(u), all(dim(u) == c(5, 5)), max(abs(t(u) %*% u - diag(5))) < 1e-10)
K <- lb$unpack_uniq_var(dr); E <- diag(5); term <- diag(5)
for (n in 1:30) { term <- term %*% K / n; E <- E + term }
stopifnot(max(abs(u - E)) < 1e-10)
u0 <- lb$extract_rotation(reticulate::np_array(rev(reticulate::py_to_r(dr))))
stopifnot(max(abs(lb$extract_rotation(dr, u0) - u0 %*% u)) < 1e-12)
stopifnot(max(abs(lb$extract_rotation(lb$zero_uniq_var()) - diag(5))) < 1e-14)
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.identity_rotation"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
for (lo in list(lo_Boys(mol, mf$mo_coeff[, 1:5]), lo_PipekMezeyComplex(mol, mf$mo_coeff[, 1:5] + 0i))) {
  u <- lo$identity_rotation()
  stopifnot(all(dim(u) == c(5, 5)), max(abs(u - diag(5))) < 1e-14)
}
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.pack_uniq_var"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5])
m <- matrix(1:25 + 0, 5, 5)
p <- lb$pack_uniq_var(m)
stopifnot(length(p) == 10, identical(as.numeric(p), t(m)[upper.tri(m)]))
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.unpack_uniq_var"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5])
v <- as.numeric(1:10)
k <- lb$unpack_uniq_var(reticulate::np_array(v))
stopifnot(isTRUE(tryCatch({lb$unpack_uniq_var(v); FALSE}, error = function(e) TRUE)))
stopifnot(all(dim(k) == c(5, 5)), max(abs(k + t(k))) == 0, identical(as.numeric(lb$pack_uniq_var(k)), v))
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.update_rotation"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5])
a <- matrix(rnorm(25), 5); b <- matrix(rnorm(25), 5)
stopifnot(max(abs(lb$update_rotation(a, b) - a %*% b)) < 1e-12)
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixin.zero_uniq_var"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lb <- lo_Boys(mol, mf$mo_coeff[, 1:5])
z <- lb$zero_uniq_var()
stopifnot(length(z) == lb$pdim, lb$pdim == 10, all(z == 0))
lc <- lo_PipekMezeyComplex(mol, mf$mo_coeff[, 1:5] + 0i)
stopifnot(length(lc$zero_uniq_var()) == 20)
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixinComplex.pack_uniq_var"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lc <- lo_PipekMezeyComplex(mol, mf$mo_coeff[, 1:5] + 0i)
m <- matrix(complex(real = 1:25, imaginary = 101:125), 5, 5)
p <- lc$pack_uniq_var(m)
lt <- t(m)[upper.tri(m)]
stopifnot(is.numeric(p), length(p) == 20, identical(as.numeric(p), c(Re(lt), Im(lt))))
]---"
tests[["pyscf.soscf.ciah.CIAHOptimizerMixinComplex.unpack_uniq_var"]] <- r"---[mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
mf <- scf_RHF(mol)$run()
lc <- lo_PipekMezeyComplex(mol, mf$mo_coeff[, 1:5] + 0i)
v <- as.numeric(1:20)
k <- lc$unpack_uniq_var(reticulate::np_array(v))
stopifnot(isTRUE(tryCatch({lc$unpack_uniq_var(v); FALSE}, error = function(e) TRUE)))
stopifnot(is.complex(k), all(dim(k) == c(5, 5)), max(Mod(k + Conj(t(k)))) == 0,
          identical(as.numeric(lc$pack_uniq_var(k)), v))
]---"
tests[["pyscf.x2c.x2c.RHF.check_linear_dependency"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
if (reticulate::py_module_available("zquatev")) {
  for (mf in list(x2c_RHF(mol), x2c_RKS(mol))) {
    s <- mf$get_ovlp(); x <- mf$check_linear_dependency(s)
    stopifnot(max(abs(Conj(t(x)) %*% s %*% x - diag(ncol(x)))) < 1e-8)
  }
} else {
  stopifnot(isTRUE(tryCatch({x2c_RHF(mol); FALSE}, error = function(e) grepl("zquatev", conditionMessage(e)))),
            isTRUE(tryCatch({x2c_RKS(mol); FALSE}, error = function(e) grepl("zquatev", conditionMessage(e)))))
  x2c <- pyscf_import("x2c.x2c")
  mf <- x2c_UHF(mol)$view(x2c$RHF)
  stopifnot(isTRUE(tryCatch({mf$check_linear_dependency(mf$get_ovlp()); FALSE}, error = function(e) TRUE)))
}
]---"
tests[["pyscf.x2c.x2c.SCF.build"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
for (mf in list(x2c_UHF(mol), x2c_UKS(mol))) {  # x2c_RHF/x2c_RKS share the method but need zquatev
  stopifnot(isTRUE(mf$direct_scf))
  r <- mf$build()
  stopifnot(reticulate::py_id(r) == reticulate::py_id(mf), inherits(mf$opt, "pyscf.scf._vhf._VHFOpt"))
}
]---"
tests[["pyscf.x2c.x2c.SCF.init_direct_scf"]] <- r"---[mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
for (mf in list(x2c_UHF(mol), x2c_UKS(mol))) {  # x2c_RHF/x2c_RKS share the method but need zquatev
  o <- mf$init_direct_scf()
  stopifnot(inherits(o, "pyscf.scf._vhf._VHFOpt"))
}
]---"
nfail <- 0L
for (key in names(tests)) {
  env <- new.env(parent = globalenv())
  res <- tryCatch({eval(parse(text = tests[[key]]), envir = env); "PASS"},
                  error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") nfail <- nfail + 1L
  cat(sprintf("%s %s\n", if (res == "PASS") "PASS" else "FAIL", key))
  if (res != "PASS") cat("   ", substr(res, 1, 400), "\n")
}
cat(sprintf("%d tests, %d failed\n", length(tests), nfail))
if (nfail > 0) quit(status = 1)
