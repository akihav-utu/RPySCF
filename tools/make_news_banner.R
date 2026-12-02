# Banner image for NEWS.md (man/figures/news-banner.png), computed with RPySCF:
# benzene, RHF/6-31G. Panels: electron density in the molecular plane (log
# scale) and the HOMO and LUMO (pi orbitals) 1 bohr above the plane.
# Base R graphics only. Run from the package root:
#   Rscript tools/make_news_banner.R
library(RPySCF)

ang <- 0.52917721092                      # bohr in angstrom
r_c <- 1.397; r_h <- 2.481                # ring radii in angstrom
phi <- (0:5) * pi / 3
xyz <- rbind(cbind(r_c * cos(phi), r_c * sin(phi), 0),
             cbind(r_h * cos(phi), r_h * sin(phi), 0))
atoms <- paste(c(rep("C", 6), rep("H", 6)), xyz[, 1], xyz[, 2], xyz[, 3], collapse = "; ")
mol <- gto_M(atom = atoms, basis = "6-31g", verbose = 0)
mf <- scf_RHF(mol)
e <- mf$kernel()
nocc <- sum(mf$mo_occ > 0)
C <- mf$mo_coeff
dm <- mf$make_rdm1()

# grid (angstrom) in a plane z = z0 (bohr)
n <- 220
g <- seq(-3.6, 3.6, length.out = n)
grid_values <- function(z0, f) {
  pts <- as.matrix(expand.grid(x = g / ang, y = g / ang))
  pts <- cbind(pts, z0)
  ao <- mol$eval_gto("GTOval_sph", pts)
  matrix(f(ao), n, n)
}
rho <- grid_values(0, function(ao) rowSums((ao %*% dm) * ao))
# HOMO and LUMO are degenerate pairs (e1g, e2u); PySCF may return any rotation
# within a pair, so fix it: the combination with its maximum at a reference
# point above atom C1 (x = r_c, y = 0, z = 1 bohr).
stopifnot(abs(diff(mf$mo_energy[nocc - 1:0])) < 1e-6, abs(diff(mf$mo_energy[nocc + 1:2])) < 1e-6)
ref <- matrix(c(r_c / ang, 0, 1), 1)
oriented <- function(i, j) {
  v <- mol$eval_gto("GTOval_sph", ref) %*% C[, c(i, j)]
  th <- atan2(v[2], v[1])
  cos(th) * C[, i] + sin(th) * C[, j]
}
c_homo <- oriented(nocc - 1, nocc)
c_lumo <- oriented(nocc + 1, nocc + 2)
homo <- grid_values(1, function(ao) ao %*% c_homo)
lumo <- grid_values(1, function(ao) ao %*% c_lumo)

navy <- "#13233f"; blue <- "#6aa6e0"; yellow <- "#f5c518"
dens_pal <- colorRampPalette(c(navy, "#1f4f8a", blue, "#d9e8f7", yellow))(256)
orb_pal <- colorRampPalette(c(blue, "#2c5d99", navy, "#8a6d10", yellow))(256)

panel <- function(z, pal, zlim, label) {
  par(mar = c(0.4, 0.4, 2.6, 0.4), bg = navy)
  image(g, g, pmin(pmax(z, zlim[1]), zlim[2]), col = pal, zlim = zlim,
        asp = 1, axes = FALSE, xlab = "", ylab = "", useRaster = TRUE)
  points(xyz[, 1], xyz[, 2], pch = 21, bg = "white", col = navy,
         cex = c(rep(1.1, 6), rep(0.7, 6)))
  mtext(label, side = 3, line = 0.4, col = "white", cex = 1.55)
}

out <- "man/figures/news-banner.png"
png(out, width = 1500, height = 400, res = 110, bg = navy)
layout(matrix(1:4, 1), widths = c(1.6, 1, 1, 1))
par(mar = c(0, 1, 0, 0), bg = navy)
plot.new()
text(0.02, 0.69, "RPySCF", adj = 0, col = "white", cex = 4.6, font = 2)
text(0.02, 0.45, "Quantum chemistry with PySCF, from R", adj = 0, col = blue, cex = 1.9)
text(0.02, 0.27, sprintf("Benzene, RHF/6-31G: E = %.4f Eh", e), adj = 0,
     col = yellow, cex = 1.6)
panel(log10(rho), dens_pal, c(-3, 0.5), "Electron density")
lim <- max(abs(c(homo, lumo)))
panel(homo, orb_pal, c(-lim, lim), expression("HOMO (" * pi * ")"))
panel(lumo, orb_pal, c(-lim, lim), expression("LUMO (" * pi * "*)"))
dev.off()
cat("wrote", out, "E =", e, "\n")
