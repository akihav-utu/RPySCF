# Tests of RPySCF argument texts (param_docs.py, part B: BY_FUNCTION and COMMON).
# Generated from param_tests_partb.py. Run: Rscript param_tests_partb.R
suppressPackageStartupMessages(library(RPySCF))
tests <- list()
tests[["COMMON :: mol1"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)

x <- gto_intor_cross("int1e_ovlp", mol1, mol2)
stopifnot(identical(dim(x), c(mol1$nao_nr(), mol2$nao_nr())))
stopifnot(!gto_same_basis_set(mol1, mol2), gto_same_basis_set(mol1, mol1))
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(m3$natm == mol1$natm + mol2$natm, m3$nao_nr() == mol1$nao_nr() + mol2$nao_nr())
stopifnot(m3$atom_symbol(0L) == mol1$atom_symbol(0L))
)---"
tests[["COMMON :: mol2"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)

x <- gto_intor_cross("int1e_ovlp", mol1, mol2)
stopifnot(ncol(x) == mol2$nao_nr(), nrow(x) == mol1$nao_nr())
stopifnot(gto_same_mol(mol1, mol1), !gto_same_mol(mol1, mol2))
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(m3$natm == 6, m3$nao_nr() == 7 + 13)
)---"
tests[["COMMON :: mf"]] <- r"---(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

hf <- scf_RHF(mol); hf$kernel()
ks <- dft_RKS(mol); ks$xc <- "lda,vwn"; ks$kernel()
cc1 <- cc_CCSD(hf); cc1$kernel(); stopifnot(cc1$e_corr < 0)
ci1 <- ci_CISD(hf); ci1$kernel(); stopifnot(ci1$e_corr < 0)
stopifnot(is_err(cc_CCSD(ks)), is_err(ci_CISD(ks)))
cc2 <- cc_CCSD(ks$to_hf()); cc2$kernel(); stopifnot(cc2$e_corr < 0)
g <- grad_RKS(ks); de <- g$kernel(); stopifnot(identical(dim(de), c(2L, 3L)))
g2 <- grad_RHF(hf); stopifnot(identical(dim(g2$kernel()), c(2L, 3L)))
)---"
tests[["COMMON :: l"]] <- r"---(
stopifnot(gto_len_cart(0L) == 1, gto_len_cart(1L) == 3, gto_len_cart(2L) == 6)
stopifnot(identical(dim(gto_cart2sph(2L)), c(6L, 5L)), identical(dim(gto_cart2sph(1L)), c(3L, 3L)))
stopifnot(gto_len_spinor(2L, 0L) == 10)
stopifnot(identical(dim(gto_sph2spinor_l(1L)[[1]]), c(3L, 6L)))
)---"
tests[["COMMON :: kappa"]] <- r"---(
l <- 1L
stopifnot(gto_len_spinor(l, 0L) == 4 * l + 2)   # j = 1/2 and 3/2
stopifnot(gto_len_spinor(l, -2L) == 2 * l + 2)  # j = l + 1/2 = 3/2
stopifnot(gto_len_spinor(l, 1L) == 2 * l)       # j = l - 1/2 = 1/2
stopifnot(ncol(gto_sph2spinor_kappa(-2L, l)[[1]]) == 4, ncol(gto_sph2spinor_kappa(1L, l)[[1]]) == 2,
          ncol(gto_sph2spinor_kappa(0L, l)[[1]]) == 6)
stopifnot(ncol(gto_cart2spinor_kappa(-2L, l)[[1]]) == 4, ncol(gto_cart2spinor_kappa(1L, l)[[1]]) == 2)
)---"
tests[["COMMON :: gpname"]] <- r"---(
mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", symmetry = TRUE, verbose = 0)
b <- symm_symm_adapted_basis(mol, "C2v"); stopifnot(all(unlist(b[[2]]) %in% 0:3), sum(sapply(b[[1]], ncol)) == 7)
n2 <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", symmetry = TRUE, verbose = 0)
b2 <- symm_symm_adapted_basis(n2, "D2h"); stopifnot(all(unlist(b2[[2]]) %in% 0:7), sum(sapply(b2[[1]], ncol)) == 10)
stopifnot(identical(as.integer(symm_get_subgroup("D2h", diag(3))[[1]] == "D2h"), 1L))
stopifnot(symm_linearmole_irrep_symb2id("Dooh", "A1u") == 5, symm_linearmole_irrep_id2symb("Dooh", 5L) == "A1u")
)---"
tests[["COMMON :: orbsym"]] <- r"---(
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", symmetry = TRUE, verbose = 0)
cs <- do.call(cbind, mol$symm_orb)
orbsym <- symm_label_orb_symm(mol, mol$irrep_id, mol$symm_orb, cs)
stopifnot(all(orbsym %in% mol$irrep_id), length(orbsym) == ncol(cs))
h <- t(cs) %*% mol$intor("int1e_kin") %*% cs
r <- symm_eigh(h, orbsym)
stopifnot(isTRUE(all.equal(sort(as.vector(r[[1]])), sort(eigen(h, symmetric = TRUE)$values))))
stopifnot(identical(as.integer(symm_route(orbsym[1], 1L, orbsym)), 0L))
)---"
tests[["pyscf.gto.bse_predefined_ecp :: basis_name"]] <- r"---(
r <- gto_bse_predefined_ecp("def2-svp", c("I", "H"))
stopifnot(r[[1]] == "def2-SVP")
r0 <- gto_bse_predefined_ecp(1, "I")
stopifnot(is.list(r0), length(r0) == 2, is.null(r0[[1]]), is.null(r0[[2]]))
)---"
tests[["pyscf.gto.bse_predefined_ecp :: elements"]] <- r"---(
a <- gto_bse_predefined_ecp("def2-svp", c("I", "H"))
b <- gto_bse_predefined_ecp("def2-svp", c(53, 1))
d <- gto_bse_predefined_ecp("def2-svp", "I")
stopifnot(a[[1]] == "def2-SVP", b[[1]] == "def2-SVP", d[[1]] == "def2-SVP")
stopifnot(is.null(gto_bse_predefined_ecp("def2-svp", c("O", "H"))[[1]]))
)---"
tests[["pyscf.gto.cart2zmat :: coord"]] <- r"---(
x <- rbind(c(0, 1.889726124565, 0), c(0, 0, -1.889726124565),
           c(1.889726124565, -1.889726124565, 0), c(1.889726124565, 0, 1.133835674739))
