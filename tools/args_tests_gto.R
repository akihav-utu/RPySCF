# Tests of the RPySCF help texts in args_docs_gto.py (one block per python path / arg).
# Run with Rscript from a directory where RPySCF is installed in ./lib,
# or set the environment variable RPYSCF_LIB to that library path.
suppressPackageStartupMessages(library(RPySCF, lib.loc = Sys.getenv("RPYSCF_LIB", "lib")))
.fails <- character(0)
.t0 <- Sys.time()
.run <- function(path, arg, fn) {
  r <- tryCatch({ fn(); NULL }, error = function(e) conditionMessage(e))
  if (is.null(r)) cat("ok  ", path, arg, "\n")
  else { .fails <<- c(.fails, paste(path, arg, sep = " / ")); cat("FAIL", path, arg, ":", r, "\n") }
}

.run("pyscf.gto.M", "ecp", function() {
  w <- "Na 0 0 0; H 0 0 1.9"
  m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
  m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = "lanl2dz", verbose = 0)
  m2 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)
  stopifnot(m0$nelectron == 12, m1$nelectron == 2, m2$nelectron == 2,
            identical(names(m1$`_ecp`), "Na"))
  txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", sep = "\n")
  m3 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = gto_parse_ecp(txt)), verbose = 0)
  stopifnot(m3$nelectron == 2)
  r <- try(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", ecp = "gth-pade", verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  w2 <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m4 <- gto_M(atom = w2, basis = "gth-szv", ecp = list(H = "gth-pade"), pseudo = list(O = "gth-pade"), verbose = 0)
  stopifnot(m4$nelectron == 8, setequal(names(m4$pseudo), c("H", "O")))
})

.run("pyscf.gto.M", "pseudo", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m1 <- gto_M(atom = w, basis = "gth-szv", pseudo = "gth-pade", verbose = 0)
  stopifnot(m1$nelectron == 8, all(m1$atom_charges() == c(6, 1, 1)))
  m2 <- gto_M(atom = w, basis = "gth-szv", pseudo = list(O = "gth-pade"), verbose = 0)
  stopifnot(m2$nelectron == 8, all(m2$atom_charges() == c(6, 1, 1)))
  m3 <- gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = "lanl2dz", verbose = 0)
  stopifnot(m3$nelectron == 2, identical(names(m3$`_ecp`), "Na"))
  r <- try(gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = list(Na = "gth-pade"),
              ecp = list(Na = "lanl2dz"), verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.M", "symmetry_subgroup", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m1 <- gto_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m1$topgroup == "C2v", m1$groupname == "Cs")
  m2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "C2v", verbose = 0)
  stopifnot(m2$groupname == "C2v")
  m3 <- gto_M(atom = w, basis = "sto-3g", symmetry = "C2v", symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m3$groupname == "C2v")
  m4 <- gto_M(atom = w, basis = "sto-3g", symmetry = FALSE, symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m4$groupname == "C1")
  r <- try(gto_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "D2h", verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.M", "ecp", function() {
  w <- "Na 0 0 0; H 0 0 1.9"
  m0 <- pyscf_M(atom = w, basis = "lanl2dz", verbose = 0)
  m1 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = "lanl2dz", verbose = 0)
  m2 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)
  stopifnot(m0$nelectron == 12, m1$nelectron == 2, m2$nelectron == 2,
            identical(names(m1$`_ecp`), "Na"))
  txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", sep = "\n")
  m3 <- pyscf_M(atom = w, basis = "lanl2dz", ecp = list(Na = gto_parse_ecp(txt)), verbose = 0)
  stopifnot(m3$nelectron == 2)
  r <- try(pyscf_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", ecp = "gth-pade", verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  w2 <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m4 <- pyscf_M(atom = w2, basis = "gth-szv", ecp = list(H = "gth-pade"), pseudo = list(O = "gth-pade"), verbose = 0)
  stopifnot(m4$nelectron == 8, setequal(names(m4$pseudo), c("H", "O")))
})

.run("pyscf.M", "pseudo", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m1 <- pyscf_M(atom = w, basis = "gth-szv", pseudo = "gth-pade", verbose = 0)
  stopifnot(m1$nelectron == 8, all(m1$atom_charges() == c(6, 1, 1)))
  m2 <- pyscf_M(atom = w, basis = "gth-szv", pseudo = list(O = "gth-pade"), verbose = 0)
  stopifnot(m2$nelectron == 8, all(m2$atom_charges() == c(6, 1, 1)))
  m3 <- pyscf_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = "lanl2dz", verbose = 0)
  stopifnot(m3$nelectron == 2, identical(names(m3$`_ecp`), "Na"))
  r <- try(pyscf_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", pseudo = list(Na = "gth-pade"),
              ecp = list(Na = "lanl2dz"), verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.M", "symmetry_subgroup", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  m1 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m1$topgroup == "C2v", m1$groupname == "Cs")
  m2 <- pyscf_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "C2v", verbose = 0)
  stopifnot(m2$groupname == "C2v")
  m3 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = "C2v", symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m3$groupname == "C2v")
  m4 <- pyscf_M(atom = w, basis = "sto-3g", symmetry = FALSE, symmetry_subgroup = "Cs", verbose = 0)
  stopifnot(m4$groupname == "C1")
  r <- try(pyscf_M(atom = w, basis = "sto-3g", symmetry = TRUE, symmetry_subgroup = "D2h", verbose = 0), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.format_basis", "sort_basis", function() {
  b <- list(H = list(list(1L, c(1.0, 1.0)), list(0L, c(0.5, 1.0))))
  s <- gto_format_basis(b)
  u <- gto_format_basis(b, sort_basis = FALSE)
  stopifnot(s$H[[1]][[1]] == 0, s$H[[2]][[1]] == 1, u$H[[1]][[1]] == 1, u$H[[2]][[1]] == 0)
})

