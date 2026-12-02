"""R tests for the curated help texts of pyscf.symm objects (param_docs_symm.py,
PySCF 2.15.0, RPySCF wrappers).

TESTS       = {python path: {key: R test code}}     key = argument name or "__description__"
BASIS       = {python path: {key: "source" | "prose"}}   (every key in TESTS and UNTESTED)
UNTESTED    = {python path: {key: reason}}
CORRECTIONS = {python path: {key: corrected Rd text}}    (the TESTS entry tests the corrected text)

All texts are reconstructed from the PySCF 2.15.0 source (these objects have no
docstrings), so every BASIS entry is "source". The R script param_tests_symm.R runs
every test in TESTS.
"""

TESTS = {
    'pyscf.symm.argsort_coords': {
        '__description__':
            'stopifnot(exists("symm_argsort_coords"))\nX <- matrix(c(1, 0, 0,\n              0, 1, 0,\n              0, 0, 1,\n              0, 1, -1), ncol = 3, byrow = TRUE)\nidx <- symm_argsort_coords(X)\nstopifnot(identical(as.integer(idx), c(2L, 3L, 1L, 0L)))   # x, then y, then z; 0-based\nstopifnot(identical(as.integer(idx), as.integer(order(X[,1], X[,2], X[,3]) - 1)))\n# nearly equal x values (0 and 0.001) compare equal, so y decides\nY <- matrix(c(0.001, 0, 0,\n              0, 1, 0,\n              0, -1, 0), ncol = 3, byrow = TRUE)\nstopifnot(identical(as.integer(symm_argsort_coords(Y)), c(2L, 0L, 1L)))\n# truncation toward zero: with spacing 1 (decimals = 0), x = -1 and x = 0 tie (y decides),\n# while x = 1 and x = 2 do not\nZ <- matrix(c(-1, 1, 0,   0, 0, 0), ncol = 3, byrow = TRUE)\nstopifnot(identical(as.integer(symm_argsort_coords(Z, decimals = 0L)), c(1L, 0L)))\nW <- matrix(c(2, 0, 0,   1, 1, 0), ncol = 3, byrow = TRUE)\nstopifnot(identical(as.integer(symm_argsort_coords(W, decimals = 0L)), c(1L, 0L)))\n',
        'coords':
            'X <- matrix(c(2, 0, 0,  -1, 5, 5,  0.5, 1, 1), ncol = 3, byrow = TRUE)\nidx <- as.integer(symm_argsort_coords(X))\nstopifnot(length(idx) == nrow(X), identical(idx, c(1L, 2L, 0L)))\n',
        'decimals':
            '# x = 0 and 0.1: with decimals = 0 the spacing is 1 (2^0), so they tie and y decides;\n# with decimals = 1 the spacing is 1/8 (2^floor(3.32)), so x decides\nX <- matrix(c(0.1, 0, 0,\n              0,   1, 0), ncol = 3, byrow = TRUE)\nstopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 0L)), c(0L, 1L)))\nstopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 1L)), c(1L, 0L)))\n# NULL: spacing from tol (default 0.05 -> 1/16), so 0.1 and 0 differ\nstopifnot(identical(as.integer(symm_argsort_coords(X)), c(1L, 0L)))\nstopifnot(identical(as.integer(symm_argsort_coords(X, tol = 0.5)), c(0L, 1L)))\n',
    },
    'pyscf.symm.as_subgroup': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nres <- symm_as_subgroup("D6h", diag(3))\nstopifnot(is.list(res), length(res) == 2, res[[1]] == "D2h", all(dim(res[[2]]) == 3))\nstopifnot(identical(res, symm_get_subgroup("D6h", diag(3))))\nres <- symm_as_subgroup("D6h", diag(3), "C2v")\nstopifnot(res[[1]] == "C2v")\n# C2v -> Cs rotates the axes\nres <- symm_as_subgroup("C2v", diag(3), "Cs")\nstopifnot(res[[1]] == "Cs", max(abs(res[[2]] - diag(3))) > 0.5)\n# C3v is not listed for D2h\nstopifnot(is_err(symm_as_subgroup("D6h", diag(3), "C3v"), "C3v not in"))\n',
        'topgroup':
            'ax <- matrix(c(0,1,0, 0,0,1, 1,0,0), 3, byrow = TRUE)\nstopifnot(symm_as_subgroup("D6h", ax)[[1]] == "D2h")\nstopifnot(symm_as_subgroup("Td", ax)[[1]] == "D2")\nstopifnot(symm_as_subgroup("C3v", ax)[[1]] == "Cs")\n',
        'axes':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g",\n             verbose = 0, symmetry = TRUE)\nds <- symm_detect_symm(mol$`_atom`)\nstopifnot(ds[[1]] == "C2v")\nres <- symm_as_subgroup(ds[[1]], ds[[3]])\nstopifnot(res[[1]] == "C2v", max(abs(res[[2]] - ds[[3]])) < 1e-12)\n',
        'subgroup':
            'r0 <- symm_as_subgroup("D6h", diag(3))\nstopifnot(identical(symm_as_subgroup("D6h", diag(3), NULL), r0))\nstopifnot(identical(symm_as_subgroup("D6h", diag(3), 3), r0))   # not a string\nstopifnot(symm_as_subgroup("D6h", diag(3), "Cs")[[1]] == "Cs")\nstopifnot(symm_as_subgroup("D6h", diag(3), "c2v")[[1]] == "C2v")\n',
    },
    'pyscf.symm.casimir_tensors': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nr <- matrix(c(1, 0, 0,\n              0, 2, 0,\n              1, 1, 3), ncol = 3, byrow = TRUE)\nq <- as.array(c(1, 2, 0.5))\nt1 <- symm_casimir_tensors(r, q, 1L)\nqv <- as.vector(q)\nstopifnot(max(abs(as.vector(t1) - colSums(qv * r))) < 1e-12)\nt2 <- symm_casimir_tensors(r, q, 2L)\nref2 <- t(r) %*% (qv * r)\nstopifnot(all(dim(t2) == c(3, 3)), max(abs(t2 - ref2)) < 1e-12)\nt3 <- symm_casimir_tensors(r, q, 3L)\nref3 <- array(0, c(3, 3, 3))\nfor (i in 1:3) ref3 <- ref3 + qv[i] * outer(outer(r[i, ], r[i, ]), r[i, ])\nstopifnot(all(dim(t3) == c(3, 3, 3)), max(abs(t3 - ref3)) < 1e-12)\nstopifnot(is_err(symm_casimir_tensors(r, q, 4L)), is_err(symm_casimir_tensors(r, q, 0L)))\n',
        'r':
            'r <- matrix(c(1, 0, 0,\n              0, 2, 0,\n              1, 1, 3), ncol = 3, byrow = TRUE)\nq <- as.array(c(1, 2, 0.5))\nt1 <- symm_casimir_tensors(r[1:2, ], q[1:2], 1L)\nstopifnot(max(abs(as.vector(t1) - c(1, 4, 0))) < 1e-12)\n',
        'q':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nr <- matrix(c(1, 0, 0,\n              0, 2, 0,\n              1, 1, 3), ncol = 3, byrow = TRUE)\nq <- as.array(c(1, 2, 0.5))\nstopifnot(max(abs(as.vector(symm_casimir_tensors(r, q, 1L)) - c(1.5, 4.5, 1.5))) < 1e-12)\nstopifnot(is_err(symm_casimir_tensors(r, c(1, 2, 0.5), 1L)))\n',
        'order':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nr <- matrix(c(1, 0, 0,\n              0, 2, 0,\n              1, 1, 3), ncol = 3, byrow = TRUE)\nq <- as.array(c(1, 2, 0.5))\nstopifnot(length(symm_casimir_tensors(r, q, 1L)) == 3)\nstopifnot(all(dim(symm_casimir_tensors(r, q, 2L)) == c(3, 3)))\nstopifnot(all(dim(symm_casimir_tensors(r, q, 3L)) == c(3, 3, 3)))\nstopifnot(is_err(symm_casimir_tensors(r, q, 5L)))\n',
    },
    'pyscf.symm.closest_axes': {
        '__description__':
            'ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)\nres <- unlist(symm_closest_axes(ax, diag(3)))\nstopifnot(identical(as.integer(res), c(1L, 2L, 0L)))   # x is row 1, y row 2, z row 0\n# antiparallel rows count as closest too\nres2 <- unlist(symm_closest_axes(-ax, diag(3)))\nstopifnot(identical(as.integer(res2), c(1L, 2L, 0L)))\n',
        'axes':
            'ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)\n# slightly tilted rows still match\nth <- 0.1; R <- matrix(c(cos(th), -sin(th), 0, sin(th), cos(th), 0, 0, 0, 1), 3, byrow = TRUE)\nres <- unlist(symm_closest_axes(ax %*% t(R), diag(3)))\nstopifnot(identical(as.integer(res), c(1L, 2L, 0L)))\n',
        'ref':
            'ax <- matrix(c(0,0,1,  1,0,0,  0,1,0), 3, byrow = TRUE)\nref <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)   # ref x = old y, ref z = old x\nres <- unlist(symm_closest_axes(ax, ref))\nstopifnot(identical(as.integer(res), c(2L, 0L, 1L)))\n',
    },
    'pyscf.symm.direct_prod': {
        '__description__':
            'a <- as.array(c(0L, 1L, 2L, 3L))\nm <- symm_direct_prod(a, as.array(c(1L, 3L)), "C2v")\nstopifnot(all(dim(m) == c(4, 2)), identical(as.vector(m), as.vector(outer(c(0L,1L,2L,3L), c(1L,3L), bitwXor))))\n# Coov: A1 = 0, A2 = 1, E1x = 2, E1y = 3\nids <- as.array(sapply(c("A1", "A2", "E1x", "E1y"), function(s) symm_linearmole_irrep_symb2id("Coov", s)))\nstopifnot(identical(as.vector(ids), c(0L, 1L, 2L, 3L)))\nm <- symm_direct_prod(ids, ids, "Coov")\nstopifnot(m[3, 4] == -1, m[4, 3] == -1, m[3, 3] == 0, m[4, 4] == 0, m[2, 3] == 3, m[1, 3] == 2)\n# Dooh: A1u x E1gx = E1ux; E1gx x E1ux = -1\nd <- function(s) symm_linearmole_irrep_symb2id("Dooh", s)\nm <- symm_direct_prod(as.array(c(d("A1u"), d("E1gx"))), as.array(c(d("E1gx"), d("E1ux"))), "Dooh")\nstopifnot(m[1, 1] == d("E1ux"), m[2, 2] == -1, m[2, 1] == 0)\n# SO3: s x p = p; p+0 x p-1 = -1; p-1 x p-1 = 0\nso <- as.array(c(symm_so3_irrep_symb2id("s+0"), symm_so3_irrep_symb2id("p+0"), symm_so3_irrep_symb2id("p-1")))\nm <- symm_direct_prod(so, so, "SO3")\nstopifnot(m[1, 2] == so[2], m[2, 3] == -1, m[3, 3] == 0)\n',
        'orbsym1':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\no1 <- as.array(c(symm_irrep_name2id("C2v", "A1"), symm_irrep_name2id("C2v", "B2")))\no2 <- as.array(c(symm_irrep_name2id("C2v", "B1"), symm_irrep_name2id("C2v", "B2"), 0L))\nm <- symm_direct_prod(o1, o2, "C2v")\nstopifnot(all(dim(m) == c(2, 3)))\nstopifnot(symm_irrep_id2name("C2v", m[2, 1]) == "A2", m[2, 2] == 0)\nstopifnot(is_err(symm_direct_prod(c(0L, 3L), o2, "C2v")))\n',
        'orbsym2':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\no1 <- as.array(c(symm_irrep_name2id("C2v", "A1"), symm_irrep_name2id("C2v", "B2")))\no2 <- as.array(c(symm_irrep_name2id("C2v", "B1"), symm_irrep_name2id("C2v", "B2"), 0L))\nm <- symm_direct_prod(o1, o2, "C2v")\nstopifnot(all(dim(m) == c(2, 3)))\nstopifnot(symm_irrep_id2name("C2v", m[2, 1]) == "A2", m[2, 2] == 0)\nstopifnot(all(symm_direct_prod(o1, as.vector(o2), "C2v") == m))   # plain vector: D2h-type ok\nfor (g in c("SO3", "Dooh", "Coov")) stopifnot(is_err(symm_direct_prod(as.array(c(0L, 2L)), c(2L, 3L), g)))\n',
        'groupname':
            'a <- as.array(c(2L, 3L)); b <- as.array(c(2L, 3L))\nx <- bitwXor(c(2L, 3L, 2L, 3L), c(2L, 2L, 3L, 3L))\nstopifnot(identical(as.vector(symm_direct_prod(a, b, "D2h")), x))\nstopifnot(identical(as.vector(symm_direct_prod(a, b, "C2v")), x))\nstopifnot(identical(as.vector(symm_direct_prod(a, b, "anything")), x))\nstopifnot(identical(as.vector(symm_direct_prod(a, b)), x))   # default D2h\nmc <- symm_direct_prod(a, b, "Coov")\nstopifnot(mc[1, 2] == -1, mc[1, 1] == 0)\nmd <- symm_direct_prod(a, b, "Dooh")\nstopifnot(md[1, 2] == -1)\n',
    },
    'pyscf.symm.dump_symm_adapted_basis': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nmol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\nmol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nstopifnot(is_err(symm_dump_symm_adapted_basis(mol, mol$symm_orb), "PointGroupSymmetryError: TODO"))\n',
        'so':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nmol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\nstopifnot(is_err(symm_dump_symm_adapted_basis(mol, NULL), "TODO"))\nstopifnot(is_err(symm_dump_symm_adapted_basis(mol, list(diag(7))), "TODO"))\n',
    },
    'pyscf.symm.get_subgroup': {
        '__description__':
            'I3 <- diag(3)\nfor (g in c("D2h", "C2v", "Cs", "C1", "SO3", "Dooh", "Coov")) {\n  r <- symm_get_subgroup(g, I3)\n  stopifnot(is.list(r), length(r) == 2, r[[1]] == g, identical(r[[2]], I3))\n}\nstopifnot(symm_get_subgroup("D6h", I3)[[1]] == "D2h", symm_get_subgroup("Oh", I3)[[1]] == "D2h",\n          symm_get_subgroup("Td", I3)[[1]] == "D2", symm_get_subgroup("C4v", I3)[[1]] == "C2v",\n          symm_get_subgroup("S4", I3)[[1]] == "C2")\nr <- symm_get_subgroup("C3v", I3)\nstopifnot(r[[1]] == "Cs", identical(r[[2]], I3[c(2, 3, 1), ]))\n',
        'axes':
            'ax <- matrix(c(0,1,0, 0,0,1, 1,0,0), 3, byrow = TRUE)\nstopifnot(identical(symm_get_subgroup("C2v", ax)[[2]], ax))       # unchanged\nstopifnot(identical(symm_get_subgroup("D3h", ax)[[2]], ax[c(2, 3, 1), ]))  # reordered\nr <- symm_get_subgroup("Td", ax)[[2]]                               # rows re-assigned to x, y, z\nstopifnot(max(abs(r - diag(3))) < 1e-12)\nstopifnot(all(apply(r, 1, function(v) any(apply(ax, 1, function(w) all(v == w))))))\n',
    },
    'pyscf.symm.householder': {
        '__description__':
            'v <- c(1, 2, -2)\nH <- symm_householder(v)\nu <- v / sqrt(sum(v^2))\nstopifnot(all(dim(H) == 3), max(abs(H - (diag(3) - 2 * u %*% t(u)))) < 1e-12)\nstopifnot(max(abs(H %*% v + v)) < 1e-12)                 # normal is reversed\np <- c(2, -1, 0); stopifnot(abs(sum(p * v)) < 1e-12, max(abs(H %*% p - p)) < 1e-12)  # in-plane kept\nstopifnot(max(abs(symm_householder(c(0, 0, 2)) - diag(c(1, 1, -1)))) < 1e-12)\n',
        'vec':
            'stopifnot(max(abs(symm_householder(c(0, 3, 0)) - symm_householder(c(0, 1, 0)))) < 1e-12)\nstopifnot(max(abs(symm_householder(c(1, 1, 1)) - symm_householder(c(5, 5, 5)))) < 1e-12)\n',
    },
    'pyscf.symm.irrep_name': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(is_err(symm_irrep_name("C2v", 0L), "PointGroupSymmetryError.*irrep_id2name"))\nstopifnot(symm_irrep_id2name("C2v", 0L) == "A1")\n',
        'pgname':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nfor (g in c("C2v", "D2h", "nonsense")) stopifnot(is_err(symm_irrep_name(g, 0L), "obsoleted"))\n',
        'irrep_id':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nfor (i in c(0L, 1L, 99L)) stopifnot(is_err(symm_irrep_name("C2v", i), "obsoleted"))\n',
    },
    'pyscf.symm.linearmole_irrep_id2symb': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(symm_linearmole_irrep_id2symb("Dooh", 0L) == "A1g",\n          symm_linearmole_irrep_id2symb("Dooh", 7L) == "E1ux",\n          symm_linearmole_irrep_id2symb("Coov", 2L) == "E1x")\ns <- symm_linearmole_irrep_id2symb("Dooh", 10L); stopifnot(is.character(s), length(s) == 1, s == "E2gx")\nstopifnot(is_err(symm_linearmole_irrep_id2symb("C2v", 0L), "Incorrect cylindrical"))\nstopifnot(is_err(symm_linearmole_irrep_id2symb("Coov", 14L), "Incorrect Coov"))\nstopifnot(is_err(symm_linearmole_irrep_id2symb("Dooh", 9L)))\n',
        'irrep_id':
            'for (s in c("A1g", "A2u", "E1gy", "E1ux", "E2uy", "E3gx"))\n  stopifnot(symm_linearmole_irrep_id2symb("Dooh", symm_linearmole_irrep_symb2id("Dooh", s)) == s)\nfor (s in c("A1", "A2", "E1y", "E2x", "E3y"))\n  stopifnot(symm_linearmole_irrep_id2symb("Coov", symm_linearmole_irrep_symb2id("Coov", s)) == s)\n',
    },
    'pyscf.symm.linearmole_irrep_symb2id': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(symm_linearmole_irrep_symb2id("Coov", "E1x") == 2L,\n          symm_linearmole_irrep_symb2id("Dooh", "E1ux") == 7L,\n          symm_linearmole_irrep_symb2id("Dooh", "A1g") == 0L)\nstopifnot(is.numeric(symm_linearmole_irrep_symb2id("Dooh", "E2gx")))\nstopifnot(is_err(symm_linearmole_irrep_symb2id("D2h", "Ag"), "Incorrect cylindrical"))\nstopifnot(is_err(symm_linearmole_irrep_symb2id("Coov", "E1g"), "Incorrect Coov"))\nstopifnot(is_err(symm_linearmole_irrep_symb2id("Dooh", "Q"), "Incorrect Dooh"))\n',
        'symb':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(symm_linearmole_irrep_symb2id("Dooh", "A1g") == 0L,\n          symm_linearmole_irrep_symb2id("Dooh", "E1ux") == 7L,\n          symm_linearmole_irrep_symb2id("Coov", "E1x") == 2L)\nstopifnot(symm_linearmole_irrep_symb2id("Dooh", "E3ux") == 17L)\nstopifnot(is_err(symm_linearmole_irrep_symb2id("Coov", "E1ux")))\n',
    },
    'pyscf.symm.linearmole_symm_adapted_basis': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nmol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nres <- symm_linearmole_symm_adapted_basis(mol, "Dooh", mol$`_symm_orig`, mol$`_symm_axes`)\nstopifnot(is.list(res), length(res) == 2, is.list(res[[1]]), is.integer(res[[2]]))\nstopifnot(length(res[[1]]) == length(res[[2]]))\nstopifnot(all(sapply(res[[1]], nrow) == mol$nao), sum(sapply(res[[1]], ncol)) == mol$nao)\nstopifnot(identical(as.vector(res[[2]]), as.vector(mol$irrep_id)))\nfor (i in seq_along(res[[1]])) stopifnot(max(abs(res[[1]][[i]] - mol$symm_orb[[i]])) < 1e-12)\nco <- gto_M(atom = "C 0 0 0; O 0 0 1.13", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nr2 <- symm_linearmole_symm_adapted_basis(co, "Coov", co$`_symm_orig`, co$`_symm_axes`)\nstopifnot(sum(sapply(r2[[1]], ncol)) == co$nao, all(r2[[2]] %in% c(0L, 1L, 2L, 3L)))\nmc <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0, cart = TRUE)\nstopifnot(is_err(symm_linearmole_symm_adapted_basis(mc, "Dooh")))\nstopifnot(is_err(symm_linearmole_symm_adapted_basis(mol, "D2h")))\n',
        'orig':
            '# a molecule shifted by d (Angstrom) with orig = d (Bohr) gives the same basis as the\n# unshifted molecule with orig = 0\nd <- c(0.3, -0.2, 0.5)\nm0 <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0)\nm1 <- gto_M(atom = sprintf("N %f %f %f; N %f %f %f", d[1], d[2], d[3] - 0.55, d[1], d[2], d[3] + 0.55),\n            basis = "sto-3g", verbose = 0)\nr0 <- symm_linearmole_symm_adapted_basis(m0, "Dooh", 0)\nr1 <- symm_linearmole_symm_adapted_basis(m1, "Dooh", d / 0.52917721092)\nstopifnot(identical(r0[[2]], r1[[2]]), length(r0[[2]]) == 6)\nfor (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1[[1]][[i]])) < 1e-10)\nr1b <- symm_linearmole_symm_adapted_basis(m1, "Dooh", 0)    # pairing found by sorting: same result\nstopifnot(identical(r1b[[2]], r0[[2]]))\nfor (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1b[[1]][[i]])) < 1e-10)\n',
        'coordinates':
            '# molecule along x: the symmetry frame needs z = x\nmx <- gto_M(atom = "N -0.55 0 0; N 0.55 0 0", basis = "sto-3g", verbose = 0)\nax <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)\nrN <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, NULL)\nrI <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, diag(3))\nstopifnot(identical(rN, rI))\nrA <- symm_linearmole_symm_adapted_basis(mx, "Dooh", 0, ax)\nmz <- gto_M(atom = "N 0 0 -0.55; N 0 0 0.55", basis = "sto-3g", verbose = 0)\nrz <- symm_linearmole_symm_adapted_basis(mz, "Dooh")\nstopifnot(identical(rA[[2]], rz[[2]]), identical(sapply(rA[[1]], ncol), sapply(rz[[1]], ncol)))\nstopifnot(!identical(rN[[2]], rz[[2]]))\n',
    },
    'pyscf.symm.parallel_vectors': {
        '__description__':
            'stopifnot(isTRUE(symm_parallel_vectors(c(1, 2, 3), c(2, 4, 6))))\nstopifnot(isTRUE(symm_parallel_vectors(c(1, 2, 3), c(-1, -2, -3))))\nstopifnot(isFALSE(symm_parallel_vectors(c(1, 0, 0), c(1, 1, 0))))\nstopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 0), c(1, 1, 0))))\nstopifnot(isTRUE(symm_parallel_vectors(c(1, 1, 0), c(0, 0, 1e-7))))\n',
        'v1':
            'stopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 2), c(0, 0, -5))))\nstopifnot(isFALSE(symm_parallel_vectors(c(0, 1, 2), c(0, 2, 1))))\n',
        'v2':
            'stopifnot(isTRUE(symm_parallel_vectors(c(0, 0, 2), c(0, 0, -5))))\nstopifnot(isFALSE(symm_parallel_vectors(c(0, 1, 2), c(0, 2, 1))))\n',
        'tol':
            'v <- c(1e-3, 0, 0); w <- c(0, 1, 0)\nstopifnot(isFALSE(symm_parallel_vectors(v, w)))            # default tol 1e-5\nstopifnot(isTRUE(symm_parallel_vectors(v, w, tol = 1e-2)))  # v counts as zero\nstopifnot(isFALSE(symm_parallel_vectors(c(1, 0, 0), c(1, 0.01, 0), tol = 1e-2)))  # not used for the angle\n',
    },
    'pyscf.symm.shift_atom': {
        '__description__':
            'mol <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0)\nat <- symm_shift_atom(mol$`_atom`, c(0, 0, 1), diag(3))\nstopifnot(is.list(at), length(at) == 2, at[[1]][[1]] == "N", at[[2]][[1]] == "N")\nstopifnot(max(abs(at[[1]][[2]] - c(0, 0, -1))) < 1e-12)\nstopifnot(abs(at[[2]][[2]][3] - (mol$atom_coord(1L)[3] - 1)) < 1e-12)   # Bohr in, Bohr out\n',
        'atoms':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\nat <- symm_shift_atom(mol$`_atom`, c(0, 0, 0), diag(3))\nstopifnot(length(at) == mol$natm)\nfor (i in 1:3) stopifnot(at[[i]][[1]] == mol$atom_symbol(i - 1L),\n                         max(abs(at[[i]][[2]] - mol$atom_coord(i - 1L))) < 1e-12)\n',
        'orig':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\no <- c(0.1, 0.2, 0.3)\nat <- symm_shift_atom(mol$`_atom`, o, diag(3))\nfor (i in 1:3) stopifnot(max(abs(at[[i]][[2]] - (mol$atom_coord(i - 1L) - o))) < 1e-12)\n',
        'axis':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\nax <- matrix(c(0,1,0,  0,0,1,  1,0,0), 3, byrow = TRUE)\no <- c(0, 0, 0.2)\nat <- symm_shift_atom(mol$`_atom`, o, ax)\nfor (i in 1:3) stopifnot(max(abs(at[[i]][[2]] - as.vector(ax %*% (mol$atom_coord(i - 1L) - o)))) < 1e-12)\nstopifnot(abs(at[[2]][[2]][1] - mol$atom_coord(1L)[2]) < 1e-12)   # new x = old y\n',
    },
    'pyscf.symm.so3_irrep_id2symb': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(symm_so3_irrep_id2symb(211L) == "d-2", symm_so3_irrep_id2symb(0L) == "s+0",\n          symm_so3_irrep_id2symb(105L) == "p+0")\nstopifnot(is_err(symm_so3_irrep_id2symb(299L), "Unknown Irrep ID"))\n',
        'irrep_id':
            'for (s in c("s+0", "p-1", "d+2", "f-3", "g+4"))\n  stopifnot(symm_so3_irrep_id2symb(symm_so3_irrep_symb2id(s)) == s)\nstopifnot(symm_so3_irrep_id2symb(211L) == "d-2")\n',
    },
    'pyscf.symm.so3_irrep_symb2id': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(symm_so3_irrep_symb2id("d-2") == 211L, symm_so3_irrep_symb2id("p+0") == 105L)\nstopifnot(symm_so3_irrep_symb2id("D-2") == 211L, symm_so3_irrep_symb2id("P+0") == 105L)\nstopifnot(is_err(symm_so3_irrep_symb2id("p+2")), is_err(symm_so3_irrep_symb2id("x-2")))\n',
        'symb':
            'stopifnot(symm_so3_irrep_symb2id("s+0") == 0L, symm_so3_irrep_symb2id("f+3") == 317L,\n          symm_so3_irrep_symb2id("p-1") == 106L)\n',
    },
    'pyscf.symm.sort_coords': {
        '__description__':
            'X <- matrix(c(0.1, 0, 0,\n              0,   1, 0,\n              -1,  2, 3), ncol = 3, byrow = TRUE)\nS <- symm_sort_coords(X)\nstopifnot(all(dim(S) == dim(X)), identical(S, X[as.integer(symm_argsort_coords(X)) + 1L, ]))\nstopifnot(identical(S, X[c(3, 2, 1), ]))\nstopifnot(identical(symm_sort_coords(X, tol = 0.5), X[as.integer(symm_argsort_coords(X, tol = 0.5)) + 1L, ]))\nstopifnot(identical(symm_sort_coords(X, tol = 0.5), X[c(3, 1, 2), ]))\n',
        'coords':
            'X <- matrix(c(0.1, 0, 0,\n              0,   1, 0,\n              -1,  2, 3), ncol = 3, byrow = TRUE)\nS <- symm_sort_coords(X)\nstopifnot(is.matrix(S), ncol(S) == 3, all(diff(S[, 1]) >= 0))\n',
        'decimals':
            'X <- matrix(c(0.1, 0, 0,\n              0,   1, 0,\n              -1,  2, 3), ncol = 3, byrow = TRUE)\n# argsort_coords with decimals = 0 would tie all x values; sort_coords ignores decimals\nstopifnot(identical(as.integer(symm_argsort_coords(X, decimals = 0L)), c(0L, 1L, 2L)))\nS <- symm_sort_coords(X)\nfor (dec in list(0L, 1L, 5L)) stopifnot(identical(symm_sort_coords(X, decimals = dec), S))\n',
    },
    'pyscf.symm.symm_adapted_basis': {
        '__description__':
            'n2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nmol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nres <- symm_symm_adapted_basis(mol, "C2v", mol$`_symm_orig`, mol$`_symm_axes`)\nstopifnot(is.list(res), length(res) == 2, is.list(res[[1]]), is.integer(res[[2]]))\nstopifnot(identical(as.vector(res[[2]]), as.vector(mol$irrep_id)), length(res[[2]]) == 3)  # A2 absent\nstopifnot(all(sapply(res[[1]], nrow) == mol$nao), sum(sapply(res[[1]], ncol)) == mol$nao)\nfor (i in seq_along(res[[1]])) stopifnot(max(abs(res[[1]][[i]] - mol$symm_orb[[i]])) < 1e-12)\n# Dooh is delegated to linearmole_symm_adapted_basis\na <- symm_symm_adapted_basis(n2, "Dooh", n2$`_symm_orig`, n2$`_symm_axes`)\nb <- symm_linearmole_symm_adapted_basis(n2, "Dooh", n2$`_symm_orig`, n2$`_symm_axes`)\nstopifnot(identical(a, b))\n# D2h subgroup on N2 (8 irreps possible)\nd <- symm_symm_adapted_basis(n2, "D2h", n2$`_symm_orig`, n2$`_symm_axes`)\nstopifnot(all(d[[2]] %in% 0:7), sum(sapply(d[[1]], ncol)) == n2$nao)\n',
        'orig':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nd <- c(0.3, -0.2, 0.5)\nm0 <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\nm1 <- gto_M(atom = sprintf("O %f %f %f; H %f %f %f; H %f %f %f", d[1], d[2], d[3],\n            d[1], d[2] + 0.76, d[3] + 0.59, d[1], d[2] - 0.76, d[3] + 0.59), basis = "sto-3g", verbose = 0)\nr0 <- symm_symm_adapted_basis(m0, "C2v", 0)\nr1 <- symm_symm_adapted_basis(m1, "C2v", d / 0.52917721092)\nstopifnot(identical(r0[[2]], r1[[2]]))\nfor (i in seq_along(r0[[1]])) stopifnot(max(abs(r0[[1]][[i]] - r1[[1]][[i]])) < 1e-10)\nstopifnot(is_err(symm_symm_adapted_basis(m1, "C2v", 0)))   # atoms off the symmetry elements\n',
        'coordinates':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\n# water in the xy plane with the C2 axis along x: frame rows (-z, y, x) put C2 on z and the plane in yz\nmw <- gto_M(atom = "O 0 0 0; H 0.59 0.76 0; H 0.59 -0.76 0", basis = "sto-3g", verbose = 0)\nax <- matrix(c(0,0,-1,  0,1,0,  1,0,0), 3, byrow = TRUE)\nr <- symm_symm_adapted_basis(mw, "C2v", 0, ax)\nref <- symm_symm_adapted_basis(gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0), "C2v", 0)\nstopifnot(identical(r[[2]], ref[[2]]), identical(sapply(r[[1]], ncol), sapply(ref[[1]], ncol)))\nstopifnot(identical(symm_symm_adapted_basis(mw, "Cs", 0, NULL), symm_symm_adapted_basis(mw, "Cs", 0, diag(3))))\nstopifnot(is_err(symm_symm_adapted_basis(mw, "C2v", 0, NULL)))\n',
    },
    'pyscf.symm.symm_ops': {
        '__description__':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nops <- symm_symm_ops("C2v")\nstopifnot(is.list(ops), identical(names(ops), c("E", "C2z", "C2x", "C2y", "i", "sz", "sx", "sy")))\nfor (n in setdiff(names(ops), "i")) stopifnot(all(dim(ops[[n]]) == c(3, 3)))\nstopifnot(length(ops$i) == 1, ops$i == -1)\nstopifnot(identical(ops$C2z, diag(c(-1, -1, 1))), identical(ops$sx, diag(c(-1, 1, 1))))\nstopifnot(identical(symm_symm_ops("D2h"), ops), identical(symm_symm_ops("Cs"), ops))\nstopifnot(is_err(symm_symm_ops("C2v", diag(3)), "TODO"))\n',
        'axes':
            'is_err <- function(expr, pattern = NULL) {\n  e <- tryCatch({ expr; NULL }, error = function(e) e)\n  !is.null(e) && (is.null(pattern) || grepl(pattern, conditionMessage(e)))\n}\nstopifnot(is.list(symm_symm_ops("D2h", NULL)))\nstopifnot(is_err(symm_symm_ops("D2h", diag(3))), is_err(symm_symm_ops("D2h", 1)))\n',
    },
    'pyscf.symm.symmetrize_matrix': {
        '__description__':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nS <- mol$intor("int1e_ovlp")\nso <- mol$symm_orb\nblk <- symm_symmetrize_matrix(S, so)\nstopifnot(is.list(blk), length(blk) == length(so))\nfor (i in seq_along(so)) {\n  C <- so[[i]]\n  stopifnot(all(dim(blk[[i]]) == ncol(C)), max(abs(blk[[i]] - Conj(t(C)) %*% S %*% C)) < 1e-12)\n}\n# complex coefficients: Conj(t(C)) is used\nCz <- list(so[[1]] * complex(real = 0, imaginary = 1))\nbz <- symm_symmetrize_matrix(S, Cz)\nstopifnot(max(Mod(bz[[1]] - blk[[1]])) < 1e-12)\n',
        'mat':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nmf <- scf_RHF(mol); mf$kernel()\nF <- mf$get_fock()\nblk <- symm_symmetrize_matrix(F, mol$symm_orb)\ne <- sort(unlist(lapply(seq_along(blk), function(i) {\n  S <- symm_symmetrize_matrix(mf$get_ovlp(), mol$symm_orb)[[i]]\n  Re(eigen(solve(S) %*% blk[[i]])$values) })))\nstopifnot(max(abs(e - sort(as.vector(mf$mo_energy)))) < 1e-5)\n',
        'so':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0, symmetry = TRUE)\nsab <- symm_symm_adapted_basis(mol, "C2v", mol$`_symm_orig`, mol$`_symm_axes`)\nblk <- symm_symmetrize_matrix(mol$intor("int1e_kin"), sab[[1]])\nstopifnot(length(blk) == length(sab[[2]]), identical(unname(sapply(blk, nrow)), unname(sapply(sab[[1]], ncol))))\n',
    },
    'pyscf.symm.SymmSys': {
        '__description__':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\ns <- symm_SymmSys(mol$`_atom`)\nstopifnot(identical(sort(names(s$atomtypes)), c("H", "O")))\nstopifnot(length(s$group_atoms_by_distance) == 2, length(s$charge_center) == 3)\nstopifnot(isFALSE(s$has_icenter()), isTRUE(s$has_rotation(c(0, 0, 1), 2L)),\n          isTRUE(s$has_mirror(c(1, 0, 0))), isFALSE(s$has_mirror(c(0, 0, 1))))\nstopifnot(!is.null(s$search_possible_rotations()))\nn2 <- gto_M(atom = "N 0 0 0; N 0 0 1.1", basis = "sto-3g", verbose = 0)\nstopifnot(isTRUE(symm_SymmSys(n2$`_atom`)$has_icenter()))\nstopifnot(symm_detect_symm(mol$`_atom`)[[1]] == "C2v")\n',
        'atoms':
            'mol <- gto_M(atom = "O 0 0 0; H 0 0.76 0.59; H 0 -0.76 0.59", basis = "sto-3g", verbose = 0)\ns <- symm_SymmSys(mol$`_atom`)\nstopifnot(nrow(s$atoms) == mol$natm)\nstopifnot(max(abs(s$atoms[, 2:4] - (mol$atom_coords() - matrix(s$charge_center, 3, 3, byrow = TRUE)))) < 1e-12)\n',
        'basis':
            'atoms <- list(list("O", c(0, 0, 0)), list("H1", c(0, 1.4, 1.1)), list("H", c(0, -1.4, 1.1)))\ntypes <- function(b) sort(names(symm_SymmSys(atoms, b)$atomtypes))\nstopifnot(identical(types(NULL), c("H", "H1", "O")))\nstopifnot(identical(types(list(O = "sto-3g", H = "sto-3g", H1 = "sto-3g")), c("H", "O")))\nstopifnot(identical(types(list(O = "sto-3g", H = "sto-3g", H1 = "6-31g")), c("H", "H1", "O")))\n',
    },
    'pyscf.symm.tot_parity_odd': {
        '__description__':
            'stopifnot(symm_tot_parity_odd("E", 2L, -2L) == 0)\nstopifnot(symm_tot_parity_odd("C2x", 2L, -2L) == 1, symm_tot_parity_odd("C2z", 2L, -2L) == 0)  # d_xy\nstopifnot(symm_tot_parity_odd("i", 1L, 0L) == 1, symm_tot_parity_odd("i", 2L, 1L) == 0)\nfor (op in c("E", "C2x", "C2y", "C2z", "i", "sx", "sy", "sz"))\n  stopifnot(symm_tot_parity_odd(op, 0L, 0L) == 0, symm_tot_parity_odd(op, 1L, 1L) %in% c(0, 1))\n',
        'op':
            '# p_z (l = 1, m = 1) is odd under C2x, C2y, i and sz\nodd <- sapply(c("E", "C2x", "C2y", "C2z", "i", "sx", "sy", "sz"), function(o) symm_tot_parity_odd(o, 1L, 1L))\nstopifnot(identical(as.integer(odd), c(0L, 1L, 1L, 0L, 1L, 0L, 0L, 1L)))\n',
        'm':
            '# l = 1: m = -1, 0, 1 are p_x, p_y, p_z\nstopifnot(symm_tot_parity_odd("sx", 1L, -1L) == 1, symm_tot_parity_odd("sy", 1L, 0L) == 1,\n          symm_tot_parity_odd("sz", 1L, 1L) == 1, symm_tot_parity_odd("sx", 1L, 1L) == 0)\n# l = 2: m = 0 is d_z2 (even under all), m = -2 is d_xy (odd under sx and sy)\nfor (o in c("C2x", "C2y", "C2z", "i", "sx", "sy", "sz")) stopifnot(symm_tot_parity_odd(o, 2L, 0L) == 0)\nstopifnot(symm_tot_parity_odd("sx", 2L, -2L) == 1, symm_tot_parity_odd("sy", 2L, -2L) == 1,\n          symm_tot_parity_odd("sz", 2L, -2L) == 0)\n',
    },
}

