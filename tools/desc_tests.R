# Tests for the descriptions in tools/param_docs.py DESCRIPTIONS_TESTED
# (help pages whose PySCF docstring has no usable opening sentence).
# Run with R_LIBS pointing to an installed RPySCF: Rscript tools/desc_tests.R
suppressMessages(library(RPySCF))
n_fail <- 0
ok <- function(name, cond) {
  if (!isTRUE(cond)) n_fail <<- n_fail + 1
  cat(sprintf("%-4s %s\n", if (isTRUE(cond)) "PASS" else "FAIL", name))
}
q <- function(e) tryCatch(e, error = function(err) paste("ERROR:", conditionMessage(err)))
bi <- reticulate::import_builtins()
# gto_cart2zmat
xyz <- rbind(c(0, 0, 0), c(0, 0, 1.0), c(0, 1.0, 0), c(1, 1, 1))
z <- gto_cart2zmat(xyz); lines <- strsplit(z, "\n")[[1]]
ok("cart2zmat: one string, one line per atom", is.character(z) && length(z) == 1 && length(lines) == 4)
ok("cart2zmat: no atom symbols, first line '1'", lines[1] == "1" && !grepl("[A-Za-z]", z))
ok("cart2zmat: distance in input unit, angle in degrees", abs(as.numeric(strsplit(lines[2], " ")[[1]][2]) - 1) < 1e-12 &&
     abs(as.numeric(strsplit(lines[3], " ")[[1]][4]) - 90) < 1e-9)
ok("cart2zmat: 1-based reference atoms", identical(strsplit(lines[4], " ")[[1]][c(1, 3, 5)], c("1", "2", "3")))
# gto_from_zmatrix
back <- gto_from_zmatrix(paste(paste("H", lines), collapse = "\n")); P <- lapply(back, `[[`, 2)
ok("from_zmatrix: list of list(symbol, coordinates)", length(back) == 4 && back[[1]][[1]] == "H" && length(P[[2]]) == 3)
d <- function(a, b) sqrt(sum((a - b)^2))
ok("from_zmatrix: round trip keeps all distances", all(abs(c(d(P[[1]], P[[4]]) - d(xyz[1, ], xyz[4, ]), d(P[[2]], P[[4]]) - d(xyz[2, ], xyz[4, ]),
                                                     d(P[[3]], P[[4]]) - d(xyz[3, ], xyz[4, ]))) < 1e-9))
ok("from_zmatrix: atom 1 at origin, atom 2 on x axis, atom 3 in xz plane", all(P[[1]] == 0) && all(abs(P[[2]][2:3]) < 1e-12) && abs(P[[3]][2]) < 1e-12)
ok("from_zmatrix: lines may be separated by ';'", length(gto_from_zmatrix("H; H 1 0.74")) == 2)
ok("gto_M accepts a Z-matrix as atom", q(gto_M(atom = "O\nH 1 0.96\nH 1 0.96 2 104.5", verbose = 0)$natm) == 3)
# scf_remove_linear_dep_
# Instance attributes of a Python object (to see whether `_eigh` was installed)
inst_attrs <- function(o) unlist(reticulate::py_to_r(bi$list(bi$vars(o))))
# Python DeprecationWarnings do not reach R handlers; record them in Python.
pyw <- reticulate::import("warnings", convert = FALSE)
call_recording_warnings <- function(f, ...) {
  cm <- pyw$catch_warnings(record = TRUE)
  rec <- cm$`__enter__`(); pyw$simplefilter("always")
  res <- f(...); cm$`__exit__`(NULL, NULL, NULL)
  msgs <- vapply(seq_len(reticulate::py_len(rec)) - 1L,
                 function(i) reticulate::py_to_r(reticulate::import_builtins(convert = FALSE)$str(rec[i]$message)), "")
  list(result = res, warnings = msgs)
}
molL <- gto_M(atom = "He 0 0 0; He 0 0 0.05", basis = "aug-cc-pvdz", verbose = 0); mfL <- scf_RHF(molL)
out <- call_recording_warnings(scf_remove_linear_dep_, mfL, lindep = 1e-3)
ok("remove_linear_dep_: returns the same SCF object (modified in place)", reticulate::py_id(out$result) == reticulate::py_id(mfL))
ok("remove_linear_dep_: installs a new eigensolver (_eigh) when cond(S) >= 1/lindep", "_eigh" %in% inst_attrs(mfL))
ok("remove_linear_dep_: deprecation warning", any(grepl("deprecated", out$warnings)))
mfW <- scf_RHF(gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0))
call_recording_warnings(scf_remove_linear_dep_, mfW)
ok("remove_linear_dep_: well-conditioned overlap left unchanged", !("_eigh" %in% inst_attrs(mfW)))
ok("remove_linear_dep_: SCF runs afterwards", is.numeric(mfL$kernel()))
# KohnShamDFT (dft, tddft, tdscf)
mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0); KS <- reticulate::import("pyscf.dft")$KohnShamDFT
ok("KohnShamDFT alone cannot be created (needs an SCF object with a molecule)", grepl("ERROR", q(dft_KohnShamDFT())))
ok("dft_RKS / dft_UKS / x2c_UKS objects are KohnShamDFT", bi$isinstance(dft_RKS(mol), KS) && bi$isinstance(dft_UKS(mol), KS) && bi$isinstance(x2c_UKS(mol), KS))
ok("tddft$KohnShamDFT and tdscf$KohnShamDFT are dft$KohnShamDFT",
   reticulate::py_id(reticulate::import("pyscf.tddft")$KohnShamDFT) == reticulate::py_id(KS) &&
   reticulate::py_id(reticulate::import("pyscf.tdscf")$KohnShamDFT) == reticulate::py_id(KS))
ok("KohnShamDFT provides xc, nlc, grids, omega", all(c("xc", "nlc", "grids", "omega") %in% names(dft_RKS(mol))))
# x2c_UKS / x2c_RKS
hf <- gto_M(atom = "H 0 0 0; F 0 0 0.92", basis = "sto-3g", verbose = 0)
mu <- x2c_UKS(hf, xc = "b3lyp"); e <- mu$kernel()
ok("x2c_UKS: runs; complex orbitals in the 2-component spinor basis", is.numeric(e) && is.complex(mu$mo_coeff) && nrow(mu$mo_coeff) == hf$nao_2c())
ok("x2c_UKS: xc sets the functional", mu$xc == "b3lyp")
e1 <- x2c_UKS(hf, xc = "lda,vwn")$kernel(); e2 <- dft_UKS(hf, xc = "lda,vwn")$kernel()
ok("x2c_UKS differs from the non-relativistic UKS energy", abs(e1 - e2) > 1e-6)
ok("x2c_RKS: needs the zquatev library (Kramers-restricted)", grepl("zquatev", q(x2c_RKS(mol))))
cat(if (n_fail) sprintf("%d FAILED\n", n_fail) else "all passed\n")
quit(status = as.integer(n_fail > 0))