.run("pyscf.gto.basis.load", "optimize", function() {
  f <- tempfile(fileext = ".nw")
  writeLines(c("He    S", "  13.6267000  0.1752300", "  1.9993500  0.8934830", "  0.3829930  0.0000000",
               "He    S", "  13.6267000  0.0000000", "  1.9993500  0.0000000", "  0.3829930  1.0000000"), f)
  b1 <- gto_basis_load(f, "He", optimize = TRUE)
  b0 <- gto_basis_load(f, "He", optimize = FALSE)
  stopifnot(length(b1) == 1, length(b1[[1]]) == 4, length(b1[[1]][[2]]) == 3,
            length(b0) == 2, length(b0[[1]]) == 3, length(b0[[2]]) == 2)
  m1 <- gto_M(atom = "He 0 0 0", basis = list(He = b1), verbose = 0)
  m0 <- gto_M(atom = "He 0 0 0", basis = list(He = b0), verbose = 0)
  stopifnot(m1$nao_nr() == 2, m0$nao_nr() == 2)
})

.run("pyscf.gto.load", "optimize", function() {
  f <- tempfile(fileext = ".nw")
  writeLines(c("He    S", "  13.6267000  0.1752300", "  1.9993500  0.8934830", "  0.3829930  0.0000000",
               "He    S", "  13.6267000  0.0000000", "  1.9993500  0.0000000", "  0.3829930  1.0000000"), f)
  b1 <- gto_load(f, "He", optimize = TRUE)
  b0 <- gto_load(f, "He", optimize = FALSE)
  stopifnot(length(b1) == 1, length(b1[[1]]) == 4, length(b1[[1]][[2]]) == 3,
            length(b0) == 2, length(b0[[1]]) == 3, length(b0[[2]]) == 2)
  m1 <- gto_M(atom = "He 0 0 0", basis = list(He = b1), verbose = 0)
  m0 <- gto_M(atom = "He 0 0 0", basis = list(He = b0), verbose = 0)
  stopifnot(m1$nao_nr() == 2, m0$nao_nr() == 2)
})

.run("pyscf.gto.inter_distance", "coords", function() {
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  X <- matrix(c(0, 0, 0, 3, 4, 0, 0, 0, 1), ncol = 3, byrow = TRUE)
  d <- gto_inter_distance(h2, coords = X)
  stopifnot(all(dim(d) == c(3, 3)), abs(d[1, 2] - 5) < 1e-12, abs(d[1, 3] - 1) < 1e-12)
  d0 <- gto_inter_distance(h2)
  stopifnot(abs(d0[1, 2] - 0.74 / 0.52917721092) < 1e-6)
})

.run("pyscf.gto.ao_labels", "base", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
  l0 <- gto_ao_labels(mol, fmt = FALSE)
  l1 <- gto_ao_labels(mol, fmt = FALSE, base = 1L)
  stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
  s1 <- gto_ao_labels(mol, base = 1L)
  stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
})

.run("pyscf.gto.cart_labels", "base", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
  l0 <- gto_cart_labels(mol, fmt = FALSE)
  l1 <- gto_cart_labels(mol, fmt = FALSE, base = 1L)
  stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
  s1 <- gto_cart_labels(mol, base = 1L)
  stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
})

.run("pyscf.gto.sph_labels", "base", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
  l0 <- gto_spherical_labels(mol, fmt = FALSE)
  l1 <- gto_spherical_labels(mol, fmt = FALSE, base = 1L)
  stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
  s1 <- gto_spherical_labels(mol, base = 1L)
  stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
})

.run("pyscf.gto.spinor_labels", "base", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
  l0 <- gto_spinor_labels(mol, fmt = FALSE)
  l1 <- gto_spinor_labels(mol, fmt = FALSE, base = 1L)
  stopifnot(l0[[1]][[1]] == 0, l1[[1]][[1]] == 1, l0[[length(l0)]][[1]] == 2, l1[[length(l1)]][[1]] == 3)
  s1 <- gto_spinor_labels(mol, base = 1L)
  stopifnot(startsWith(s1[1], "1"), startsWith(s1[length(s1)], "3"))
})

.run("pyscf.gto.spinor_labels", "fmt", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  a <- gto_spinor_labels(mol)
  b <- gto_spinor_labels(mol, fmt = "%d-%s-%s-%s")
  f <- gto_spinor_labels(mol, fmt = FALSE)
  stopifnot(is.character(a), trimws(a[1]) == "0 H 1s1/2,-1/2", b[1] == "0-H-1s1/2--1/2",
            is.list(f), length(f) == 4, length(f[[1]]) == 4, f[[1]][[3]] == "1s1/2", f[[1]][[4]] == "-1/2")
})

.run("pyscf.gto.ao_loc_nr", "cart", function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
  a0 <- gto_ao_loc_nr(mol); a1 <- gto_ao_loc_nr(mol, cart = TRUE); a2 <- gto_ao_loc_nr(mol, cart = FALSE)
  stopifnot(tail(a0, 1) == 28, tail(a1, 1) == 30, all(a0 == a2))
  molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
  stopifnot(tail(gto_ao_loc_nr(molc), 1) == 30, tail(gto_ao_loc_nr(molc, cart = FALSE), 1) == 28)
})

.run("pyscf.gto.nao_nr", "cart", function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
  stopifnot(gto_nao_nr(mol) == 28, gto_nao_nr(mol, cart = TRUE) == 30, gto_nao_nr(mol, cart = FALSE) == 28)
  molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
  stopifnot(gto_nao_nr(molc) == 30, gto_nao_nr(molc, cart = FALSE) == 28)
})

.run("pyscf.gto.npgto_nr", "cart", function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
  n0 <- gto_npgto_nr(mol); n1 <- gto_npgto_nr(mol, cart = TRUE)
  stopifnot(n1 - n0 == 2, gto_npgto_nr(mol, cart = FALSE) == n0)
  molc <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", cart = TRUE, verbose = 0)
  stopifnot(gto_npgto_nr(molc) == n1)
})