z <- strsplit(gto_cart2zmat(x), "\n")[[1]]
stopifnot(length(z) == 4, z[1] == "1")
stopifnot(abs(as.numeric(strsplit(z[2], " ")[[1]][2]) - sqrt(sum((x[2, ] - x[1, ])^2))) < 1e-10)
)---"
tests[["pyscf.gto.conc_env :: atm1"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.conc_env :: bas1"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.conc_env :: env1"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.conc_env :: atm2"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.conc_env :: bas2"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.conc_env :: env2"]] <- r"---(mol1 <- gto_M(atom = "H 0 1 0; H 0 0 1", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0", basis = "sto-3g", verbose = 0)
r <- gto_conc_env(mol1$`_atm`, mol1$`_bas`, mol1$`_env`, mol2$`_atm`, mol2$`_bas`, mol2$`_env`)
m3 <- gto_conc_mol(mol1, mol2)
stopifnot(nrow(r[[1]]) == 3, nrow(r[[2]]) == nrow(mol1$`_bas`) + nrow(mol2$`_bas`))
stopifnot(length(r[[3]]) == length(mol1$`_env`) + length(mol2$`_env`))
stopifnot(all(r[[1]] == m3$`_atm`), all(r[[2]] == m3$`_bas`), isTRUE(all.equal(as.vector(r[[3]]), as.vector(m3$`_env`))))
)---"
tests[["pyscf.gto.contract :: basis"]] <- r"---(
he <- gto_load("sto3g", "He")
b <- gto_contract(gto_uncontract(he))
stopifnot(length(b) == 1, b[[1]][[1]] == 0, length(b[[1]]) == 4, length(b[[1]][[2]]) == 4)
b2 <- gto_contract(list(list(0L, c(6.36, 1)), list(0L, c(1.15, 1))))
stopifnot(length(b2) == 1, is.integer(b2[[1]][[1]]))
m <- gto_M(atom = "He 0 0 0", basis = list(He = b2), verbose = 0)
stopifnot(m$nao_nr() == 2)
)---"
tests[["pyscf.gto.expand_etbs :: etbs"]] <- r"---(is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

b <- gto_expand_etbs(list(list(0L, 2L, 1.5, 2), list(1L, 2L, 1, 2)))
stopifnot(length(b) == 4)
ls <- sapply(b, function(s) s[[1]]); ex <- sapply(b, function(s) s[[2]][[1]])
stopifnot(all(ls == c(0, 0, 1, 1)), isTRUE(all.equal(sort(ex[1:2]), c(1.5, 3))), isTRUE(all.equal(sort(ex[3:4]), c(1, 2))))
stopifnot(is_err(gto_expand_etbs(list(list(0, 2, 1.5, 2)))))
m <- gto_M(atom = "He 0 0 0", basis = list(He = b), verbose = 0); stopifnot(m$nao_nr() == 2 + 6)
)---"
tests[["pyscf.gto.format_ecp :: ecp_tab"]] <- r"---(
e <- gto_format_ecp(list(I = "lanl2dz"))
stopifnot(identical(names(e), "I"), e[["I"]][[1]] == 46)
e2 <- gto_format_ecp(list(I = e[["I"]]))
stopifnot(identical(e2[["I"]], e[["I"]]))
stopifnot(identical(names(gto_format_ecp(list(I1 = "lanl2dz"))), "I1"))
mol <- gto_M(atom = "I 0 0 0; I 0 0 2.67", basis = "lanl2dz", ecp = list(I = "lanl2dz"), verbose = 0)
stopifnot(mol$nelectron == 2 * (53 - 46))
)---"
tests[["pyscf.gto.eval_gto :: ao_loc"]] <- r"---(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)

