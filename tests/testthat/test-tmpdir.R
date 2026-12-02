# PySCF scratch/checkpoint files go to R's tempdir(), which R removes at
# exit (otherwise every SCF object leaves a tmpXXXX file in the system temp
# directory, because reticulate does not shut Python down).

test_that("PySCF scratch directory is R's session tempdir", {
  skip_if_no_pyscf()
  skip_if(nzchar(Sys.getenv("PYSCF_TMPDIR")), "PYSCF_TMPDIR set by the user")
  skip_if(!isTRUE(getOption("RPySCF.tmpdir", TRUE)), "RPySCF.tmpdir option set")
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  expect_identical(normalizePath(lib$param$TMPDIR), normalizePath(tempdir()))
  mf <- scf_RHF(mol)
  expect_identical(normalizePath(dirname(mf$chkfile)), normalizePath(tempdir()))
  expect_true(file.exists(mf$chkfile))
  mf2 <- scf$UHF(mol)                       # module object, not a wrapper
  expect_identical(normalizePath(dirname(mf2$chkfile)), normalizePath(tempdir()))
})

test_that("scratch directory is set once and can be changed by the user", {
  skip_if_no_pyscf()
  gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  expect_false(RPySCF:::.pyscf_set_tmpdir())      # already done
  old <- lib$param$TMPDIR
  on.exit(lib$param$TMPDIR <- old, add = TRUE)
  d <- file.path(tempdir(), "pyscf-scratch")
  dir.create(d, showWarnings = FALSE)
  lib$param$TMPDIR <- d
  mol <- gto_M(atom = "H 0 0 0; H 0 0 0.74", basis = "sto-3g", verbose = 0)
  mf <- scf_RHF(mol)
  expect_identical(normalizePath(dirname(mf$chkfile)), normalizePath(d))
})