.run("pyscf.gto.ao_rotation_matrix", "orientation", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "6-31g*", verbose = 0)
  th <- 0.4; ph <- 0.3
  Rz <- matrix(c(cos(th), sin(th), 0, -sin(th), cos(th), 0, 0, 0, 1), 3)
  Rx <- matrix(c(1, 0, 0, 0, cos(ph), sin(ph), 0, -sin(ph), cos(ph)), 3)
  R <- Rz %*% Rx
  u <- gto_ao_rotation_matrix(mol, R)
  newmol <- function(X) {
    xyz <- mol$atom_coords() %*% X
    atoms <- lapply(1:3, function(i) list(c("O", "H", "H")[i], xyz[i, ]))
    gto_M(atom = atoms, basis = "6-31g*", unit = "Bohr", verbose = 0)
  }
  molA <- newmol(R); molB <- newmol(t(R))
  S1 <- mol$intor("int1e_ovlp")
  stopifnot(all(dim(u) == c(18, 18)),
            max(abs(u %*% S1 %*% t(u) - molA$intor("int1e_ovlp"))) < 1e-10,
            max(abs(t(u) %*% S1 %*% u - molB$intor("int1e_ovlp"))) < 1e-10)
  mf <- scf_RHF(mol); mf$verbose <- 0L; e1 <- mf$kernel()
  dmA <- 2 * (u %*% mf$mo_coeff)[, 1:5] %*% t((u %*% mf$mo_coeff)[, 1:5])
  dmB <- 2 * (t(u) %*% mf$mo_coeff)[, 1:5] %*% t((t(u) %*% mf$mo_coeff)[, 1:5])
  mfA <- scf_RHF(molA); mfA$verbose <- 0L
  mfB <- scf_RHF(molB); mfB$verbose <- 0L
  stopifnot(abs(mfA$energy_tot(dmA) - e1) < 1e-8, abs(mfB$energy_tot(dmB) - e1) < 1e-8)
})

.run("pyscf.gto.aoslice_by_atom", "ao_loc", function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
  a <- gto_offset_nr_by_atom(mol)
  ac <- gto_offset_nr_by_atom(mol, ao_loc = gto_ao_loc_nr(mol, cart = TRUE))
  stopifnot(a[2, 4] == 28, ac[2, 4] == 30, ac[1, 4] == 15)
  v <- as.vector(gto_ao_loc_nr(mol, cart = TRUE))
  stopifnot(all(gto_offset_nr_by_atom(mol, ao_loc = v) == ac))   # plain vector accepted
  a2 <- gto_offset_nr_by_atom(mol, ao_loc = as.array(as.integer(v)))
  stopifnot(all(a2 == ac))
})

.run("pyscf.gto.atom_mass_list", "mass_table", function() {
  w <- "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587"
  mol <- gto_M(atom = w, basis = "sto-3g", verbose = 0)
  tab <- (0:118) * 2
  stopifnot(all(gto_atom_mass_list(mol, mass_table = tab) == c(16, 2, 2)),
            all(gto_atom_mass_list(mol, isotope_avg = TRUE, mass_table = tab) == c(16, 2, 2)))
  mol$nucprop <- list(H = list(mass = 3.5))
  stopifnot(all(gto_atom_mass_list(mol, mass_table = tab) == c(16, 3.5, 3.5)))
})

.run("pyscf.gto.atom_types", "atoms", function() {
  atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

  g <- gto_atom_types(atoms)
  stopifnot(setequal(names(g), c("H", "H1", "O")), all(unlist(g$H) == c(0, 3)), unlist(g$H1) == 1, unlist(g$O) == 2)
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  g2 <- gto_atom_types(mol$`_atom`)
  stopifnot(setequal(names(g2), c("O", "H")), all(unlist(g2$H) == c(1, 2)))
})

.run("pyscf.gto.atom_types", "basis", function() {
  atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

  g1 <- gto_atom_types(atoms, basis = list(H = "sto-3g", H1 = "sto-3g", O = "sto-3g"))
  stopifnot(setequal(names(g1), c("H", "O")), all(sort(unlist(g1$H)) == c(0, 1, 3)))
  g2 <- gto_atom_types(atoms, basis = list(H = "sto-3g", H1 = "6-31g", O = "sto-3g"))
  stopifnot(setequal(names(g2), c("H", "H1", "O")), unlist(g2$H1) == 1)
})