coords <- rbind(c(0, 0, 0.1), c(0.2, 0.1, 0.5))
a0 <- gto_eval_gto(mol, "GTOval_sph", coords)
a1 <- gto_eval_gto(mol, "GTOval_sph", coords, ao_loc = mol$ao_loc_nr())
stopifnot(isTRUE(all.equal(a0, a1)), identical(dim(a0), c(2L, 2L)))
s0 <- gto_eval_gto(mol, "GTOval_spinor", coords)
s1 <- gto_eval_gto(mol, "GTOval_spinor", coords, ao_loc = mol$ao_loc_2c())
stopifnot(isTRUE(all.equal(s0, s1)), dim(s0)[3] == mol$nao_2c())
)---"
tests[["pyscf.gto.from_zmatrix :: atomstr"]] <- r"---(
a <- gto_from_zmatrix("O; H 1 0.96; H 1 0.96 2 104.5")
xyz <- t(sapply(a, function(x) x[[2]]))
stopifnot(length(a) == 3, a[[1]][[1]] == "O", a[[3]][[1]] == "H")
v1 <- xyz[2, ] - xyz[1, ]; v2 <- xyz[3, ] - xyz[1, ]
stopifnot(abs(sqrt(sum(v1^2)) - 0.96) < 1e-10, abs(sqrt(sum(v2^2)) - 0.96) < 1e-10)
stopifnot(abs(acos(sum(v1 * v2) / 0.96^2) * 180 / pi - 104.5) < 1e-8)
b <- gto_from_zmatrix("H\nH 1 2.67247631453057\nH 1 4.22555607338457 2 50.7684795164077\nH 1 2.90305235726773 2 79.3904651036893 3 6.20854462618583")
stopifnot(isTRUE(all.equal(as.vector(b[[4]][[2]]), c(0.53449526, 0.30859098, 2.83668811), tolerance = 1e-7)))
)---"
tests[["pyscf.gto.gaussian_int :: n"]] <- r"---(
for (n in 0:4) stopifnot(abs(gto_gaussian_int(n, 1.3) - integrate(function(x) x^n * exp(-1.3 * x^2), 0, Inf)$value) < 1e-7)
)---"
tests[["pyscf.gto.gaussian_int :: alpha"]] <- r"---(
for (a in c(0.5, 2, 10)) stopifnot(abs(gto_gaussian_int(2, a) - integrate(function(x) x^2 * exp(-a * x^2), 0, Inf)$value) < 1e-7)
stopifnot(abs(gto_gaussian_int(0, 1) - sqrt(pi) / 2) < 1e-12)
)---"
tests[["pyscf.gto.is_au :: unit"]] <- r"---(
stopifnot(gto_is_au("Bohr"), gto_is_au("bohr"), gto_is_au("AU"), gto_is_au("au"))
stopifnot(!gto_is_au("Angstrom"), !gto_is_au("angstrom"), !gto_is_au("A"))
)---"
tests[["pyscf.gto.load_ecp :: filename_or_basisname"]] <- r"---(gb <- pyscf_import("gto")$basis
f <- file.path(dirname(gb$`__file__`), "lanl2dz.dat")
stopifnot(file.exists(f))
e1 <- gto_load_ecp("lanl2dz", "I"); e2 <- gto_load_ecp(f, "I")
stopifnot(e1[[1]] == 46, identical(e1, e2))
)---"
tests[["pyscf.gto.load_ecp :: symb"]] <- r"---(gb <- pyscf_import("gto")$basis
f <- file.path(dirname(gb$`__file__`), "lanl2dz.dat")
stopifnot(file.exists(f))
e1 <- gto_load_ecp("lanl2dz", "I"); e2 <- gto_load_ecp(f, "I")
stopifnot(e1[[1]] == 46, identical(e1, e2))

stopifnot(gto_load_ecp("lanl2dz", "Br")[[1]] == 28)
)---"
tests[["pyscf.gto.loads :: molstr"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)

m2 <- gto_loads(mol$dumps())
stopifnot(m2$natm == mol$natm, m2$nao_nr() == mol$nao_nr(), abs(m2$energy_nuc() - mol$energy_nuc()) < 1e-12)
stopifnot(isTRUE(all.equal(m2$atom_coords(), mol$atom_coords())))
)---"
tests[["pyscf.gto.uncontracted_basis :: _basis"]] <- r"---(
mol <- gto_M(atom = "He 0 0 0", basis = "sto-3g", verbose = 0)
u <- gto_uncontracted_basis(mol$`_basis`[["He"]])
stopifnot(length(u) == 3, all(sapply(u, function(s) s[[1]]) == 0), all(sapply(u, function(s) s[[2]][[2]]) == 1))
u2 <- gto_uncontracted_basis(gto_load("sto3g", "He"))
stopifnot(isTRUE(all.equal(sapply(u, function(s) s[[2]][[1]]), sapply(u2, function(s) s[[2]][[1]]))))
)---"
tests[["pyscf.gto.unpack :: moldic"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)

d <- mol$pack(); stopifnot(is.list(d), all(c("atom", "basis", "charge", "spin") %in% names(d)))
m2 <- gto_unpack(d); m2$build()
stopifnot(m2$natm == 3, m2$nao_nr() == mol$nao_nr(), abs(m2$energy_nuc() - mol$energy_nuc()) < 1e-10)
)---"
tests[["pyscf.scf.mom_occ_ :: mf"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)
mf0 <- scf_UHF(mol); mf0$kernel()
setocc <- mf0$mo_occ; setocc[1, 5:6] <- c(0, 1)   # alpha HOMO -> LUMO
mf <- scf_UHF(mol)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

r <- scf_mom_occ_(mf, mf0$mo_coeff, setocc)
stopifnot(same_obj(r, mf))
mf$kernel(dm0 = mf0$make_rdm1(mf0$mo_coeff, setocc))
stopifnot(mf$e_tot > mf0$e_tot + 0.1, sum(mf$mo_occ[1, ]) == 5, sum(mf$mo_occ[2, ]) == 5)
ro <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
mr <- scf_ROHF(ro); mr$kernel(); so <- rbind(c(1,1,1,1,1,0,0), c(1,1,1,1,0,0,0))
stopifnot(same_obj(scf_mom_occ_(mr, mr$mo_coeff, so), mr))
mg <- scf_GHF(mol); mg$kernel(); stopifnot(same_obj(scf_mom_occ_(mg, mg$mo_coeff, mg$mo_occ), mg))
)---"
tests[["pyscf.scf.mom_occ_ :: occorb"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)
mf0 <- scf_UHF(mol); mf0$kernel()
setocc <- mf0$mo_occ; setocc[1, 5:6] <- c(0, 1)   # alpha HOMO -> LUMO
mf <- scf_UHF(mol)

scf_mom_occ_(mf, list(mf0$mo_coeff[1, , ], mf0$mo_coeff[2, , ]), setocc)
mf$kernel(dm0 = mf0$make_rdm1(mf0$mo_coeff, setocc)); e1 <- mf$e_tot
mf2 <- scf_UHF(mol); scf_mom_occ_(mf2, mf0$mo_coeff, setocc)
mf2$kernel(dm0 = mf0$make_rdm1(mf0$mo_coeff, setocc))
stopifnot(abs(e1 - mf2$e_tot) < 1e-8, e1 > mf0$e_tot)
ro <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
mr <- scf_ROHF(ro); mr$kernel(); so <- rbind(c(1,1,1,1,1,0,0), c(1,1,1,1,0,0,0))
scf_mom_occ_(mr, mr$mo_coeff, so); mr$kernel(); stopifnot(all(mr$mo_occ == c(2,2,2,2,1,0,0)))
)---"
tests[["pyscf.scf.mom_occ_ :: setocc"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)
mf0 <- scf_UHF(mol); mf0$kernel()
setocc <- mf0$mo_occ; setocc[1, 5:6] <- c(0, 1)   # alpha HOMO -> LUMO
mf <- scf_UHF(mol)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

stopifnot(is.matrix(setocc), nrow(setocc) == 2)
stopifnot(is_err(scf_mom_occ_(mf, mf0$mo_coeff, list(setocc[1, ], setocc[2, ]))))
scf_mom_occ_(mf, mf0$mo_coeff, setocc)
mf$kernel(dm0 = mf0$make_rdm1(mf0$mo_coeff, setocc))
stopifnot(sum(mf$mo_occ[1, ]) == 5, mf$e_tot > mf0$e_tot + 0.1)
S <- mol$intor("int1e_ovlp"); ca <- mf$mo_coeff[1, , mf$mo_occ[1, ] > 0]; c0 <- mf0$mo_coeff[1, , setocc[1, ] > 0]
stopifnot(min(svd(t(c0) %*% S %*% ca)$d) > 0.9)
ro <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", charge = 1, spin = 1, verbose = 0)
mr <- scf_ROHF(ro); mr$kernel()
stopifnot(is_err(scf_mom_occ_(mr, mr$mo_coeff, rbind(c(1,1,1,1,1,0,0), c(1,1,1,1,1,0,0)))))
mg <- scf_GHF(mol); mg$kernel(); occ <- mg$mo_occ; stopifnot(length(dim(occ)) <= 1, length(occ) == 2 * mol$nao_nr())
scf_mom_occ_(mg, mg$mo_coeff, occ); mg$kernel(); stopifnot(sum(mg$mo_occ) == 10)
)---"
tests[["pyscf.scf.smearing :: sigma"]] <- r"---(h2 <- gto_M(atom = "H 0 0 0; H 0 0 3.0", basis = "sto-3g", verbose = 0)