BASIS = {
    'pyscf.symm.argsort_coords': {
        '__description__':
            'source',
        'coords':
            'source',
        'decimals':
            'source',
    },
    'pyscf.symm.as_subgroup': {
        '__description__':
            'source',
        'topgroup':
            'source',
        'axes':
            'source',
        'subgroup':
            'source',
    },
    'pyscf.symm.casimir_tensors': {
        '__description__':
            'source',
        'r':
            'source',
        'q':
            'source',
        'order':
            'source',
    },
    'pyscf.symm.closest_axes': {
        '__description__':
            'source',
        'axes':
            'source',
        'ref':
            'source',
    },
    'pyscf.symm.direct_prod': {
        '__description__':
            'source',
        'orbsym1':
            'source',
        'orbsym2':
            'source',
        'groupname':
            'source',
    },
    'pyscf.symm.dump_symm_adapted_basis': {
        '__description__':
            'source',
        'so':
            'source',
    },
    'pyscf.symm.get_subgroup': {
        '__description__':
            'source',
        'axes':
            'source',
    },
    'pyscf.symm.householder': {
        '__description__':
            'source',
        'vec':
            'source',
    },
    'pyscf.symm.irrep_name': {
        '__description__':
            'source',
        'pgname':
            'source',
        'irrep_id':
            'source',
    },
    'pyscf.symm.linearmole_irrep_id2symb': {
        '__description__':
            'source',
        'irrep_id':
            'source',
    },
    'pyscf.symm.linearmole_irrep_symb2id': {
        '__description__':
            'source',
        'symb':
            'source',
    },
    'pyscf.symm.linearmole_symm_adapted_basis': {
        '__description__':
            'source',
        'orig':
            'source',
        'coordinates':
            'source',
    },
    'pyscf.symm.parallel_vectors': {
        '__description__':
            'source',
        'v1':
            'source',
        'v2':
            'source',
        'tol':
            'source',
    },
    'pyscf.symm.shift_atom': {
        '__description__':
            'source',
        'atoms':
            'source',
        'orig':
            'source',
        'axis':
            'source',
    },
    'pyscf.symm.so3_irrep_id2symb': {
        '__description__':
            'source',
        'irrep_id':
            'source',
    },
    'pyscf.symm.so3_irrep_symb2id': {
        '__description__':
            'source',
        'symb':
            'source',
    },
    'pyscf.symm.sort_coords': {
        '__description__':
            'source',
        'coords':
            'source',
        'decimals':
            'source',
    },
    'pyscf.symm.symm_adapted_basis': {
        '__description__':
            'source',
        'orig':
            'source',
        'coordinates':
            'source',
    },
    'pyscf.symm.symm_ops': {
        '__description__':
            'source',
        'axes':
            'source',
    },
    'pyscf.symm.symmetrize_matrix': {
        '__description__':
            'source',
        'mat':
            'source',
        'so':
            'source',
    },
    'pyscf.symm.SymmSys': {
        '__description__':
            'source',
        'atoms':
            'source',
        'basis':
            'source',
    },
    'pyscf.symm.tot_parity_odd': {
        '__description__':
            'source',
        'op':
            'source',
        'm':
            'source',
    },
}