.run("pyscf.gto.atom_types", "magmom", function() {
  atoms <- list(list("H", c(0, 0, 0)), list("H1", c(0, 0, 1.4)), list("O", c(0, 1, 0)), list("H", c(0, 2, 0)))

  g <- gto_atom_types(atoms, magmom = c(1, 0, 0, -1))
  stopifnot(setequal(names(g), c("H_u", "H_d", "H1", "O")), unlist(g$H_u) == 0, unlist(g$H_d) == 3)
  g2 <- gto_atom_types(atoms, magmom = c(1, 0, 0, 1))
  stopifnot(setequal(names(g2), c("H", "H1", "O")))
  r <- try(gto_atom_types(atoms, magmom = c(2, 0, 0, -1)), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.cart2sph", "c_tensor", function() {
  set.seed(1)
  M <- matrix(rnorm(12), 2, 6)
  stopifnot(max(abs(gto_cart2sph(2L, c_tensor = M) - M %*% gto_cart2sph(2L))) < 1e-12,
            all(dim(gto_cart2sph(2L)) == c(6, 5)))
  P <- matrix(rnorm(6), 2, 3)
  stopifnot(max(abs(gto_cart2sph(1L, c_tensor = P) - P %*% gto_cart2sph(1L))) < 1e-12)
  ne <- gto_M(atom = "Ne 0 0 0", basis = "6-31g*", cart = TRUE, verbose = 0)
  lab <- gto_cart_labels(ne, fmt = FALSE)
  stopifnot(identical(sapply(tail(lab, 6), function(x) x[[4]]), c("xx", "xy", "xz", "yy", "yz", "zz")))
})

.run("pyscf.gto.classical_coulomb_energy", "charges", function() {
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 1.4", basis = "sto-3g", unit = "Bohr", verbose = 0)
  stopifnot(abs(gto_energy_nuc(h2) - 1 / 1.4) < 1e-12,
            abs(gto_energy_nuc(h2, charges = c(2, 3)) - 6 / 1.4) < 1e-12,
            gto_energy_nuc(gto_M(atom = "He 0 0 0", basis = "sto-3g", verbose = 0)) == 0)
  nah <- gto_M(atom = "Na 0 0 0; H 0 0 2", basis = "lanl2dz", ecp = list(Na = "lanl2dz"), unit = "Bohr", verbose = 0)
  stopifnot(abs(gto_energy_nuc(nah) - 1 * 1 / 2) < 1e-12)
})

.run("pyscf.gto.classical_coulomb_energy", "coords", function() {
  h2 <- gto_M(atom = "H 0 0 0; H 0 0 1.4", basis = "sto-3g", unit = "Bohr", verbose = 0)
  X <- matrix(c(0, 0, 0, 0, 0, 2), 2, byrow = TRUE)
  stopifnot(abs(gto_energy_nuc(h2, coords = X) - 0.5) < 1e-12)
  X3 <- rbind(X, c(0, 2, 0))
  stopifnot(abs(gto_energy_nuc(h2, charges = c(1, 1, 1), coords = X3) - (0.5 + 0.5 + 1 / sqrt(8))) < 1e-12)
})

.run("pyscf.gto.classify_ecp_pseudo", "ecp", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- gto_classify_ecp_pseudo(mol, list(H = "gth-pade", O = "lanl2dz"), list())
  stopifnot(identical(r[[1]], list(O = "lanl2dz")), identical(r[[2]], list(H = "gth-pade")))
  r2 <- gto_classify_ecp_pseudo(mol, "gth-pade", list())
  stopifnot(length(r2[[1]]) == 0, identical(r2[[2]], list(default = "gth-pade")))
  r3 <- gto_classify_ecp_pseudo(mol, list(H = "gth-pade"), list(H = "gth-blyp"))
  stopifnot(identical(r3[[2]], list(H = "gth-blyp")), length(r3[[1]]) == 0)
})

.run("pyscf.gto.classify_ecp_pseudo", "pp", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- gto_classify_ecp_pseudo(mol, list(), list(O = "lanl2dz", H = "gth-pade"))
  stopifnot(identical(r[[1]], list(O = "lanl2dz")), identical(r[[2]], list(H = "gth-pade")))
  r2 <- gto_classify_ecp_pseudo(mol, list(O = "crenbl"), list(O = "lanl2dz", H = "gth-pade"))
  stopifnot(identical(r2[[1]], list(O = "crenbl")), identical(r2[[2]], list(H = "gth-pade")))
})

.run("pyscf.gto.condense_to_shell", "mat", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  S <- mol$intor("int1e_ovlp")
  c1 <- gto_condense_to_shell(mol, S)
  c2 <- gto_condense_to_shell(mol, S, compressor = "sum")
  stopifnot(all(dim(c1) == c(5, 5)), abs(c1[3, 3] - max(S[3:5, 3:5])) < 1e-12,
            abs(c2[3, 4] - sum(S[3:5, 6])) < 1e-12)
})

.run("pyscf.gto.copy", "deep", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  op <- reticulate::import("operator")
  same <- function(a, b, x) op$is_(reticulate::py_get_attr(a, x), reticulate::py_get_attr(b, x))
  m1 <- gto_copy(mol, deep = FALSE); m2 <- gto_copy(mol)
  stopifnot(same(mol, m1, "_env"), same(mol, m1, "_basis"), !same(mol, m2, "_env"), !same(mol, m2, "_basis"))
  np <- reticulate::import("numpy", convert = FALSE)
  env <- reticulate::py_get_attr(m1, "_env"); env$`__setitem__`(0L, 7)
  stopifnot(mol$`_env`[1] == 7)
  env2 <- reticulate::py_get_attr(m2, "_env"); env2$`__setitem__`(1L, 9)
  stopifnot(mol$`_env`[2] != 9)
})