s <- scf_smearing(scf_RHF(h2), sigma = 0.05); s$kernel()
stopifnot(all(s$mo_occ > 0.1), abs(sum(s$mo_occ) - 2) < 1e-8)
for (sg in list(0, NULL)) { s0 <- scf_smearing(scf_RHF(h2), sigma = sg); s0$kernel(); stopifnot(all(s0$mo_occ == c(2, 0))) }
s2 <- scf_smearing(scf_RHF(h2), sigma = 0.01); s2$kernel(); stopifnot(s2$mo_occ[2] < s$mo_occ[2])
)---"
tests[["pyscf.scf.smearing :: method"]] <- r"---(h2 <- gto_M(atom = "H 0 0 0; H 0 0 3.0", basis = "sto-3g", verbose = 0)

f <- scf_smearing(scf_RHF(h2), sigma = 0.05, method = "fermi"); f$kernel()
g <- scf_smearing(scf_RHF(h2), sigma = 0.05, method = "gaussian"); g$kernel()
o <- scf_smearing(scf_RHF(h2), sigma = 0.05, method = "other"); o$kernel()
stopifnot(abs(f$mo_occ[2] - g$mo_occ[2]) > 1e-3, isTRUE(all.equal(g$mo_occ, o$mo_occ, tolerance = 1e-6)))
e <- f$mo_energy; mu <- mean(e)  # check the Fermi-Dirac form with a fixed mu
ff <- scf_smearing(scf_RHF(h2), sigma = 0.05, mu0 = mu); ff$kernel()
stopifnot(isTRUE(all.equal(ff$mo_occ, 2 / (exp((ff$mo_energy - mu) / 0.05) + 1), tolerance = 1e-8)))
)---"
tests[["pyscf.scf.smearing :: mu0"]] <- r"---(h2 <- gto_M(atom = "H 0 0 0; H 0 0 3.0", basis = "sto-3g", verbose = 0)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

s <- scf_smearing(scf_RHF(h2), sigma = 0.05); s$kernel(); stopifnot(abs(sum(s$mo_occ) - 2) < 1e-8)
m <- scf_smearing(scf_RHF(h2), sigma = 0.05, mu0 = 0); m$kernel()
stopifnot(abs(sum(m$mo_occ) - 2) > 1e-3)
stopifnot(isTRUE(all.equal(m$mo_occ, 2 / (exp(m$mo_energy / 0.05) + 1), tolerance = 1e-8)))
u <- scf_smearing(scf_UHF(h2), sigma = 0.05, fix_spin = TRUE, mu0 = c(0, -0.5)); u$kernel()
oa <- as.vector(u$mo_occ[[1]]); ob <- as.vector(u$mo_occ[[2]])
stopifnot(isTRUE(all.equal(oa, 1 / (exp(u$mo_energy[1, ] / 0.05) + 1), tolerance = 1e-8)),
          isTRUE(all.equal(ob, 1 / (exp((u$mo_energy[2, ] + 0.5) / 0.05) + 1), tolerance = 1e-8)))
u2 <- scf_smearing(scf_UHF(h2), sigma = 0.05, mu0 = c(0, -0.5)); stopifnot(is_err(u2$kernel()))
)---"
tests[["pyscf.scf.smearing :: fix_spin"]] <- r"---(h2 <- gto_M(atom = "H 0 0 0; H 0 0 3.0", basis = "sto-3g", verbose = 0)