UNTESTED = {
}

CORRECTIONS = {
    'pyscf.symm.argsort_coords': {
        '__description__':
            'Returns the 0-based integer indices that sort the rows of a coordinate matrix, first by x, then by y, then by z. Before sorting, the coordinates are put on a grid (spacing set by \\code{tol} or \\code{decimals}): they are divided by the spacing, shifted by 0.5 and truncated toward zero, so that nearly equal values compare as equal. Because of the truncation the grid cell around 0 is twice as wide as the others.',
    },
    'pyscf.symm.as_subgroup': {
        '__description__':
            'Determines the Abelian subgroup of a point group that PySCF uses (as in \\code{\\link{symm_get_subgroup}}), or the requested \\code{subgroup}, and the axes adapted to it. Returns a list of the subgroup symbol and the (possibly rotated or reordered) 3 x 3 axes matrix. An error is raised if \\code{subgroup} is not among the subgroups that PySCF lists for that Abelian group (e.g. \\code{"C3v"} for \\code{"D6h"}).',
    },
    'pyscf.symm.casimir_tensors': {
        'q':
            'Numeric 1-d array of weights (charges), one per row of \\code{r}, e.g. \\code{as.array(c(1, 2, 1))}; a plain R vector of length > 1 is passed as a Python list and raises an error.',
    },
    'pyscf.symm.direct_prod': {
        '__description__':
            'Computes the irreducible representation (irrep ID) of the direct product of every pair of irreps in \\code{orbsym1} and \\code{orbsym2}. Returns an integer matrix of size length(orbsym1) x length(orbsym2). For the groups \\code{"SO3"}, \\code{"Dooh"} and \\code{"Coov"}, the product of two different degenerate irreps (two E irreps, or two non-s irreps for \\code{"SO3"}), which is not a single irrep, is marked with -1; the product of an irrep with itself is given as 0, the totally symmetric irrep.',
        'orbsym1':
            'Integer 1-d array of irrep IDs (as from \\code{\\link{symm_irrep_name2id}}), e.g. \\code{as.array(c(0L, 3L))}; a plain R vector of length > 1 is passed as a Python list and raises an error.',
        'orbsym2':
            'Integer 1-d array of irrep IDs (as from \\code{\\link{symm_irrep_name2id}}), e.g. \\code{as.array(c(0L, 3L))}. A plain R vector of length > 1 is passed as a Python list, which works only for D2h and its subgroups; for \\code{"SO3"}, \\code{"Dooh"} and \\code{"Coov"} it raises an error.',
    },
    'pyscf.symm.linearmole_symm_adapted_basis': {
        'orig':
            'Numeric vector of length 3 (or 0). Origin of the symmetry frame in Bohr, in the coordinate system of \\code{mol}; it is subtracted from the atomic coordinates before they are rotated to the frame given by \\code{coordinates}. For the linear groups the shifted coordinates are only used to pair the atoms related by the mirror plane perpendicular to the axis, which is done by sorting, so for an ordinary linear molecule the result is the same for any \\code{orig}.',
    },
    'pyscf.symm.SymmSys': {
        'basis':
            'NULL or a named list of basis sets keyed by atom label (as \\code{mol$basis}). With NULL, atoms are grouped into types by their labels as given, so \\code{"H1"} and \\code{"H"} are different types. With a basis list, a labelled atom (e.g. \\code{"H1"}) whose basis equals that of its plain element is merged into the element\'s type, while one with a different basis is kept as its own type.',
    },
    'pyscf.symm.tot_parity_odd': {
        'm':
            "Integer from -l to l selecting the real spherical GTO component: \\code{l + m} is its 0-based position in PySCF's ordering of the 2l + 1 components (for l = 1 the order is p_x, p_y, p_z, so m = -1 is p_x; for l = 2 m = -2 is d_xy and m = 0 is d_z2).",
    },
}