.run("pyscf.gto.dyall_nuc_mod", "nuc_charge", function() {
  zeta <- function(A) 1.5 / ((0.836 * A^(1/3) + 0.570) / 52917.7249)^2

  mO <- gto_atom_mass_list(gto_M(atom = "O 0 0 0", basis = "sto-3g", spin = 0, verbose = 0))
  stopifnot(abs(gto_dyall_nuc_mod(8L) / zeta(mO) - 1) < 1e-12)
  r <- try(gto_dyall_nuc_mod(8), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.dyall_nuc_mod", "nucprop", function() {
  zeta <- function(A) 1.5 / ((0.836 * A^(1/3) + 0.570) / 52917.7249)^2

  stopifnot(abs(gto_dyall_nuc_mod(1L, list(mass = 2.014)) / zeta(2.014) - 1) < 1e-12,
            gto_dyall_nuc_mod(1L, list(mass = 2.014)) < gto_dyall_nuc_mod(1L))
})

.run("pyscf.gto.filatov_nuc_mod", "nuc_charge", function() {
  c <- 137.03599967994
  zeta <- function(Z) 1 / ((-0.263188 * Z + 106.016974 + 138.985999 / Z) / c^2)^2

  stopifnot(abs(gto_filatov_nuc_mod(8) / zeta(8) - 1) < 1e-6,
            gto_filatov_nuc_mod(8) == gto_filatov_nuc_mod("O"), gto_filatov_nuc_mod(8L) == gto_filatov_nuc_mod(8))
})

.run("pyscf.gto.filatov_nuc_mod", "nucprop", function() {
  stopifnot(gto_filatov_nuc_mod(1, list(mass = 2.014)) == gto_filatov_nuc_mod(1))
})

.run("pyscf.gto.expand_etb", "alpha", function() {
  b <- gto_expand_etb(1L, 3L, 1.5, 2)
  stopifnot(length(b) == 3, all(sapply(b, function(s) s[[1]]) == 1),
            all(sapply(b, function(s) s[[2]][[1]]) == c(6, 3, 1.5)), all(sapply(b, function(s) s[[2]][[2]]) == 1))
})

.run("pyscf.gto.expand_etb", "beta", function() {
  b <- gto_expand_etb(0L, 4L, 0.1, 3)
  stopifnot(isTRUE(all.equal(sapply(b, function(s) s[[2]][[1]]), 0.1 * 3^(3:0))))
})

.run("pyscf.gto.extract_pgto_params", "op", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 0)
  d <- gto_extract_pgto_params(mol, "diffuse"); cc <- gto_extract_pgto_params(mol, "compact")
  stopifnot(length(d[[1]]) == mol$nbas, all(d[[1]] <= cc[[1]]))
  ex <- mol$bas_exps()
  stopifnot(all(abs(cc[[1]] - sapply(ex, max)) < 1e-12), all(abs(d[[1]] - sapply(ex, min)) < 1e-12))
  stopifnot(identical(gto_extract_pgto_params(mol, "diffused"), d))
  r <- try(gto_extract_pgto_params(mol, "foo"), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.fakemol_for_cgtf_charge", "coord", function() {
  fm <- gto_fakemol_for_cgtf_charge(matrix(c(0, 0, 1.5), 1))
  stopifnot(max(abs(fm$atom_coords() - c(0, 0, 1.5))) < 1e-12, fm$nbas == 1)
  r <- try(gto_fakemol_for_cgtf_charge(c(0, 0, 1.5)), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  r2 <- try(gto_fakemol_for_cgtf_charge(matrix(0, 2, 3)), silent = TRUE)
  stopifnot(inherits(r2, "try-error"))
})

.run("pyscf.gto.fromfile", "filename", function() {
  xyz <- c("2", "hydrogen", "H 0 0 0", "H 0 0 0.74")

  f <- tempfile(fileext = ".xyz"); writeLines(xyz, f)
  g <- gto_fromfile(f)
  stopifnot(g == "H 0 0 0\nH 0 0 0.74", gto_M(atom = g, basis = "sto-3g", verbose = 0)$natm == 2)
})

.run("pyscf.gto.fromfile", "format", function() {
  xyz <- c("2", "hydrogen", "H 0 0 0", "H 0 0 0.74")

  f <- tempfile(fileext = ".txt"); writeLines(xyz, f)
  stopifnot(gto_fromfile(f) == paste0(paste(xyz, collapse = "\n"), "\n"),
            gto_fromfile(f, format = "xyz") == "H 0 0 0\nH 0 0 0.74")
  f2 <- tempfile(fileext = ".XYZ"); writeLines(xyz, f2)
  stopifnot(gto_fromfile(f2) == "H 0 0 0\nH 0 0 0.74")
})

.run("pyscf.gto.fromstring", "string", function() {
  s <- "2\nhydrogen\nH 0 0 0\nH 0 0 0.74\nextra line"
  g <- gto_fromstring(s)
  stopifnot(g == "H 0 0 0\nH 0 0 0.74", gto_M(atom = g, basis = "sto-3g", verbose = 0)$natm == 2)
})

.run("pyscf.gto.fromstring", "format", function() {
  s <- "2\nhydrogen\nH 0 0 0\nH 0 0 0.74"
  stopifnot(gto_fromstring(s, "XYZ") == "H 0 0 0\nH 0 0 0.74", gto_fromstring(s, "raw") == s,
            gto_fromstring("H\nH 1 0.74", "zmat") == "H\nH 1 0.74")
  sdf <- paste("H2", "  test", "", "  2  1  0  0  0  0  0  0  0  0999 V2000",
               "    0.0000    0.0000    0.0000 H   0  0", "    0.0000    0.0000    0.7400 H   0  0",
               "  1  2  1  0", "M  END", sep = "\n")
  stopifnot(gto_fromstring(sdf, "sdf") == "H 0.0000 0.0000 0.0000\nH 0.0000 0.0000 0.7400")
  r <- try(gto_fromstring(s, "pdb"), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.get_overlap_cond", "shls_slice", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  full <- gto_get_overlap_cond(mol)
  part <- gto_get_overlap_cond(mol, shls_slice = c(0L, 3L, 3L, 5L))
  blk <- matrix(as.vector(t(part))[1:6], 3, 2, byrow = TRUE)
  stopifnot(all(dim(part) == c(5, 5)), max(abs(blk - full[1:3, 4:5])) < 1e-12,
            all(as.vector(t(part))[-(1:6)] == 0))
})

.run("pyscf.gto.getints", "ao_loc", function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "6-31g*", verbose = 0)
  a <- mol$`_atm`; b <- mol$`_bas`; e <- mol$`_env`
  s0 <- gto_getints("int1e_ovlp_sph", a, b, e)
  s1 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = gto_ao_loc_nr(mol))
  stopifnot(all(dim(s0) == c(28, 28)), max(abs(s1 - s0)) < 1e-14)
  sc <- gto_getints("int1e_ovlp_cart", a, b, e)
  stopifnot(all(dim(sc) == c(30, 30)))
  s2 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = as.array(as.integer(gto_ao_loc_nr(mol))))
  stopifnot(max(abs(s2 - s0)) < 1e-14)
  s3 <- gto_getints("int1e_ovlp_sph", a, b, e, ao_loc = as.vector(gto_ao_loc_nr(mol)))   # plain vector accepted
  stopifnot(max(abs(s3 - s0)) < 1e-14)
})