h2t <- gto_M(atom = "H 0 0 0; H 0 0 3.0", basis = "sto-3g", spin = 2, verbose = 0)
a <- scf_smearing(scf_UHF(h2t), sigma = 0.05, fix_spin = TRUE); a$kernel()
oa <- as.vector(a$mo_occ[[1]]); ob <- as.vector(a$mo_occ[[2]])
stopifnot(abs(sum(oa) - 2) < 1e-6, abs(sum(ob)) < 1e-6)
b <- scf_smearing(scf_UHF(h2t), sigma = 0.05, fix_spin = FALSE); b$kernel()
stopifnot(abs(sum(b$mo_occ) - 2) < 1e-6, abs(sum(b$mo_occ[1, ]) - 2) > 1e-3)
)---"
tests[["pyscf.scf.float_occ_ :: mf"]] <- r"---(same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

mol <- gto_M(atom = "O 0 0 0", basis = "sto-3g", spin = 0, verbose = 0)
mf <- scf_UHF(mol); r <- scf_float_occ_(mf)
stopifnot(same_obj(r, mf))
mf$kernel(); stopifnot(sum(mf$mo_occ) == 8, sum(mf$mo_occ[1, ]) - sum(mf$mo_occ[2, ]) == 2)
stopifnot(is_err(scf_float_occ_(scf_RHF(mol))))
)---"
tests[["pyscf.scf.project_dm_nr2nr :: mol1"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == mol1$nao_nr())
d2 <- scf_project_dm_nr2nr(mol1, dm, mol2)
stopifnot(nrow(d2) == mol2$nao_nr(), ncol(d2) == mol2$nao_nr())
stopifnot(abs(Re(sum(diag(d2 %*% mol2$intor("int1e_ovlp")))) - 2 * (mol1$nelectron == 2) - 10 * (mol1$nelectron == 10)) < 0.2)
d1 <- scf_project_dm_nr2nr(mol1, dm, mol1); stopifnot(max(Mod(d1 - dm)) < 1e-8)
)---"
tests[["pyscf.scf.project_dm_nr2nr :: mol2"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == mol1$nao_nr())
d2 <- scf_project_dm_nr2nr(mol1, dm, mol2)
stopifnot(nrow(d2) == mol2$nao_nr(), ncol(d2) == mol2$nao_nr())
stopifnot(abs(Re(sum(diag(d2 %*% mol2$intor("int1e_ovlp")))) - 2 * (mol1$nelectron == 2) - 10 * (mol1$nelectron == 10)) < 0.2)
d1 <- scf_project_dm_nr2nr(mol1, dm, mol1); stopifnot(max(Mod(d1 - dm)) < 1e-8)
)---"
tests[["pyscf.scf.project_dm_nr2nr :: dm1"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
d2 <- scf_project_dm_nr2nr(mol1, dm, mol2)
dd <- array(0, c(2, nrow(dm), ncol(dm))); if (is.complex(dm)) dd <- dd + 0i
dd[1, , ] <- dm / 2; dd[2, , ] <- dm / 2
r <- scf_project_dm_nr2nr(mol1, dd, mol2)
stopifnot(length(dim(r)) == 3, dim(r)[1] == 2, max(Mod(r[1, , ] - d2 / 2)) < 1e-10, max(Mod(r[2, , ] - d2 / 2)) < 1e-10)
)---"
tests[["pyscf.scf.project_dm_nr2r :: mol1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == mol1$nao_nr())
d2 <- scf_project_dm_nr2r(mol1, dm, mol2)
stopifnot(nrow(d2) == mol2$nao_2c(), ncol(d2) == mol2$nao_2c())
)---"
tests[["pyscf.scf.project_dm_nr2r :: mol2"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == mol1$nao_nr())
d2 <- scf_project_dm_nr2r(mol1, dm, mol2)
stopifnot(nrow(d2) == mol2$nao_2c(), ncol(d2) == mol2$nao_2c())
)---"
tests[["pyscf.scf.project_dm_nr2r :: dm1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
d2 <- scf_project_dm_nr2r(mol1, dm, mol2)
dd <- array(0, c(2, nrow(dm), ncol(dm))); if (is.complex(dm)) dd <- dd + 0i
dd[1, , ] <- dm / 2; dd[2, , ] <- dm / 2
r <- scf_project_dm_nr2r(mol1, dd, mol2)
stopifnot(length(dim(r)) == 3, dim(r)[1] == 2, max(Mod(r[1, , ] - d2 / 2)) < 1e-10, max(Mod(r[2, , ] - d2 / 2)) < 1e-10)
)---"
tests[["pyscf.scf.project_dm_r2r :: mol1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == 2 * mol1$nao_2c())
d2 <- scf_project_dm_r2r(mol1, dm, mol2)
stopifnot(nrow(d2) == 2 * mol2$nao_2c(), ncol(d2) == 2 * mol2$nao_2c())
d1 <- scf_project_dm_r2r(mol1, dm, mol1); stopifnot(max(Mod(d1 - dm)) < 1e-8)
)---"
tests[["pyscf.scf.project_dm_r2r :: mol2"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
stopifnot(nrow(dm) == 2 * mol1$nao_2c())
d2 <- scf_project_dm_r2r(mol1, dm, mol2)
stopifnot(nrow(d2) == 2 * mol2$nao_2c(), ncol(d2) == 2 * mol2$nao_2c())
d1 <- scf_project_dm_r2r(mol1, dm, mol1); stopifnot(max(Mod(d1 - dm)) < 1e-8)
)---"
tests[["pyscf.scf.project_dm_r2r :: dm1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); dm <- mf$make_rdm1()
d2 <- scf_project_dm_r2r(mol1, dm, mol2)
dd <- array(0, c(2, nrow(dm), ncol(dm))); if (is.complex(dm)) dd <- dd + 0i
dd[1, , ] <- dm / 2; dd[2, , ] <- dm / 2
r <- scf_project_dm_r2r(mol1, dd, mol2)
stopifnot(length(dim(r)) == 3, dim(r)[1] == 2, max(Mod(r[1, , ] - d2 / 2)) < 1e-10, max(Mod(r[2, , ] - d2 / 2)) < 1e-10)
)---"
tests[["pyscf.scf.project_mo_nr2nr :: mol1"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2nr(mol1, mo, mol2)
stopifnot(nrow(c2) == mol2$nao_nr(), ncol(c2) == ncol(mo))
c1 <- scf_project_mo_nr2nr(mol1, mo, mol1); stopifnot(max(Mod(c1 - mo)) < 1e-8)
)---"
tests[["pyscf.scf.project_mo_nr2nr :: mol2"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2nr(mol1, mo, mol2)
stopifnot(nrow(c2) == mol2$nao_nr(), ncol(c2) == ncol(mo))
c1 <- scf_project_mo_nr2nr(mol1, mo, mol1); stopifnot(max(Mod(c1 - mo)) < 1e-8)
)---"
tests[["pyscf.scf.project_mo_nr2nr :: mo1"]] <- r"---(mol1 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2nr(mol1, mo, mol2)
r <- scf_project_mo_nr2nr(mol1, list(mo, mo[, 1:2, drop = FALSE]), mol2)
stopifnot(is.list(r), length(r) == 2, max(Mod(r[[1]] - c2)) < 1e-10, ncol(r[[2]]) == 2,
          max(Mod(r[[2]] - c2[, 1:2])) < 1e-10)
)---"
tests[["pyscf.scf.project_mo_nr2r :: mol1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2r(mol1, mo, mol2)
stopifnot(nrow(c2) == mol2$nao_2c(), ncol(c2) == ncol(mo))
)---"
tests[["pyscf.scf.project_mo_nr2r :: mol2"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2r(mol1, mo, mol2)
stopifnot(nrow(c2) == mol2$nao_2c(), ncol(c2) == ncol(mo))
)---"
tests[["pyscf.scf.project_mo_nr2r :: mo1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_nr2r(mol1, mo, mol2)
r <- scf_project_mo_nr2r(mol1, list(mo, mo[, 1:2, drop = FALSE]), mol2)
stopifnot(is.list(r), length(r) == 2, max(Mod(r[[1]] - c2)) < 1e-10, ncol(r[[2]]) == 2,
          max(Mod(r[[2]] - c2[, 1:2])) < 1e-10)
)---"
tests[["pyscf.scf.project_mo_r2r :: mol1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_r2r(mol1, mo, mol2)
stopifnot(nrow(c2) == 2 * mol2$nao_2c(), ncol(c2) == ncol(mo))
c1 <- scf_project_mo_r2r(mol1, mo, mol1); stopifnot(max(Mod(c1 - mo)) < 1e-8)
)---"
tests[["pyscf.scf.project_mo_r2r :: mol2"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_r2r(mol1, mo, mol2)
stopifnot(nrow(c2) == 2 * mol2$nao_2c(), ncol(c2) == ncol(mo))
c1 <- scf_project_mo_r2r(mol1, mo, mol1); stopifnot(max(Mod(c1 - mo)) < 1e-8)
)---"
tests[["pyscf.scf.project_mo_r2r :: mo1"]] <- r"---(mol1 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
mol2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "6-31g", verbose = 0)
mf <- scf_DHF(mol1); mf$kernel(); mo <- mf$mo_coeff
c2 <- scf_project_mo_r2r(mol1, mo, mol2)
r <- scf_project_mo_r2r(mol1, list(mo, mo[, 1:2, drop = FALSE]), mol2)
stopifnot(is.list(r), length(r) == 2, max(Mod(r[[1]] - c2)) < 1e-10, ncol(r[[2]]) == 2,
          max(Mod(r[[2]] - c2[, 1:2])) < 1e-10)
)---"
tests[["pyscf.dft.original_becke :: g"]] <- r"---(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)

stopifnot(is.null(dft_original_becke(c(-0.5, 0, 0.5))))
mf <- dft_RKS(mol)
stopifnot(same_obj(mf$grids$becke_scheme, pyscf_import("dft")$gen_grid$original_becke))
mf$grids$build(); w1 <- mf$grids$weights
mf2 <- dft_RKS(mol); mf2$grids$becke_scheme <- pyscf_import("dft")$gen_grid$becke_lko; mf2$grids$build()
stopifnot(length(w1) > 0, abs(sum(w1) - sum(mf2$grids$weights)) > 0)
)---"
tests[["pyscf.dft.stratmann :: g"]] <- r"---(
g <- c(-1, -0.64, -0.3, 0, 0.3, 0.64, 1)
s <- dft_stratmann(g)
stopifnot(length(s) == length(g), s[1] == -1, s[2] == -1, s[6] == 1, s[7] == 1, s[4] == 0)
stopifnot(isTRUE(all.equal(s[3], -s[5])), all(abs(s) <= 1))
m <- 0.3 / 0.64; stopifnot(abs(s[5] - (m * (35 + m^2 * (-35 + m^2 * (21 - 5 * m^2)))) / 16) < 1e-12)
)---"
tests[["pyscf.lo.lowdin :: s"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)

S <- mol$intor("int1e_ovlp"); X <- lo_lowdin(S)
stopifnot(isTRUE(all.equal(X, t(X))), max(abs(X %*% S %*% X - diag(nrow(S)))) < 1e-10)
e <- eigen(S, symmetric = TRUE); stopifnot(max(abs(X - e$vectors %*% diag(1 / sqrt(e$values)) %*% t(e$vectors))) < 1e-10)
)---"
tests[["pyscf.md.set_seed :: seed"]] <- r"---(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)

md <- pyscf_import("md")
md_set_seed(7L); a <- md$rng$normal(); md_set_seed(7L); b <- md$rng$normal(); md_set_seed(8L); d <- md$rng$normal()
stopifnot(a == b, a != d)
mb <- md$distributions$MaxwellBoltzmannVelocity
md_set_seed(7L); v1 <- mb(mol, rng = md$rng); md_set_seed(7L); v2 <- mb(mol, rng = md$rng)
stopifnot(identical(v1, v2))
md_set_seed(7L); w1 <- mb(mol); md_set_seed(7L); w2 <- mb(mol)
stopifnot(!identical(w1, w2))
)---"
tests[["pyscf.qmmm.qmmm_grad_for_scf :: scf_grad"]] <- r"---(mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
same_obj <- function(a, b) reticulate::py_id(a) == reticulate::py_id(b)
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

mf <- qmmm_mm_charge(scf_RHF(mol), rbind(c(0, 0, 5)), c(0.5)); mf$kernel()
g0 <- grad_RHF(mf); stopifnot(!("pyscf.qmmm.itrf.QMMMGrad" %in% class(g0)))
g <- qmmm_qmmm_grad_for_scf(g0); stopifnot("pyscf.qmmm.itrf.QMMMGrad" %in% class(g))
de <- g$kernel(); de0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()
stopifnot(identical(dim(de), c(2L, 3L)), max(abs(de - de0)) > 1e-4)
gn <- mf$nuc_grad_method(); stopifnot(same_obj(qmmm_qmmm_grad_for_scf(gn), gn))
stopifnot(is_err(qmmm_qmmm_grad_for_scf(scf_RHF(mol)$nuc_grad_method())))
)---"
tests[["pyscf.symm.alias_axes :: axes"]] <- r"---(ax <- rbind(c(0, 0, 1), c(1, 0, 0), c(0, 1, 0))
r <- symm_alias_axes(ax, diag(3))
stopifnot(isTRUE(all.equal(r, diag(3))), det(r) > 0)
ax2 <- rbind(c(0, 1, 0), c(1, 0, 0), c(0, 0, 1))   # left-handed
r2 <- symm_alias_axes(ax2, diag(3)); stopifnot(det(r2) > 0)
ref <- rbind(c(0, 0, 1), c(0, 1, 0), c(1, 0, 0))
r3 <- symm_alias_axes(diag(3), ref); stopifnot(all(r3[3, ] == ref[3, ]), det(r3) > 0)
)---"
tests[["pyscf.symm.alias_axes :: ref"]] <- r"---(ax <- rbind(c(0, 0, 1), c(1, 0, 0), c(0, 1, 0))
r <- symm_alias_axes(ax, diag(3))
stopifnot(isTRUE(all.equal(r, diag(3))), det(r) > 0)
ax2 <- rbind(c(0, 1, 0), c(1, 0, 0), c(0, 0, 1))   # left-handed
r2 <- symm_alias_axes(ax2, diag(3)); stopifnot(det(r2) > 0)
ref <- rbind(c(0, 0, 1), c(0, 1, 0), c(1, 0, 0))
r3 <- symm_alias_axes(diag(3), ref); stopifnot(all(r3[3, ] == ref[3, ]), det(r3) > 0)
)---"
tests[["pyscf.symm.eigh :: h"]] <- r"---(
mol <- gto_M(atom = "H 0 0 0; H 0 0 1", basis = "cc-pvdz", symmetry = TRUE, verbose = 0)
cs <- do.call(cbind, mol$symm_orb)
h <- t(cs) %*% mol$intor("int1e_nuc") %*% cs
orbsym <- symm_label_orb_symm(mol, mol$irrep_id, mol$symm_orb, cs)
r <- symm_eigh(h, orbsym)
stopifnot(isTRUE(all.equal(sort(as.vector(r[[1]])), sort(eigen(h, symmetric = TRUE)$values))))
stopifnot(abs(min(r[[1]]) - (-4.50766885)) < 1e-6)
stopifnot(max(abs(h %*% r[[2]] - r[[2]] %*% diag(r[[1]]))) < 1e-10)
)---"
tests[["pyscf.symm.is_identical_geometry :: coords1"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
x <- mol$atom_coords(); q <- mol$atom_charges()
stopifnot(symm_is_identical_geometry(x, x[c(1, 3, 2), ], q))
y <- x; y[2, 1] <- y[2, 1] + 0.1; stopifnot(!symm_is_identical_geometry(x, y, q))
stopifnot(!symm_is_identical_geometry(x, x[1:2, ], q))
)---"
tests[["pyscf.symm.is_identical_geometry :: coords2"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
x <- mol$atom_coords(); q <- mol$atom_charges()
stopifnot(symm_is_identical_geometry(x, x[c(1, 3, 2), ], q))
y <- x; y[2, 1] <- y[2, 1] + 0.1; stopifnot(!symm_is_identical_geometry(x, y, q))
stopifnot(!symm_is_identical_geometry(x, x[1:2, ], q))
)---"
tests[["pyscf.symm.is_identical_geometry :: weights"]] <- r"---(mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
x <- mol$atom_coords(); q <- mol$atom_charges()
stopifnot(symm_is_identical_geometry(x, x[c(1, 3, 2), ], q))
y <- x; y[2, 1] <- y[2, 1] + 0.1; stopifnot(!symm_is_identical_geometry(x, y, q))
stopifnot(!symm_is_identical_geometry(x, x[1:2, ], q))
is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

stopifnot(!symm_is_identical_geometry(x, x[c(2, 1, 3), ], q))
stopifnot(symm_is_identical_geometry(x, x[c(2, 1, 3), ], as.array(c(1, 1, 1))))
stopifnot(is_err(symm_is_identical_geometry(x, x, c(1, 1, 1))))
)---"
tests[["pyscf.symm.linearmole_symm_descent :: gpname"]] <- r"---(is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

id <- symm_linearmole_irrep_symb2id("Dooh", "E1ux")
stopifnot(symm_linearmole_symm_descent("Dooh", id) == id %% 10)
stopifnot(symm_linearmole_symm_descent("Coov", 12L) == 2)
stopifnot(is_err(symm_linearmole_symm_descent("D2h", 1L)))
)---"
tests[["pyscf.symm.linearmole_symm_descent :: irrep_id"]] <- r"---(is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

id <- symm_linearmole_irrep_symb2id("Dooh", "E2gx")
d <- symm_linearmole_symm_descent("Dooh", id)
stopifnot(id == 10, d == 0, symm_irrep_id2name("D2h", d) == "Ag")
stopifnot(symm_irrep_id2name("D2h", symm_linearmole_symm_descent("Dooh", symm_linearmole_irrep_symb2id("Dooh", "E1ux"))) == "B3u")
stopifnot(is_err(symm_linearmole_symm_descent("Dooh", c(13L, 2L))))
)---"
tests[["pyscf.symm.rotation_mat :: vec"]] <- r"---(R <- symm_rotation_mat(c(0, 0, 1), pi / 2)
stopifnot(max(abs(R %*% c(1, 0, 0) - c(0, 1, 0))) < 1e-12, max(abs(R %*% t(R) - diag(3))) < 1e-12)
stopifnot(max(abs(symm_rotation_mat(c(0, 0, 5), pi / 2) - R)) < 1e-12)
R2 <- symm_rotation_mat(c(1, 1, 1), 2 * pi / 3); stopifnot(max(abs(R2 %*% c(1, 0, 0) - c(0, 1, 0))) < 1e-12)
)---"
tests[["pyscf.symm.rotation_mat :: theta"]] <- r"---(R <- symm_rotation_mat(c(0, 0, 1), pi / 2)
stopifnot(max(abs(R %*% c(1, 0, 0) - c(0, 1, 0))) < 1e-12, max(abs(R %*% t(R) - diag(3))) < 1e-12)
stopifnot(max(abs(symm_rotation_mat(c(0, 0, 5), pi / 2) - R)) < 1e-12)
R2 <- symm_rotation_mat(c(1, 1, 1), 2 * pi / 3); stopifnot(max(abs(R2 %*% c(1, 0, 0) - c(0, 1, 0))) < 1e-12)

stopifnot(max(abs(symm_rotation_mat(c(1, 0, 0), pi) %*% c(0, 1, 0) - c(0, -1, 0))) < 1e-12)
)---"
tests[["pyscf.symm.route :: target"]] <- r"---(orbsym <- c(0L, 1L, 2L, 3L)
r <- symm_route(3L, 2L, orbsym)
stopifnot(identical(as.integer(r), c(0L, 3L)), bitwXor(orbsym[r[1] + 1], orbsym[r[2] + 1]) == 3)
r3 <- symm_route(0L, 3L, orbsym); stopifnot(length(r3) == 3, Reduce(bitwXor, orbsym[r3 + 1]) == 0)
stopifnot(length(symm_route(5L, 2L, orbsym)) == 0)
)---"
tests[["pyscf.symm.route :: nelec"]] <- r"---(orbsym <- c(0L, 1L, 2L, 3L)
r <- symm_route(3L, 2L, orbsym)
stopifnot(identical(as.integer(r), c(0L, 3L)), bitwXor(orbsym[r[1] + 1], orbsym[r[2] + 1]) == 3)
r3 <- symm_route(0L, 3L, orbsym); stopifnot(length(r3) == 3, Reduce(bitwXor, orbsym[r3 + 1]) == 0)
stopifnot(length(symm_route(5L, 2L, orbsym)) == 0)

