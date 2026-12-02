# R tests of the curated help texts for pyscf.symm objects (param_docs_symm.py).
# Generated from param_tests_symm.py; run with Rscript after installing RPySCF.
suppressPackageStartupMessages(library(RPySCF))
tests <- list()
tests[["pyscf.symm.argsort_coords :: __description__"]] <- function() {
  stopifnot(exists("symm_argsort_coords"))
  X <- matrix(c(1, 0, 0,
                0, 1, 0,
                0, 0, 1,
                0, 1, -1), ncol = 3, byrow = TRUE)
  idx <- symm_argsort_coords(X)
  stopifnot(identical(as.integer(idx), c(2L, 3L, 1L, 0L)))   # x, then y, then z; 0-based
  stopifnot(identical(as.integer(idx), as.integer(order(X[,1], X[,2], X[,3]) - 1)))
  # nearly equal x values (0 and 0.001) compare equal, so y decides
  Y <- matrix(c(0.001, 0, 0,
                0, 1, 0,
                0, -1, 0), ncol = 3, byrow = TRUE)
  stopifnot(identical(as.integer(symm_argsort_coords(Y)), c(2L, 0L, 1L)))
  # truncation toward zero: with spacing 1 (decimals = 0), x = -1 and x = 0 tie (y decides),
  # while x = 1 and x = 2 do not
  Z <- matrix(c(-1, 1, 0,   0, 0, 0), ncol = 3, byrow = TRUE)
  stopifnot(identical(as.integer(symm_argsort_coords(Z, decimals = 0L)), c(1L, 0L)))
  W <- matrix(c(2, 0, 0,   1, 1, 0), ncol = 3, byrow = TRUE)
  stopifnot(identical(as.integer(symm_argsort_coords(W, decimals = 0L)), c(1L, 0L)))
  invisible(TRUE)
}
tests[["pyscf.symm.argsort_coords :: coords"]] <- function() {
  X <- matrix(c(2, 0, 0,  -1, 5, 5,  0.5, 1, 1), ncol = 3, byrow = TRUE)
  idx <- as.integer(symm_argsort_coords(X))
  stopifnot(length(idx) == nrow(X), identical(idx, c(1L, 2L, 0L)))
  invisible(TRUE)
}
tests[["pyscf.symm.argsort_coords :: decimals"]] <- function() {
  # x = 0 and 0.1: with decimals = 0 the spacing is 1 (2^0), so they tie and y decides;
  # with decimals = 1 the spacing is 1/8 (2^floor(3.32)), so x decides
  X <- matrix(c(0.1, 0, 0,
                0,   1, 0), ncol = 3, byrow = TRUE)
  stopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 0L)), c(0L, 1L)))
  stopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 1L)), c(1L, 0L)))
  # NULL: spacing from tol (default 0.05 -> 1/16), so 0.1 and 0 differ
  stopifnot(identical(as.integer(symm_argsort_coords(X)), c(1L, 0L)))
  stopifnot(identical(as.integer(symm_argsort_coords(X, tol = 0.5)), c(0L, 1L)))
  invisible(TRUE)
}
tests[["pyscf.symm.as_subgroup :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  res <- symm_as_subgroup("D6h", diag(3))
  stopifnot(is.list(res), length(res) == 2, res[[1]] == "D2h", all(dim(res[[2]]) == 3))
  stopifnot(identical(res, symm_get_subgroup("D6h", diag(3))))
  res <- symm_as_subgroup("D6h", diag(3), "C2v")
  stopifnot(res[[1]] == "C2v")
  # C2v -> Cs rotates the axes
  res <- symm_as_subgroup("C2v", diag(3), "Cs")
  stopifnot(res[[1]] == "Cs", max(abs(res[[2]] - diag(3))) > 0.5)
  # C3v is not listed for D2h
  stopifnot(is_err(symm_as_subgroup("D6h", diag(3), "C3v"), "C3v not in"))
  invisible(TRUE)
}
tests[["pyscf.symm.as_subgroup :: topgroup"]] <- function() {
  ax <- matrix(c(0,1,0, 0,0,1, 1,0,0), 3, byrow = TRUE)
  stopifnot(symm_as_subgroup("D6h", ax)[[1]] == "D2h")
  stopifnot(symm_as_subgroup("Td", ax)[[1]] == "D2")
  stopifnot(symm_as_subgroup("C3v", ax)[[1]] == "Cs")
  invisible(TRUE)
}
tests[["pyscf.symm.as_subgroup :: axes"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g",
               verbose = 0, symmetry = TRUE)
  ds <- symm_detect_symm(mol$`_atom`)
  stopifnot(ds[[1]] == "C2v")
  res <- symm_as_subgroup(ds[[1]], ds[[3]])
  stopifnot(res[[1]] == "C2v", max(abs(res[[2]] - ds[[3]])) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.as_subgroup :: subgroup"]] <- function() {
  r0 <- symm_as_subgroup("D6h", diag(3))
  stopifnot(identical(symm_as_subgroup("D6h", diag(3), NULL), r0))
  stopifnot(identical(symm_as_subgroup("D6h", diag(3), 3), r0))   # not a string
  stopifnot(symm_as_subgroup("D6h", diag(3), "Cs")[[1]] == "Cs")
  stopifnot(symm_as_subgroup("D6h", diag(3), "c2v")[[1]] == "C2v")
  invisible(TRUE)
}
tests[["pyscf.symm.casimir_tensors :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  r <- matrix(c(1, 0, 0,
                0, 2, 0,
                1, 1, 3), ncol = 3, byrow = TRUE)
  q <- as.array(c(1, 2, 0.5))
  t1 <- symm_casimir_tensors(r, q, 1L)
  qv <- as.vector(q)
  stopifnot(max(abs(as.vector(t1) - colSums(qv * r))) < 1e-12)
  t2 <- symm_casimir_tensors(r, q, 2L)
  ref2 <- t(r) %*% (qv * r)
  stopifnot(all(dim(t2) == c(3, 3)), max(abs(t2 - ref2)) < 1e-12)
  t3 <- symm_casimir_tensors(r, q, 3L)
  ref3 <- array(0, c(3, 3, 3))
  for (i in 1:3) ref3 <- ref3 + qv[i] * outer(outer(r[i, ], r[i, ]), r[i, ])
  stopifnot(all(dim(t3) == c(3, 3, 3)), max(abs(t3 - ref3)) < 1e-12)
  stopifnot(is_err(symm_casimir_tensors(r, q, 4L)), is_err(symm_casimir_tensors(r, q, 0L)))
  invisible(TRUE)
}
tests[["pyscf.symm.casimir_tensors :: r"]] <- function() {
  r <- matrix(c(1, 0, 0,
                0, 2, 0,
                1, 1, 3), ncol = 3, byrow = TRUE)
  q <- as.array(c(1, 2, 0.5))
  t1 <- symm_casimir_tensors(r[1:2, ], q[1:2], 1L)
  stopifnot(max(abs(as.vector(t1) - c(1, 4, 0))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.casimir_tensors :: q"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  r <- matrix(c(1, 0, 0,
                0, 2, 0,
                1, 1, 3), ncol = 3, byrow = TRUE)
  q <- as.array(c(1, 2, 0.5))
  stopifnot(max(abs(as.vector(symm_casimir_tensors(r, q, 1L)) - c(1.5, 4.5, 1.5))) < 1e-12)
  stopifnot(is_err(symm_casimir_tensors(r, c(1, 2, 0.5), 1L)))
  invisible(TRUE)
}
tests[["pyscf.symm.casimir_tensors :: order"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  r <- matrix(c(1, 0, 0,
                0, 2, 0,
                1, 1, 3), ncol = 3, byrow = TRUE)
  q <- as.array(c(1, 2, 0.5))
  stopifnot(length(symm_casimir_tensors(r, q, 1L)) == 3)
  stopifnot(all(dim(symm_casimir_tensors(r, q, 2L)) == c(3, 3)))
  stopifnot(all(dim(symm_casimir_tensors(r, q, 3L)) == c(3, 3, 3)))
  stopifnot(is_err(symm_casimir_tensors(r, q, 5L)))
  invisible(TRUE)
}
tests[["pyscf.symm.closest_axes :: __description__"]] <- function() {
  ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)
  res <- unlist(symm_closest_axes(ax, diag(3)))
  stopifnot(identical(as.integer(res), c(1L, 2L, 0L)))   # x is row 1, y row 2, z row 0
  # antiparallel rows count as closest too
  res2 <- unlist(symm_closest_axes(-ax, diag(3)))
  stopifnot(identical(as.integer(res2), c(1L, 2L, 0L)))
  invisible(TRUE)
}
tests[["pyscf.symm.closest_axes :: axes"]] <- function() {
  ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)
  # slightly tilted rows still match
  th <- 0.1; R <- matrix(c(cos(th), -sin(th), 0, sin(th), cos(th), 0, 0, 0, 1), 3, byrow = TRUE)
  res <- unlist(symm_closest_axes(ax %*% t(R), diag(3)))
  stopifnot(identical(as.integer(res), c(1L, 2L, 0L)))
  invisible(TRUE)
}
tests[["pyscf.symm.closest_axes :: ref"]] <- function() {
  ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)
  ref <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)   # ref x = old y, ref z = old x
  res <- unlist(symm_closest_axes(ax, ref))
  stopifnot(identical(as.integer(res), c(2L, 0L, 1L)))
  invisible(TRUE)
}
tests[["pyscf.symm.direct_prod :: __description__"]] <- function() {
  a <- as.array(c(0L, 1L, 2L, 3L))
  m <- symm_direct_prod(a, as.array(c(1L, 3L)), "C2v")
  stopifnot(all(dim(m) == c(4, 2)), identical(as.vector(m), as.vector(outer(c(0L,1L,2L,3L), c(1L,3L), bitwXor))))
  # Coov: A1 = 0, A2 = 1, E1x = 2, E1y = 3
  ids <- as.array(sapply(c("A1", "A2", "E1x", "E1y"), function(s) symm_linearmole_irrep_symb2id("Coov", s)))
  stopifnot(identical(as.vector(ids), c(0L, 1L, 2L, 3L)))
  m <- symm_direct_prod(ids, ids, "Coov")
  stopifnot(m[3, 4] == -1, m[4, 3] == -1, m[3, 3] == 0, m[4, 4] == 0, m[2, 3] == 3, m[1, 3] == 2)
  # Dooh: A1u x E1gx = E1ux; E1gx x E1ux = -1
  d <- function(s) symm_linearmole_irrep_symb2id("Dooh", s)
  m <- symm_direct_prod(as.array(c(d("A1u"), d("E1gx"))), as.array(c(d("E1gx"), d("E1ux"))), "Dooh")
  stopifnot(m[1, 1] == d("E1ux"), m[2, 2] == -1, m[2, 1] == 0)
  # SO3: s x p = p; p+0 x p-1 = -1; p-1 x p-1 = 0
  so <- as.array(c(symm_so3_irrep_symb2id("s+0"), symm_so3_irrep_symb2id("p+0"), symm_so3_irrep_symb2id("p-1")))
  m <- symm_direct_prod(so, so, "SO3")
  stopifnot(m[1, 2] == so[2], m[2, 3] == -1, m[3, 3] == 0)
  invisible(TRUE)
}
tests[["pyscf.symm.direct_prod :: orbsym1"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  o1 <- as.array(c(symm_irrep_name2id("C2v", "A1"), symm_irrep_name2id("C2v", "B2")))
  o2 <- as.array(c(symm_irrep_name2id("C2v", "B1"), symm_irrep_name2id("C2v", "B2"), 0L))
  m <- symm_direct_prod(o1, o2, "C2v")
  stopifnot(all(dim(m) == c(2, 3)))
  stopifnot(symm_irrep_id2name("C2v", m[2, 1]) == "A2", m[2, 2] == 0)
  stopifnot(is_err(symm_direct_prod(c(0L, 3L), o2, "C2v")))
  invisible(TRUE)
}
tests[["pyscf.symm.direct_prod :: orbsym2"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  o1 <- as.array(c(symm_irrep_name2id("C2v", "A1"), symm_irrep_name2id("C2v", "B2")))
  o2 <- as.array(c(symm_irrep_name2id("C2v", "B1"), symm_irrep_name2id("C2v", "B2"), 0L))
  m <- symm_direct_prod(o1, o2, "C2v")
  stopifnot(all(dim(m) == c(2, 3)))
  stopifnot(symm_irrep_id2name("C2v", m[2, 1]) == "A2", m[2, 2] == 0)
  stopifnot(all(symm_direct_prod(o1, as.vector(o2), "C2v") == m))   # plain vector: D2h-type ok
  for (g in c("SO3", "Dooh", "Coov")) stopifnot(is_err(symm_direct_prod(as.array(c(0L, 2L)), c(2L, 3L), g)))
  invisible(TRUE)
}
tests[["pyscf.symm.direct_prod :: groupname"]] <- function() {
  a <- as.array(c(2L, 3L)); b <- as.array(c(2L, 3L))
  x <- bitwXor(c(2L, 3L, 2L, 3L), c(2L, 2L, 3L, 3L))
  stopifnot(identical(as.vector(symm_direct_prod(a, b, "D2h")), x))
  stopifnot(identical(as.vector(symm_direct_prod(a, b, "C2v")), x))
  stopifnot(identical(as.vector(symm_direct_prod(a, b, "anything")), x))
  stopifnot(identical(as.vector(symm_direct_prod(a, b)), x))   # default D2h
  mc <- symm_direct_prod(a, b, "Coov")
  stopifnot(mc[1, 2] == -1, mc[1, 1] == 0)
  md <- symm_direct_prod(a, b, "Dooh")
  stopifnot(md[1, 2] == -1)
  invisible(TRUE)
}
tests[["pyscf.symm.dump_symm_adapted_basis :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  stopifnot(is_err(symm_dump_symm_adapted_basis(mol, mol$symm_orb), "PointGroupSymmetryError: TODO"))
  invisible(TRUE)
}
tests[["pyscf.symm.dump_symm_adapted_basis :: so"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  stopifnot(is_err(symm_dump_symm_adapted_basis(mol, NULL), "TODO"))
  stopifnot(is_err(symm_dump_symm_adapted_basis(mol, list(diag(7))), "TODO"))
  invisible(TRUE)
}
tests[["pyscf.symm.get_subgroup :: __description__"]] <- function() {
  I3 <- diag(3)
  for (g in c("D2h", "C2v", "Cs", "C1", "SO3", "Dooh", "Coov")) {
    r <- symm_get_subgroup(g, I3)
    stopifnot(is.list(r), length(r) == 2, r[[1]] == g, identical(r[[2]], I3))
  }
  stopifnot(symm_get_subgroup("D6h", I3)[[1]] == "D2h", symm_get_subgroup("Oh", I3)[[1]] == "D2h",
            symm_get_subgroup("Td", I3)[[1]] == "D2", symm_get_subgroup("C4v", I3)[[1]] == "C2v",
            symm_get_subgroup("S4", I3)[[1]] == "C2")
  r <- symm_get_subgroup("C3v", I3)
  stopifnot(r[[1]] == "Cs", identical(r[[2]], I3[c(2, 3, 1), ]))
  invisible(TRUE)
}
tests[["pyscf.symm.get_subgroup :: axes"]] <- function() {
  ax <- matrix(c(0,1,0, 0,0,1, 1,0,0), 3, byrow = TRUE)
  stopifnot(identical(symm_get_subgroup("C2v", ax)[[2]], ax))       # unchanged
  stopifnot(identical(symm_get_subgroup("D3h", ax)[[2]], ax[c(2, 3, 1), ]))  # reordered
  r <- symm_get_subgroup("Td", ax)[[2]]                               # rows re-assigned to x, y, z
  stopifnot(max(abs(r - diag(3))) < 1e-12)
  stopifnot(all(apply(r, 1, function(v) any(apply(ax, 1, function(w) all(v == w))))))
  invisible(TRUE)
}
tests[["pyscf.symm.householder :: __description__"]] <- function() {
  v <- c(1, 2, -2)
  H <- symm_householder(v)
  u <- v / sqrt(sum(v^2))
  stopifnot(all(dim(H) == 3), max(abs(H - (diag(3) - 2 * u %*% t(u)))) < 1e-12)
  stopifnot(max(abs(H %*% v + v)) < 1e-12)                 # normal is reversed
  p <- c(2, -1, 0); stopifnot(abs(sum(p * v)) < 1e-12, max(abs(H %*% p - p)) < 1e-12)  # in-plane kept
  stopifnot(max(abs(symm_householder(c(0, 0, 2)) - diag(c(1, 1, -1)))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.householder :: vec"]] <- function() {
  stopifnot(max(abs(symm_householder(c(0, 3, 0)) - symm_householder(c(0, 1, 0)))) < 1e-12)
  stopifnot(max(abs(symm_householder(c(1, 1, 1)) - symm_householder(c(5, 5, 5)))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.irrep_name :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(is_err(symm_irrep_name("C2v", 0L), "PointGroupSymmetryError.*irrep_id2name"))
  stopifnot(symm_irrep_id2name("C2v", 0L) == "A1")
  invisible(TRUE)
}
tests[["pyscf.symm.irrep_name :: pgname"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  for (g in c("C2v", "D2h", "nonsense")) stopifnot(is_err(symm_irrep_name(g, 0L), "obsoleted"))
  invisible(TRUE)
}
tests[["pyscf.symm.irrep_name :: irrep_id"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  for (i in c(0L, 1L, 99L)) stopifnot(is_err(symm_irrep_name("C2v", i), "obsoleted"))
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_irrep_id2symb :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(symm_linearmole_irrep_id2symb("Dooh", 0L) == "A1g",
            symm_linearmole_irrep_id2symb("Dooh", 7L) == "E1ux",
            symm_linearmole_irrep_id2symb("Coov", 2L) == "E1x")
  s <- symm_linearmole_irrep_id2symb("Dooh", 10L); stopifnot(is.character(s), length(s) == 1, s == "E2gx")
  stopifnot(is_err(symm_linearmole_irrep_id2symb("C2v", 0L), "Incorrect cylindrical"))
  stopifnot(is_err(symm_linearmole_irrep_id2symb("Coov", 14L), "Incorrect Coov"))
  stopifnot(is_err(symm_linearmole_irrep_id2symb("Dooh", 9L)))
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_irrep_id2symb :: irrep_id"]] <- function() {
  for (s in c("A1g", "A2u", "E1gy", "E1ux", "E2uy", "E3gx"))
    stopifnot(symm_linearmole_irrep_id2symb("Dooh", symm_linearmole_irrep_symb2id("Dooh", s)) == s)
  for (s in c("A1", "A2", "E1y", "E2x", "E3y"))
    stopifnot(symm_linearmole_irrep_id2symb("Coov", symm_linearmole_irrep_symb2id("Coov", s)) == s)
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_irrep_symb2id :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(symm_linearmole_irrep_symb2id("Coov", "E1x") == 2L,
            symm_linearmole_irrep_symb2id("Dooh", "E1ux") == 7L,
            symm_linearmole_irrep_symb2id("Dooh", "A1g") == 0L)
  stopifnot(is.numeric(symm_linearmole_irrep_symb2id("Dooh", "E2gx")))
  stopifnot(is_err(symm_linearmole_irrep_symb2id("D2h", "Ag"), "Incorrect cylindrical"))
  stopifnot(is_err(symm_linearmole_irrep_symb2id("Coov", "E1g"), "Incorrect Coov"))
  stopifnot(is_err(symm_linearmole_irrep_symb2id("Dooh", "Q"), "Incorrect Dooh"))
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_irrep_symb2id :: symb"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(symm_linearmole_irrep_symb2id("Dooh", "A1g") == 0L,
            symm_linearmole_irrep_symb2id("Dooh", "E1ux") == 7L,
            symm_linearmole_irrep_symb2id("Coov", "E1x") == 2L)
  stopifnot(symm_linearmole_irrep_symb2id("Dooh", "E3ux") == 17L)
  stopifnot(is_err(symm_linearmole_irrep_symb2id("Coov", "E1ux")))
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_symm_adapted_basis :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  res <- symm_linearmole_symm_adapted_basis(mol, "Dooh", mol$`_symm_orig`, mol$`_symm_axes`)
  stopifnot(is.list(res), length(res) == 2, is.list(res[[1]]), is.integer(res[[2]]))
  stopifnot(length(res[[1]]) == length(res[[2]]))
  stopifnot(all(sapply(res[[1]], nrow) == mol$nao), sum(sapply(res[[1]], ncol)) == mol$nao)
  stopifnot(identical(as.vector(res[[2]]), as.vector(mol$irrep_id)))
  for (i in seq_along(res[[1]])) stopifnot(max(abs(res[[1]][[i]] - mol$symm_orb[[i]])) < 1e-12)
  co <- gto_M(atom = "C 0 0 0; O 0 0 1.13", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  r2 <- symm_linearmole_symm_adapted_basis(co, "Coov", co$`_symm_orig`, co$`_symm_axes`)
  stopifnot(sum(sapply(r2[[1]], ncol)) == co$nao, all(r2[[2]] %in% c(0L, 1L, 2L, 3L)))
  mc <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0, cart = TRUE)
  stopifnot(is_err(symm_linearmole_symm_adapted_basis(mc, "Dooh")))
  stopifnot(is_err(symm_linearmole_symm_adapted_basis(mol, "D2h")))
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_symm_adapted_basis :: orig"]] <- function() {
  # a molecule shifted by d (Angstrom) with orig = d (Bohr) gives the same basis as the
  # unshifted molecule with orig = 0
  d <- c(0.3, -0.2, 0.5)
  m0 <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0)
  m1 <- gto_M(atom = sprintf("N %f %f %f; N %f %f %f", d[1], d[2], d[3] - 0.55, d[1], d[2], d[3] + 0.55),
              basis = "sto-3g", verbose = 0)
  r0 <- symm_linearmole_symm_adapted_basis(m0, "Dooh", 0)
  r1 <- symm_linearmole_symm_adapted_basis(m1, "Dooh", d / 0.52917721092)
  stopifnot(identical(r0[[2]], r1[[2]]), length(r0[[2]]) == 6)
  for (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1[[1]][[i]])) < 1e-10)
  r1b <- symm_linearmole_symm_adapted_basis(m1, "Dooh", 0)    # pairing found by sorting: same result
  stopifnot(identical(r1b[[2]], r0[[2]]))
  for (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1b[[1]][[i]])) < 1e-10)
  invisible(TRUE)
}
tests[["pyscf.symm.linearmole_symm_adapted_basis :: coordinates"]] <- function() {
  # molecule along x: the symmetry frame needs z = x
  mx <- gto_M(atom = "N -0.55 0 0; N 0.55 0 0", basis = "sto-3g", verbose = 0)
  ax <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)
  rN <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, NULL)
  rI <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, diag(3))
  stopifnot(identical(rN, rI))
  rA <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, ax)
  mz <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0)
  rz <- symm_linearmole_symm_adapted_basis(mz, "Dooh")
  stopifnot(identical(rA[[2]], rz[[2]]), identical(sapply(rA[[1]], ncol), sapply(rz[[1]], ncol)))
  stopifnot(!identical(rN[[2]], rz[[2]]))
  invisible(TRUE)
}
tests[["pyscf.symm.parallel_vectors :: __description__"]] <- function() {
  stopifnot(isTRUE(symm_parallel_vectors(c(1, 2, 3), c(2, 4, 6))))
  stopifnot(isTRUE(symm_parallel_vectors(c(1, 2, 3), c(-1, -2, -3))))
  stopifnot(isFALSE(symm_parallel_vectors(c(1, 0, 0), c(1, 1, 0))))
  stopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 0), c(1, 1, 0))))
  stopifnot(isTRUE(symm_parallel_vectors(c(1, 1, 0), c(0, 0, 1e-7))))
  invisible(TRUE)
}
tests[["pyscf.symm.parallel_vectors :: v1"]] <- function() {
  stopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 2), c(0, 0, -5))))
  stopifnot(isFALSE(symm_parallel_vectors(c(0, 1, 2), c(0, 2, 1))))
  invisible(TRUE)
}
tests[["pyscf.symm.parallel_vectors :: v2"]] <- function() {
  stopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 2), c(0, 0, -5))))
  stopifnot(isFALSE(symm_parallel_vectors(c(0, 1, 2), c(0, 2, 1))))
  invisible(TRUE)
}
tests[["pyscf.symm.parallel_vectors :: tol"]] <- function() {
  v <- c(1e-3, 0, 0); w <- c(0, 1, 0)
  stopifnot(isFALSE(symm_parallel_vectors(v, w)))            # default tol 1e-5
  stopifnot(isTRUE(symm_parallel_vectors(v, w, tol = 1e-2)))  # v counts as zero
  stopifnot(isFALSE(symm_parallel_vectors(c(1, 0, 0), c(1, 0.01, 0), tol = 1e-2)))  # not used for the angle
  invisible(TRUE)
}
tests[["pyscf.symm.shift_atom :: __description__"]] <- function() {
  mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0)
  at <- symm_shift_atom(mol$`_atom`, c(0, 0, 1), diag(3))
  stopifnot(is.list(at), length(at) == 2, at[[1]][[1]] == "N", at[[2]][[1]] == "N")
  stopifnot(max(abs(at[[1]][[2]] - c(0, 0, -1))) < 1e-12)
  stopifnot(abs(at[[2]][[2]][3] - (mol$atom_coord(1L)[3] - 1)) < 1e-12)   # Bohr in, Bohr out
  invisible(TRUE)
}
tests[["pyscf.symm.shift_atom :: atoms"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  at <- symm_shift_atom(mol$`_atom`, c(0, 0, 0), diag(3))
  stopifnot(length(at) == mol$natm)
  for (i in 1:3) stopifnot(at[[i]][[1]] == mol$atom_symbol(i - 1L),
                           max(abs(at[[i]][[2]] - mol$atom_coord(i - 1L))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.shift_atom :: orig"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  o <- c(0.1, 0.2, 0.3)
  at <- symm_shift_atom(mol$`_atom`, o, diag(3))
  for (i in 1:3) stopifnot(max(abs(at[[i]][[2]] - (mol$atom_coord(i - 1L) - o))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.shift_atom :: axis"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  ax <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)
  o <- c(0, 0, 0.2)
  at <- symm_shift_atom(mol$`_atom`, o, ax)
  for (i in 1:3) stopifnot(max(abs(at[[i]][[2]] - as.vector(ax %*% (mol$atom_coord(i - 1L) - o)))) < 1e-12)
  stopifnot(abs(at[[2]][[2]][1] - mol$atom_coord(1L)[2]) < 1e-12)   # new x = old y
  invisible(TRUE)
}
tests[["pyscf.symm.so3_irrep_id2symb :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(symm_so3_irrep_id2symb(211L) == "d-2", symm_so3_irrep_id2symb(0L) == "s+0",
            symm_so3_irrep_id2symb(105L) == "p+0")
  stopifnot(is_err(symm_so3_irrep_id2symb(299L), "Unknown Irrep ID"))
  invisible(TRUE)
}
tests[["pyscf.symm.so3_irrep_id2symb :: irrep_id"]] <- function() {
  for (s in c("s+0", "p-1", "d+2", "f-3", "g+4"))
    stopifnot(symm_so3_irrep_id2symb(symm_so3_irrep_symb2id(s)) == s)
  stopifnot(symm_so3_irrep_id2symb(211L) == "d-2")
  invisible(TRUE)
}
tests[["pyscf.symm.so3_irrep_symb2id :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(symm_so3_irrep_symb2id("d-2") == 211L, symm_so3_irrep_symb2id("p+0") == 105L)
  stopifnot(symm_so3_irrep_symb2id("D-2") == 211L, symm_so3_irrep_symb2id("P+0") == 105L)
  stopifnot(is_err(symm_so3_irrep_symb2id("p+2")), is_err(symm_so3_irrep_symb2id("x-2")))
  invisible(TRUE)
}
tests[["pyscf.symm.so3_irrep_symb2id :: symb"]] <- function() {
  stopifnot(symm_so3_irrep_symb2id("s+0") == 0L, symm_so3_irrep_symb2id("f+3") == 317L,
            symm_so3_irrep_symb2id("p-1") == 106L)
  invisible(TRUE)
}
tests[["pyscf.symm.sort_coords :: __description__"]] <- function() {
  X <- matrix(c(0.1, 0, 0,
                0,   1, 0,
                -1,  2, 3), ncol = 3, byrow = TRUE)
  S <- symm_sort_coords(X)
  stopifnot(all(dim(S) == dim(X)), identical(S, X[as.integer(symm_argsort_coords(X)) + 1L, ]))
  stopifnot(identical(S, X[c(3, 2, 1), ]))
  stopifnot(identical(symm_sort_coords(X, tol = 0.5), X[as.integer(symm_argsort_coords(X, tol = 0.5)) + 1L, ]))
  stopifnot(identical(symm_sort_coords(X, tol = 0.5), X[c(3, 1, 2), ]))
  invisible(TRUE)
}
tests[["pyscf.symm.sort_coords :: coords"]] <- function() {
  X <- matrix(c(0.1, 0, 0,
                0,   1, 0,
                -1,  2, 3), ncol = 3, byrow = TRUE)
  S <- symm_sort_coords(X)
  stopifnot(is.matrix(S), ncol(S) == 3, all(diff(S[, 1]) >= 0))
  invisible(TRUE)
}
tests[["pyscf.symm.sort_coords :: decimals"]] <- function() {
  X <- matrix(c(0.1, 0, 0,
                0,   1, 0,
                -1,  2, 3), ncol = 3, byrow = TRUE)
  # argsort_coords with decimals = 0 would tie all x values; sort_coords ignores decimals
  stopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 0L)), c(0L, 1L, 2L)))
  S <- symm_sort_coords(X)
  for (dec in list(0L, 1L, 5L)) stopifnot(identical(symm_sort_coords(X, decimals = dec), S))
  invisible(TRUE)
}
tests[["pyscf.symm.symm_adapted_basis :: __description__"]] <- function() {
  n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  res <- symm_symm_adapted_basis(mol, "C2v", mol$`_symm_orig`, mol$`_symm_axes`)
  stopifnot(is.list(res), length(res) == 2, is.list(res[[1]]), is.integer(res[[2]]))
  stopifnot(identical(as.vector(res[[2]]), as.vector(mol$irrep_id)), length(res[[2]]) == 3)  # A2 absent
  stopifnot(all(sapply(res[[1]], nrow) == mol$nao), sum(sapply(res[[1]], ncol)) == mol$nao)
  for (i in seq_along(res[[1]])) stopifnot(max(abs(res[[1]][[i]] - mol$symm_orb[[i]])) < 1e-12)
  # Dooh is delegated to linearmole_symm_adapted_basis
  a <- symm_symm_adapted_basis(n2, "Dooh", n2$`_symm_orig`, n2$`_symm_axes`)
  b <- symm_linearmole_symm_adapted_basis(n2, "Dooh", n2$`_symm_orig`, n2$`_symm_axes`)
  stopifnot(identical(a, b))
  # D2h subgroup on N2 (8 irreps possible)
  d <- symm_symm_adapted_basis(n2, "D2h", n2$`_symm_orig`, n2$`_symm_axes`)
  stopifnot(all(d[[2]] %in% 0:7), sum(sapply(d[[1]], ncol)) == n2$nao)
  invisible(TRUE)
}
tests[["pyscf.symm.symm_adapted_basis :: orig"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  d <- c(0.3, -0.2, 0.5)
  m0 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  m1 <- gto_M(atom = sprintf("O %f %f %f; H %f %f %f; H %f %f %f", d[1], d[2], d[3],
              d[1], d[2] + 0.76, d[3] + 0.59, d[1], d[2] - 0.76, d[3] + 0.59), basis = "sto-3g", verbose = 0)
  r0 <- symm_symm_adapted_basis(m0, "C2v", 0)
  r1 <- symm_symm_adapted_basis(m1, "C2v", d / 0.52917721092)
  stopifnot(identical(r0[[2]], r1[[2]]))
  for (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1[[1]][[i]])) < 1e-10)
  stopifnot(is_err(symm_symm_adapted_basis(m1, "C2v", 0)))   # atoms off the symmetry elements
  invisible(TRUE)
}
tests[["pyscf.symm.symm_adapted_basis :: coordinates"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  # water in the xy plane with the C2 axis along x: frame rows (-z, y, x) put C2 on z and the plane in yz
  mw <- gto_M(atom = "O 0 0 0; H 0.59 0.76 0; H 0.59 -0.76 0", basis = "sto-3g", verbose = 0)
  ax <- matrix(c(0,0,-1,  0,1,0,  1,0,0), 3, byrow = TRUE)
  r <- symm_symm_adapted_basis(mw, "C2v", 0, ax)
  ref <- symm_symm_adapted_basis(gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0), "C2v", 0)
  stopifnot(identical(r[[2]], ref[[2]]), identical(sapply(r[[1]], ncol), sapply(ref[[1]], ncol)))
  stopifnot(identical(symm_symm_adapted_basis(mw, "Cs", 0, NULL), symm_symm_adapted_basis(mw, "Cs", 0, diag(3))))
  stopifnot(is_err(symm_symm_adapted_basis(mw, "C2v", 0, NULL)))
  invisible(TRUE)
}
tests[["pyscf.symm.symm_ops :: __description__"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  ops <- symm_symm_ops("C2v")
  stopifnot(is.list(ops), identical(names(ops), c("E", "C2z", "C2x", "C2y", "i", "sz", "sx", "sy")))
  for (n in setdiff(names(ops), "i")) stopifnot(all(dim(ops[[n]]) == c(3, 3)))
  stopifnot(length(ops$i) == 1, ops$i == -1)
  stopifnot(identical(ops$C2z, diag(c(-1, -1, 1))), identical(ops$sx, diag(c(-1, 1, 1))))
  stopifnot(identical(symm_symm_ops("D2h"), ops), identical(symm_symm_ops("Cs"), ops))
  stopifnot(is_err(symm_symm_ops("C2v", diag(3)), "TODO"))
  invisible(TRUE)
}
tests[["pyscf.symm.symm_ops :: axes"]] <- function() {
  is_err <- function(expr, pattern = NULL) {
    e <- tryCatch({ expr; NULL }, error = function(e) e)
    !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))
  }
  stopifnot(is.list(symm_symm_ops("D2h", NULL)))
  stopifnot(is_err(symm_symm_ops("D2h", diag(3))), is_err(symm_symm_ops("D2h", 1)))
  invisible(TRUE)
}
tests[["pyscf.symm.symmetrize_matrix :: __description__"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  S <- mol$intor("int1e_ovlp")
  so <- mol$symm_orb
  blk <- symm_symmetrize_matrix(S, so)
  stopifnot(is.list(blk), length(blk) == length(so))
  for (i in seq_along(so)) {
    C <- so[[i]]
    stopifnot(all(dim(blk[[i]]) == ncol(C)), max(abs(blk[[i]] - Conj(t(C)) %*% S %*% C)) < 1e-12)
  }
  # complex coefficients: Conj(t(C)) is used
  Cz <- list(so[[1]] * complex(real = 0, imaginary = 1))
  bz <- symm_symmetrize_matrix(S, Cz)
  stopifnot(max(Mod(bz[[1]] - blk[[1]])) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.symmetrize_matrix :: mat"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  mf <- scf_RHF(mol); mf$kernel()
  F <- mf$get_fock()
  blk <- symm_symmetrize_matrix(F, mol$symm_orb)
  e <- sort(unlist(lapply(seq_along(blk), function(i) {
    S <- symm_symmetrize_matrix(mf$get_ovlp(), mol$symm_orb)[[i]]
    Re(eigen(solve(S) %*% blk[[i]])$values) })))
  stopifnot(max(abs(e - sort(as.vector(mf$mo_energy)))) < 1e-5)
  invisible(TRUE)
}
tests[["pyscf.symm.symmetrize_matrix :: so"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)
  sab <- symm_symm_adapted_basis(mol, "C2v", mol$`_symm_orig`, mol$`_symm_axes`)
  blk <- symm_symmetrize_matrix(mol$intor("int1e_kin"), sab[[1]])
  stopifnot(length(blk) == length(sab[[2]]), identical(unname(sapply(blk, nrow)), unname(sapply(sab[[1]], ncol))))
  invisible(TRUE)
}
tests[["pyscf.symm.SymmSys :: __description__"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  s <- symm_SymmSys(mol$`_atom`)
  stopifnot(identical(sort(names(s$atomtypes)), c("H", "O")))
  stopifnot(length(s$group_atoms_by_distance) == 2, length(s$charge_center) == 3)
  stopifnot(isFALSE(s$has_icenter()), isTRUE(s$has_rotation(c(0, 0, 1), 2L)),
            isTRUE(s$has_mirror(c(1, 0, 0))), isFALSE(s$has_mirror(c(0, 0, 1))))
  stopifnot(!is.null(s$search_possible_rotations()))
  n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0)
  stopifnot(isTRUE(symm_SymmSys(n2$`_atom`)$has_icenter()))
  stopifnot(symm_detect_symm(mol$`_atom`)[[1]] == "C2v")
  invisible(TRUE)
}
tests[["pyscf.symm.SymmSys :: atoms"]] <- function() {
  mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)
  s <- symm_SymmSys(mol$`_atom`)
  stopifnot(nrow(s$atoms) == mol$natm)
  stopifnot(max(abs(s$atoms[, 2:4] - (mol$atom_coords() - matrix(s$charge_center, 3, 3, byrow = TRUE)))) < 1e-12)
  invisible(TRUE)
}
tests[["pyscf.symm.SymmSys :: basis"]] <- function() {
  atoms <- list(list("O", c(0, 0, 0)), list("H1", c(0, 1.4, 1.1)), list("H", c(0, -1.4, 1.1)))
  types <- function(b) sort(names(symm_SymmSys(atoms, b)$atomtypes))
  stopifnot(identical(types(NULL), c("H", "H1", "O")))
  stopifnot(identical(types(list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g")), c("H", "O")))
  stopifnot(identical(types(list(O = "sto-3g", H = "sto-3g", H1 = "6-31g")), c("H", "H1", "O")))
  invisible(TRUE)
}
tests[["pyscf.symm.tot_parity_odd :: __description__"]] <- function() {
  stopifnot(symm_tot_parity_odd("E", 2L, -2L) == 0)
  stopifnot(symm_tot_parity_odd("C2x", 2L, -2L) == 1, symm_tot_parity_odd("C2z", 2L, -2L) == 0)  # d_xy
  stopifnot(symm_tot_parity_odd("i", 1L, 0L) == 1, symm_tot_parity_odd("i", 2L, 1L) == 0)
  for (op in c("E", "C2x", "C2y", "C2z", "i", "sx", "sy", "sz"))
    stopifnot(symm_tot_parity_odd(op, 0L, 0L) == 0, symm_tot_parity_odd(op, 1L, 1L) %in% c(0, 1))
  invisible(TRUE)
}
tests[["pyscf.symm.tot_parity_odd :: op"]] <- function() {
  # p_z (l = 1, m = 1) is odd under C2x, C2y, i and sz
  odd <- sapply(c("E", "C2x", "C2y", "C2z", "i", "sx", "sy", "sz"), function(o) symm_tot_parity_odd(o, 1L, 1L))
  stopifnot(identical(as.integer(odd), c(0L, 1L, 1L, 0L, 1L, 0L, 0L, 1L)))
  invisible(TRUE)
}
tests[["pyscf.symm.tot_parity_odd :: m"]] <- function() {
  # l = 1: m = -1, 0, 1 are p_x, p_y, p_z
  stopifnot(symm_tot_parity_odd("sx", 1L, -1L) == 1, symm_tot_parity_odd("sy", 1L, 0L) == 1,
            symm_tot_parity_odd("sz", 1L, 1L) == 1, symm_tot_parity_odd("sx", 1L, 1L) == 0)
  # l = 2: m = 0 is d_z2 (even under all), m = -2 is d_xy (odd under sx and sy)
  for (o in c("C2x", "C2y", "C2z", "i", "sx", "sy", "sz")) stopifnot(symm_tot_parity_odd(o, 2L, 0L) == 0)
  stopifnot(symm_tot_parity_odd("sx", 2L, -2L) == 1, symm_tot_parity_odd("sy", 2L, -2L) == 1,
            symm_tot_parity_odd("sz", 2L, -2L) == 0)
  invisible(TRUE)
}
failed <- 0L
for (nm in names(tests)) {
  f <- tests[[nm]]
  environment(f) <- new.env(parent = globalenv())
  res <- tryCatch({ f(); NULL }, error = function(e) conditionMessage(e))
  if (is.null(res)) cat("PASS", nm, "\n") else {
    failed <- failed + 1L
    cat("FAIL", nm, ":", gsub("\n", " ", res), "\n")
  }
}
cat(sprintf("%d tests, %d failed\n", length(tests), failed))
if (failed > 0L) quit(status = 1)