.run("pyscf.gto.getints", "cintopt", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "6-31g", verbose = 0)
  a <- mol$`_atm`; b <- mol$`_bas`; e <- mol$`_env`
  mi <- reticulate::import("pyscf.gto.moleintor", convert = FALSE)
  opt <- mi$make_cintopt(a, b, e, "int1e_kin_sph")
  t0 <- gto_getints("int1e_kin_sph", a, b, e)
  t1 <- gto_getints("int1e_kin_sph", a, b, e, cintopt = opt)
  stopifnot(max(abs(t1 - t0)) < 1e-14, max(abs(t0 - mol$intor("int1e_kin"))) < 1e-14)
})

.run("pyscf.gto.make_atm_env", "atom", function() {
  r <- gto_make_atm_env(list("O", c(0, 0.5, 1)))
  stopifnot(length(r[[1]]) == 6, all(r[[1]][1:4] == c(8, 0, 1, 3)), all(r[[2]] == c(0, 0.5, 1, 0)))
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r2 <- gto_make_atm_env(mol$`_atom`[[2]])
  stopifnot(r2[[1]][1] == 1, max(abs(r2[[2]][1:3] - mol$atom_coord(1L))) < 1e-12)
})

.run("pyscf.gto.make_atm_env", "ptr", function() {
  r <- gto_make_atm_env(list("H", c(0, 0, 1)), ptr = 20L)
  stopifnot(r[[1]][2] == 20, r[[1]][4] == 23, length(r[[2]]) == 4)
})

.run("pyscf.gto.make_atm_env", "nuclear_model", function() {
  a <- list("O", c(0, 0, 0))
  r1 <- gto_make_atm_env(a, nuclear_model = 1L)
  r2 <- gto_make_atm_env(a, nuclear_model = 2L)
  r3 <- gto_make_atm_env(a, nuclear_model = function(nuc_charge, nucprop) 123.5)
  stopifnot(r1[[1]][3] == 1, r1[[2]][4] == 0, r2[[1]][3] == 2,
            abs(r2[[2]][4] - gto_dyall_nuc_mod(8L)) < 1e-6, r3[[1]][3] == 2, r3[[2]][4] == 123.5)
})

.run("pyscf.gto.make_atm_env", "nucprop", function() {
  a <- list("H", c(0, 0, 0))
  z0 <- gto_make_atm_env(a, nuclear_model = 2L)[[2]][4]
  z1 <- gto_make_atm_env(a, nuclear_model = 2L, nucprop = list(mass = 2.014))[[2]][4]
  stopifnot(abs(z1 - gto_dyall_nuc_mod(1L, list(mass = 2.014))) < 1e-6, z1 != z0,
            gto_make_atm_env(a, nuclear_model = 1L, nucprop = list(mass = 2.014))[[2]][4] == 0)
})

.run("pyscf.gto.make_bas_env", "basis_add", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- gto_make_bas_env(mol$`_basis`$H)
  stopifnot(all(dim(r[[1]]) == c(1, 8)), all(r[[1]][1, 1:7] == c(0, 0, 3, 1, 0, 0, 3)), length(r[[2]]) == 6,
            max(abs(r[[2]][1:3] - sapply(mol$`_basis`$H[[1]][-1], function(p) p[[1]]))) < 1e-12)
  ro <- gto_make_bas_env(gto_load("sto-3g", "O"))
  stopifnot(nrow(ro[[1]]) == 3, all(ro[[1]][, 2] == c(0, 0, 1)))
})

.run("pyscf.gto.make_bas_env", "atom_id", function() {
  r <- gto_make_bas_env(gto_load("sto-3g", "O"), atom_id = 2L)
  stopifnot(all(r[[1]][, 1] == 2))
})

.run("pyscf.gto.make_bas_env", "ptr", function() {
  b <- gto_load("sto-3g", "O")
  r0 <- gto_make_bas_env(b); r1 <- gto_make_bas_env(b, ptr = 50L)
  stopifnot(all(r1[[1]][, 6:7] == r0[[1]][, 6:7] + 50), r0[[1]][1, 6] == 0, all(r1[[2]] == r0[[2]]))
})

.run("pyscf.gto.make_ecp_env", "atm_", function() {
  w <- "Na 0 0 0; H 0 0 1.9"
  m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
  m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

  r <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
  stopifnot(all(r[[1]][, 1] == c(1, 1)), all(r[[1]][, 3] == c(4, 1)), all(m0$`_atm`[, 1] == c(11, 1)),
            all(r[[1]] == m1$`_atm`))
})

.run("pyscf.gto.make_ecp_env", "ecp", function() {
  w <- "Na 0 0 0; H 0 0 1.9"
  m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
  m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

  r <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
  stopifnot(all(r[[2]] == m1$`_ecpbas`), all(r[[2]][, 1] == 0), max(abs(r[[3]] - m1$`_env`)) < 1e-14)
  r0 <- gto_make_ecp_env(m0, m0$`_atm`, setNames(list(), character(0)), m0$`_env`)
  stopifnot(nrow(r0[[2]]) == 0, all(r0[[1]] == m0$`_atm`), length(r0[[3]]) == length(m0$`_env`))
})