stopifnot(length(symm_route(1L, 1L, orbsym)) == 1, length(symm_route(2L, 3L, orbsym)) == 3)
)---"
tests[["pyscf.symm.std_symb :: gpname"]] <- r"---(
stopifnot(symm_std_symb("d2h") == "D2h", symm_std_symb("D2H") == "D2h", symm_std_symb("dooh") == "Dooh",
          symm_std_symb("c2v") == "C2v")
)---"
tests[["pyscf.symm.symm_identical_atoms :: atoms"]] <- r"---(is_err <- function(expr) inherits(tryCatch(expr, error = function(e) e), "error")

mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", symmetry = TRUE, verbose = 0)
a <- mol$`_atom`; stopifnot(is.list(a[[1]]), is.character(a[[1]][[1]]), length(a[[1]][[2]]) == 3)
r <- symm_symm_identical_atoms("C2v", a)
stopifnot(length(r) == 2, unlist(r[[1]]) == 0, all(unlist(r[[2]]) == c(1, 2)))
bad <- list(list("O", c(0, 0, 0)), list("H", c(0.59, 0.76, 0)), list("H", c(0.59, -0.76, 0)))
stopifnot(is_err(symm_symm_identical_atoms("C2v", bad)))
n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, verbose = 0)
stopifnot(length(symm_symm_identical_atoms("Dooh", n2$`_atom`)) == 1)
)---"
nfail <- 0L
for (nm in names(tests)) {
  env <- new.env(parent = globalenv())
  res <- tryCatch({ eval(parse(text = tests[[nm]]), envir = env); "PASS" },
                  error = function(e) paste("FAIL:", conditionMessage(e)))
  if (res != "PASS") nfail <- nfail + 1L
  cat(if (res == "PASS") "PASS" else res, nm, "\n")
}
cat(length(tests), "tests,", nfail, "failed\n")
if (nfail > 0) quit(status = 1)
