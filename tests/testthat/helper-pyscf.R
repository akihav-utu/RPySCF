skip_if_no_pyscf <- function() {
  testthat::skip_if_not(RPySCF::pyscf_available(),
                        "Python module 'pyscf' is not available")
}

# H2O at r(OH) = 0.9572 Angstrom, angle(HOH) = 104.52 degrees, as an R list
# of (symbol, xyz) pairs. Same geometry as the reference energies below.
water_atoms <- function(r = 0.9572, theta = 104.52) {
  h <- theta * pi / 360
  list(list("O", c(0, 0, 0)),
       list("H", c(0,  r * sin(h), r * cos(h))),
       list("H", c(0, -r * sin(h), r * cos(h))))
}

# RHF reference energies (Eh) at this geometry from an independent PySCF
# validation (conv_tol 1e-12): 6-31G* with Cartesian d (6d) and cc-pVDZ
# with spherical d (5d).
E_RHF_H2O_631GS_6D <- -76.0105299693
E_RHF_H2O_CCPVDZ <- -76.0267986974

oh_radical <- "O 0 0 0; H 0 0 0.97"