.run("pyscf.gto.make_ecp_env", "pre_env", function() {
  w <- "Na 0 0 0; H 0 0 1.9"
  m0 <- gto_M(atom = w, basis = "lanl2dz", verbose = 0)
  m1 <- gto_M(atom = w, basis = "lanl2dz", ecp = list(Na = "lanl2dz"), verbose = 0)

  r1 <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`, m0$`_env`)
  r2 <- gto_make_ecp_env(m0, m0$`_atm`, m1$`_ecp`)
  n <- length(m0$`_env`)
  stopifnot(all(r1[[2]][, 6] == r2[[2]][, 6] + n), min(r2[[2]][, 6]) == 0,
            length(r1[[3]]) == n + length(r2[[3]]), all(r1[[3]][1:n] == m0$`_env`))
})

.run("pyscf.gto.make_env", "atoms", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20])
  stopifnot(all(r[[1]] == mol$`_atm`), all(r[[2]] == mol$`_bas`), max(abs(r[[3]] - mol$`_env`)) < 1e-14)
})

.run("pyscf.gto.make_env", "basis", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- gto_make_env(mol$`_atom`, list(O = mol$`_basis`$O), mol$`_env`[1:20])
  stopifnot(nrow(r[[2]]) == 3, all(r[[2]][, 1] == 0), nrow(r[[1]]) == 3)
})

.run("pyscf.gto.make_env", "pre_env", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  r0 <- gto_make_env(mol$`_atom`, mol$`_basis`, c(0, 0))
  r1 <- gto_make_env(mol$`_atom`, mol$`_basis`, rep(0, 20))
  stopifnot(all(r1[[1]][, 2] == r0[[1]][, 2] + 18), all(r1[[2]][, 6] == r0[[2]][, 6] + 18),
            length(r1[[3]]) == length(r0[[3]]) + 18, r0[[1]][1, 2] == 2)
})

.run("pyscf.gto.make_env", "nucmod", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  f <- function(nm) gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20], nucmod = nm)[[1]][, 3]
  stopifnot(all(f(0L) == 1), all(f(1L) == 2), all(f("Gaussian") == 2), all(f(list(O = 1L)) == c(2, 1, 1)),
            all(f(list(H = "G")) == c(1, 2, 2)))
  stopifnot(all(gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20])[[1]][, 3] == 1))
  r <- try(f(1), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.make_env", "nucprop", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  z <- function(np) {
    r <- gto_make_env(mol$`_atom`, mol$`_basis`, mol$`_env`[1:20], nucmod = 1L, nucprop = np)
    r[[3]][r[[1]][, 4] + 1]
  }
  z0 <- z(setNames(list(), character(0))); z1 <- z(list(H = list(mass = 2.014)))
  stopifnot(z1[1] == z0[1], all(z1[2:3] != z0[2:3]), abs(z1[2] - gto_dyall_nuc_mod(1L, list(mass = 2.014))) < 1e-6)
})

.run("pyscf.gto.parse", "symb", function() {
  txt <- paste("H    S", "  3.42525091  0.15432897", "  0.62391373  0.53532814", "  0.16885540  0.44463454",
               "He   S", "  6.36242139  0.15432897", "  1.15892300  0.53532814", "  0.31364979  0.44463454",
               sep = "\n")

  txt2 <- sub("He   S", "END\nHe   S", txt, fixed = TRUE)
  bh <- gto_parse(txt2, symb = "H"); bhe <- gto_parse(txt2, symb = "He")
  stopifnot(length(bh) == 1, abs(bh[[1]][[2]][[1]] - 3.42525091) < 1e-12,
            length(bhe) == 1, abs(bhe[[1]][[2]][[1]] - 6.36242139) < 1e-12)
  stopifnot(length(gto_parse(txt)) == 2, length(gto_parse(txt, symb = "H")) == 2)
  r <- try(gto_parse(txt, symb = "He"), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  r2 <- try(gto_parse(txt2, symb = "Li"), silent = TRUE)
  stopifnot(inherits(r2, "try-error"))
})

.run("pyscf.gto.parse_ecp", "string", function() {
  t1 <- paste("ECP", "Na nelec 10  # core", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0", "END", sep = "\n")
  e <- gto_parse_ecp(t1)
  stopifnot(e[[1]] == 10, length(e[[2]]) == 2)
  m <- gto_M(atom = "Na 0 0 0; H 0 0 1.9", basis = "lanl2dz", ecp = list(Na = e), verbose = 0)
  stopifnot(m$nelectron == 2)
})

.run("pyscf.gto.parse_ecp", "symb", function() {
  txt <- paste("Na nelec 10", "Na ul", "2 1.0 0.0", "Na S", "0 2.0 1.0",
               "Cl nelec 10", "Cl ul", "2 1.0 0.0", "Cl S", "0 3.0 2.0", "Cl P", "0 1.0 0.5", sep = "\n")

  e1 <- gto_parse_ecp(txt, symb = "Cl")
  stopifnot(e1[[1]] == 10, length(e1[[2]]) == 3)
  e2 <- gto_parse_ecp(txt, symb = "Na")
  stopifnot(length(e2[[2]]) == 2)
  r <- try(gto_parse_ecp(txt, symb = "K"), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.same_mol", "ignore_chiral", function() {
  xyz <- rbind(c(0, 0, 0), c(0.63, 0.63, 0.63), c(-0.63, -0.63, 0.63), c(-0.63, 0.63, -0.63), c(0.63, -0.63, -0.63)) * 1.6
  sy <- c("C", "H", "F", "Cl", "Br")
  mk <- function(X) gto_M(atom = lapply(1:5, function(i) list(sy[i], X[i, ])), basis = "sto-3g", verbose = 0)
  m1 <- mk(xyz); m2 <- mk(xyz %*% diag(c(-1, 1, 1)))
  stopifnot(!gto_is_same_mol(m1, m2), gto_is_same_mol(m1, m2, ignore_chiral = TRUE),
            gto_is_same_mol(m1, mk(xyz)))
})

.run("pyscf.gto.search_ao_label", "label", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  stopifnot(all(gto_search_ao_label(mol, "O 2p") == 2:4), all(gto_search_ao_label(mol, "H.*s") == 5:6),
            all(gto_search_ao_label(mol, c("O 1s", "H 1s")) == c(0, 5, 6)),
            all(gto_search_ao_label(mol, function(x) grepl("2s", x)) == 1))
})

.run("pyscf.gto.tofile", "filename", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  f <- tempfile(fileext = ".xyz")
  writeLines("old", f)
  s <- gto_tofile(mol, f)
  l <- readLines(f)
  stopifnot(l[1] == "2", length(l) == 4, paste(l, collapse = "\n") == s,
            abs(as.numeric(strsplit(trimws(l[4]), " +")[[1]][4]) - 0.74) < 1e-6)
})

.run("pyscf.gto.tofile", "format", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  f <- tempfile(fileext = ".txt")
  s <- gto_tofile(mol, f, format = "raw")
  stopifnot(length(readLines(f)) == 2, s == gto_tostring(mol, "raw"))
  gto_tofile(mol, f, format = "zmat")
  stopifnot(length(readLines(f)) == 2)
  r <- try(gto_tofile(mol, f), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.gto.tostring", "format", function() {
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  r <- strsplit(gto_tostring(mol), "\n")[[1]]
  x <- strsplit(gto_tostring(mol, "XYZ"), "\n")[[1]]
  z <- strsplit(gto_tostring(mol, "zmat"), "\n")[[1]]
  stopifnot(length(r) == 2, abs(as.numeric(strsplit(trimws(r[2]), " +")[[1]][4]) - 0.74) < 1e-6,
            length(x) == 4, x[1] == "2", all(x[3:4] == r), length(z) == 2, grepl("0.74", z[2]))
  e <- try(gto_tostring(mol, "pdb"), silent = TRUE)
  stopifnot(inherits(e, "try-error"))
})

.run("pyscf.symm.check_symm", "basis", function() {
  mol <- gto_M(atom = "O 0 0 0; H1 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  atoms <- mol$`_atom`

  stopifnot(!symm_check_given_symm("C2v", atoms),
            symm_check_given_symm("C2v", atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g")),
            !symm_check_given_symm("C2v", atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "6-31g")))
})

.run("pyscf.symm.detect_symm", "atoms", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  r <- symm_detect_symm(mol$`_atom`)
  stopifnot(r[[1]] == "C2v", length(r[[2]]) == 3, all(dim(r[[3]]) == c(3, 3)))
  r2 <- symm_detect_symm(list(list("N", c(0, 0, 0)), list("N", c(0, 0, 2))))
  stopifnot(r2[[1]] == "Dooh", abs(r2[[2]][3] - 1) < 1e-12, abs(abs(r2[[3]][3, 3]) - 1) < 1e-8)
  r3 <- symm_detect_symm(list(list("N", c(0, 0, 0)), list("N", c(2, 0, 0))))
  stopifnot(abs(abs(r3[[3]][3, 1]) - 1) < 1e-8)
})

.run("pyscf.symm.detect_symm", "basis", function() {
  mol <- gto_M(atom = "O 0 0 0; H1 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)
  atoms <- mol$`_atom`

  stopifnot(symm_detect_symm(atoms)[[1]] == "Cs",
            symm_detect_symm(atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g"))[[1]] == "C2v",
            symm_detect_symm(atoms, basis = list(O = "sto-3g", H = "sto-3g", H1 = "6-31g"))[[1]] == "Cs")
})

.run("pyscf.symm.detect_symm", "verbose", function() {
  f <- tempfile(fileext = ".R")
  writeLines(c(sprintf('suppressPackageStartupMessages(library(RPySCF, lib.loc = "%s"))', normalizePath(Sys.getenv("RPYSCF_LIB", "lib"))),
    'mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", verbose = 0)',
    'v <- as.integer(commandArgs(TRUE)[1])',
    'cat("GROUP", symm_detect_symm(mol$`_atom`, verbose = v)[[1]], "\\n")'), f)
  run <- function(v) system2(file.path(R.home("bin"), "Rscript"), c(f, v), stdout = TRUE, stderr = TRUE)
  o5 <- run(5); o4 <- run(4); o0 <- run(0)
  stopifnot(any(grepl("geometry tol", o5)), !any(grepl("geometry tol", o4)), length(o0) == 1,
            o0 == "GROUP C2v ", any(o5 == "GROUP C2v "))
})

.run("pyscf.symm.label_orb_symm", "s", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
  mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
  mo <- mf$mo_coeff
  lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
  k <- which(lab != lab[1])[1]
  mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

  S <- mol$intor_symmetric("int1e_ovlp")
  stopifnot(identical(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo, s = S), lab))
})

.run("pyscf.symm.label_orb_symm", "check", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
  mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
  mo <- mf$mo_coeff
  lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
  k <- which(lab != lab[1])[1]
  mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

  r <- try(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  l2 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, check = FALSE)
  stopifnot(length(l2) == 7, all(l2[-1] == lab[-1]))
})

.run("pyscf.symm.label_orb_symm", "tol", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
  mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
  mo <- mf$mo_coeff
  lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
  k <- which(lab != lab[1])[1]
  mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

  l3 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, tol = 0.01)
  stopifnot(length(l3) == 7)
  r <- try(symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mix, tol = 0.001), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
})

.run("pyscf.symm.symmetrize_orb", "check", function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g", symmetry = TRUE, verbose = 0)
  mf <- scf_RHF(mol); mf$verbose <- 0L; mf$kernel()
  mo <- mf$mo_coeff
  lab <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, mo)
  k <- which(lab != lab[1])[1]
  mix <- mo; mix[, 1] <- 0.8 * mo[, 1] + 0.6 * mo[, k]

  r <- try(symm_symmetrize_orb(mol, mix, check = TRUE), silent = TRUE)
  stopifnot(inherits(r, "try-error"))
  m2 <- symm_symmetrize_orb(mol, mix, check = FALSE)
  stopifnot(all(dim(m2) == c(7, 7)))
  l2 <- symm_label_orb_symm(mol, mol$irrep_name, mol$symm_orb, m2)
  stopifnot(all(l2 == lab))
  m3 <- symm_symmetrize_orb(mol, mix, orbsym = mol$irrep_id[match(lab, mol$irrep_name)], check = TRUE)
  stopifnot(all(dim(m3) == c(7, 7)))
})

.dt <- round(as.numeric(difftime(Sys.time(), .t0, units = "secs")), 1)
cat("\nTests run:", 77, " failures:", length(.fails), " runtime (s):", .dt, "\n")
if (length(.fails)) { cat("FAILED:", .fails, sep = "\n  "); quit(status = 1) }
