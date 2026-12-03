# First steps with RPySCF: Hartree-Fock and DFT for small molecules

This page shows the basic commands of RPySCF with a few small molecules:
building a molecule, running Hartree-Fock (HF) and density functional
theory (DFT), and reading the results into R. Every calculation takes
well under a second, and the whole page runs in a few seconds.

1.  [Load the package](#sec-load)
2.  [Build a molecule](#sec-molecule)
3.  [The geometry in R](#sec-geometry)
4.  [A Hartree-Fock calculation](#sec-rhf)
5.  [Orbital energies and occupations](#sec-orbitals)
6.  [Charges and dipole moment](#sec-properties)
7.  [Basis sets](#sec-basis)
8.  [DFT with different functionals](#sec-dft)
9.  [An open-shell molecule](#sec-open-shell)
10. [A potential energy curve](#sec-curve)
11. [Comparison with reference values](#sec-reference)
12. [Where to go next](#sec-next)

R code is shown in blue-edged blocks and its printed output in
yellow-edged blocks. Energies are in Hartree (Eh, the atomic unit that
PySCF returns; 1 Eh = 27.2114 eV) and distances in Ångström (Å). The
names follow PySCF: Python’s `gto.M(...)` is `gto_M(...)` in R, and the
methods of the returned objects are called with `$`, as in
`mf$kernel()`. The vignette *Translating PySCF Python code into R*
([`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md))
explains the translation in more detail.

## 1 Load the package

RPySCF needs a Python with the modules `pyscf` and `numpy`. By default,
reticulate creates one; to use an existing Python, set the environment
variable `RETICULATE_PYTHON` before loading the package.

``` r

library(RPySCF)
pyscf_available()   # TRUE when PySCF can be imported
```

    [1] TRUE

``` r

pyscf_version()
```

    [1] "2.15.0"

## 2 Build a molecule

[`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)
builds a molecule (a PySCF `Mole` object) from the atoms and their
Cartesian coordinates in Å, separated by semicolons, and a basis set.
`verbose = 0` keeps PySCF quiet. This is water near its experimental
geometry in the small 6-31G basis:

``` r

water <- "O 0 0 0.1173; H 0 0.7572 -0.4692; H 0 -0.7572 -0.4692"
mol <- gto_M(atom = water, basis = "6-31g", verbose = 0)
mol
```

    <PySCF Mole> 3 atoms, 10 electrons, charge 0, spin (2S) 0
      basis 6-31g: 13 AOs (spherical)

The attributes and methods of the molecule are reached with `$`:

``` r

mol$natm        # number of atoms
```

    [1] 3

``` r

mol$nelectron   # number of electrons
```

    [1] 10

``` r

mol$nao_nr()    # number of atomic orbitals (basis functions)
```

    [1] 13

Other options of
[`gto_M()`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)
include `charge`, `spin` (the number of unpaired electrons, 2S),
`unit = "Bohr"` and `symmetry = TRUE`; see
[`?gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

## 3 The geometry in R

The coordinates come back as an ordinary R matrix, so R’s own functions
work on them. Atom numbers in PySCF start from 0, hence
`seq_len(mol$natm) - 1`.

``` r

xyz <- mol$atom_coords(unit = "Angstrom")
symbols <- sapply(seq_len(mol$natm) - 1, mol$atom_symbol)
rownames(xyz) <- paste0(symbols, seq_along(symbols))
colnames(xyz) <- c("x", "y", "z")
xyz
```

       x       y       z
    O1 0  0.0000  0.1173
    H2 0  0.7572 -0.4692
    H3 0 -0.7572 -0.4692

``` r

round(dist(xyz), 4)   # interatomic distances (Å)
```

           O1     H2
    H2 0.9578
    H3 0.9578 1.5144

``` r

# H-O-H angle (degrees)
u <- xyz["H2", ] - xyz["O1", ]
v <- xyz["H3", ] - xyz["O1", ]
acos(sum(u * v) / sqrt(sum(u^2) * sum(v^2))) * 180 / pi
```

    [1] 104.4798

The labels of the basis functions show which atomic orbitals the 6-31G
basis puts on each atom:

``` r

mol$ao_labels()
```

     [1] "0 O 1s    " "0 O 2s    " "0 O 3s    " "0 O 2px   " "0 O 2py   "
     [6] "0 O 2pz   " "0 O 3px   " "0 O 3py   " "0 O 3pz   " "1 H 1s    "
    [11] "1 H 2s    " "2 H 1s    " "2 H 2s    "

## 4 A Hartree-Fock calculation

[`scf_RHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
creates a restricted Hartree-Fock object for a closed-shell molecule,
and [`kernel()`](https://rdrr.io/r/stats/kernel.html) runs the
self-consistent field (SCF) iterations and returns the total energy:

``` r

mf <- scf_RHF(mol)
e_hf <- mf$kernel()
e_hf
```

    [1] -75.98397

``` r

mf          # convergence and energy
```

    <PySCF scf.hf.RHF>
      converged after 8 cycles, e_tot = -75.9839744727 Eh

``` r

mf$converged
```

    [1] TRUE

The total energy is the electronic energy plus the repulsion of the
nuclei. `energy_elec()` returns the electronic energy and its
two-electron part:

``` r

mf$energy_nuc()     # nuclear repulsion
```

    [1] 9.189534

``` r

mf$energy_elec()    # electronic energy and its two-electron part
```

    [[1]]
    [1] -85.17351

    [[2]]
    [1] 37.79656

For comparison, the Hartree-Fock limit, the HF energy in a complete
basis, is −76.0675 Eh for water ([Famulari et al.
1998](#ref-famulari1998)). The small 6-31G basis is about 0.08 Eh above
it; [Section 7](#sec-basis) shows how larger basis sets approach the
limit.

## 5 Orbital energies and occupations

The molecular orbital (MO) energies and occupation numbers are R
vectors. The highest occupied MO (HOMO) and the lowest unoccupied MO
(LUMO) follow from the occupations ([Table 5.1](#tbl-orbitals)):

``` r

orbitals <- data.frame(MO = seq_along(mf$mo_energy),
                       energy_Eh = as.vector(mf$mo_energy),
                       energy_eV = as.vector(mf$mo_energy) * 27.2114,
                       occupation = as.vector(mf$mo_occ))
knitr::kable(orbitals, digits = 4)
```

|  MO | energy_Eh | energy_eV | occupation |
|----:|----------:|----------:|-----------:|
|   1 |  -20.5605 | -559.4806 |          2 |
|   2 |   -1.3561 |  -36.9023 |          2 |
|   3 |   -0.7098 |  -19.3158 |          2 |
|   4 |   -0.5606 |  -15.2551 |          2 |
|   5 |   -0.5014 |  -13.6429 |          2 |
|   6 |    0.2036 |    5.5414 |          0 |
|   7 |    0.2997 |    8.1559 |          0 |
|   8 |    1.0572 |   28.7690 |          0 |
|   9 |    1.1644 |   31.6862 |          0 |
|  10 |    1.1869 |   32.2962 |          0 |
|  11 |    1.2157 |   33.0797 |          0 |
|  12 |    1.3793 |   37.5340 |          0 |
|  13 |    1.6962 |   46.1554 |          0 |

Table 5.1: RHF/6-31G orbital energies of water.

``` r

homo <- max(which(mf$mo_occ > 0))
lumo <- homo + 1
gap_eV <- (mf$mo_energy[lumo] - mf$mo_energy[homo]) * 27.2114
gap_eV   # HOMO-LUMO gap (eV)
```

    [1] 19.18429

``` r

ie_koopmans <- -mf$mo_energy[homo] * 27.2114
ie_koopmans   # Koopmans' estimate of the first ionization energy (eV)
```

    [1] 13.64294

The HOMO-LUMO gap is not measured directly. Two experimental numbers
help to judge it. By Koopmans’ theorem, the HOMO energy with the sign
changed estimates the first ionization energy, measured as 12.621 eV
([National Institute of Standards and Technology
2026](#ref-nist_cccbdb)). The lowest absorption band of water vapour,
the excitation of a HOMO electron, peaks at 7.45 eV ([Mota et al.
2005](#ref-mota2005)). The HF gap is much larger than that, because the
HF virtual orbitals are too high in energy; the DFT gaps in
[Section 8](#sec-dft) are closer.

The MO coefficients are in the matrix `mf$mo_coeff`, with one column per
orbital and one row per atomic orbital.

## 6 Charges and dipole moment

`mulliken_pop()` returns the Mulliken populations of the atomic orbitals
and the charges of the atoms; `dip_moment()` returns the dipole moment
vector in Debye.

``` r

pop <- mf$mulliken_pop(verbose = 0)
charges <- setNames(as.vector(pop[[2]]), rownames(xyz))
round(charges, 3)
```

        O1     H2     H3
    -0.792  0.396  0.396 

``` r

dipole <- mf$dip_moment(verbose = 0)
round(as.vector(dipole), 3)          # x, y, z (Debye)
```

    [1]  0.000  0.000 -2.631

``` r

sqrt(sum(dipole^2))                  # magnitude (Debye)
```

    [1] 2.631006

The measured dipole moment of water is 1.855 D ([Shostak et al.
1991](#ref-shostak1991)). 6-31G has no polarization functions, which
exaggerates the charge separation.

## 7 Basis sets

A larger basis gives a lower (better) HF energy. The loop below repeats
the calculation in four basis sets ([Table 7.1](#tbl-basis)):

``` r

basis_sets <- c("sto-3g", "6-31g", "6-31g*", "cc-pvdz")
basis_table <- do.call(rbind, lapply(basis_sets, function(b) {
  m <- gto_M(atom = water, basis = b, verbose = 0)
  data.frame(basis = b, AOs = m$nao_nr(), energy_Eh = scf_RHF(m)$kernel())
}))
knitr::kable(transform(basis_table, energy_Eh = formatC(energy_Eh, format = "f", digits = 6)),
             align = "lrr")
```

| basis   | AOs |  energy_Eh |
|:--------|----:|-----------:|
| sto-3g  |   7 | -74.963023 |
| 6-31g   |  13 | -75.983974 |
| 6-31g\* |  18 | -76.009108 |
| cc-pvdz |  24 | -76.026772 |

Table 7.1: RHF energy of water in four basis sets.

Even cc-pVDZ is still about 0.04 Eh above the HF limit, −76.0675 Eh.

## 8 DFT with different functionals

Kohn-Sham DFT works like HF:
[`dft_RKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
creates the object and the exchange-correlation functional is chosen
with `xc`. The table compares three functionals with HF
([Table 8.1](#tbl-dft)); PySCF accepts the usual functional names (see
[`?dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)).
Total energies of different functionals are not comparable as a measure
of quality; energy differences, such as reaction or bond energies, are
what the methods are judged by.

``` r

gap <- function(mf) {
  homo <- max(which(mf$mo_occ > 0))
  (mf$mo_energy[homo + 1] - mf$mo_energy[homo]) * 27.2114
}
methods <- list(HF    = scf_RHF(mol),
                LDA   = dft_RKS(mol, xc = "lda,vwn"),
                PBE   = dft_RKS(mol, xc = "pbe"),
                B3LYP = dft_RKS(mol, xc = "b3lyp"))
dft_table <- do.call(rbind, lapply(names(methods), function(name) {
  mf <- methods[[name]]
  data.frame(method = name, energy_Eh = mf$kernel(), gap_eV = gap(mf))
}))
knitr::kable(transform(dft_table,
                       energy_Eh = formatC(energy_Eh, format = "f", digits = 6),
                       gap_eV = formatC(gap_eV, format = "f", digits = 2)),
             align = "lrr")
```

| method |  energy_Eh | gap_eV |
|:-------|-----------:|-------:|
| HF     | -75.983974 |  19.18 |
| LDA    | -75.817930 |   7.18 |
| PBE    | -76.298106 |   7.18 |
| B3LYP  | -76.384951 |   9.52 |

Table 8.1: Water/6-31G: total energy and HOMO-LUMO gap with HF and three
functionals.

The integration grid for the functional is set with the `grids`
attribute, for example `ks$grids$level <- 5` before `ks$kernel()`.

## 9 An open-shell molecule

The hydroxyl radical OH has one unpaired electron, so `spin = 1`.
Unrestricted HF
([`scf_UHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md))
and unrestricted Kohn-Sham
([`dft_UKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS.md))
treat the alpha and beta electrons separately. `spin_square()` returns
the expectation value ⟨S²⟩ and the multiplicity 2S + 1; for a pure
doublet, ⟨S²⟩ = 0.75 ([Table 9.1](#tbl-oh)).

``` r

oh <- gto_M(atom = "O 0 0 0; H 0 0 0.97", basis = "6-31g", spin = 1,
            verbose = 0)
open_shell <- list(UHF = scf_UHF(oh), UB3LYP = dft_UKS(oh, xc = "b3lyp"))
oh_table <- do.call(rbind, lapply(names(open_shell), function(name) {
  mf <- open_shell[[name]]
  e <- mf$kernel()
  s2 <- mf$spin_square()
  data.frame(method = name, energy_Eh = e, S2 = s2[[1]],
             multiplicity = s2[[2]])
}))
knitr::kable(transform(oh_table,
                       energy_Eh = formatC(energy_Eh, format = "f", digits = 6),
                       S2 = formatC(S2, format = "f", digits = 4),
                       multiplicity = formatC(multiplicity, format = "f", digits = 4)),
             align = "lrrr")
```

| method |  energy_Eh |     S2 | multiplicity |
|:-------|-----------:|-------:|-------------:|
| UHF    | -75.363168 | 0.7538 |       2.0038 |
| UB3LYP | -75.707956 | 0.7513 |       2.0013 |

Table 9.1: OH radical (6-31G): unrestricted HF and B3LYP.

For UHF, the orbital energies are a two-row matrix (alpha, beta):
`open_shell$UHF$mo_energy`.

## 10 A potential energy curve

A loop over bond lengths gives the energy curve of H₂. Each point is a
new molecule and a new calculation:

``` r

r <- seq(0.5, 2.5, by = 0.05)
curve <- t(sapply(r, function(d) {
  h2 <- gto_M(atom = sprintf("H 0 0 0; H 0 0 %g", d), basis = "6-31g",
              verbose = 0)
  c(HF = scf_RHF(h2)$kernel(), B3LYP = dft_RKS(h2, xc = "b3lyp")$kernel())
}))
```

The lowest point of the curve lies near 0.75 Å.
[`optimize()`](https://rdrr.io/r/stats/optimize.html) finds the minimum
more precisely, about ten SCF calculations per method:

``` r

energy_h2 <- function(d, method) {
  h2 <- gto_M(atom = sprintf("H 0 0 0; H 0 0 %g", d), basis = "6-31g",
              verbose = 0)
  mf <- if (method == "HF") scf_RHF(h2) else dft_RKS(h2, xc = "b3lyp")
  mf$kernel()
}
r_e <- sapply(c(HF = "HF", B3LYP = "B3LYP"), function(m)
  optimize(energy_h2, c(0.6, 0.9), method = m, tol = 1e-5)$minimum)
round(r_e, 4)   # equilibrium bond length (Å)
```

        HF  B3LYP
    0.7300 0.7428 

The experimental equilibrium bond length is 0.74144 Å ([Huber and
Herzberg 1979](#ref-huber1979)).

``` r

e_atoms <- 2 * -0.498233   # two H atoms, UHF/6-31G
par(mar = c(4, 4, 1, 1))
matplot(r, curve, type = "l", lty = 1, lwd = 2, col = c("#2166ac", "#e6ab02"),
        xlab = expression("H-H distance (" * ring(A) * ")"), ylab = "Energy (Eh)")
abline(h = e_atoms, lty = 2, col = "grey40")
legend("bottomright", legend = c(colnames(curve), "two H atoms"),
       lty = c(1, 1, 2), lwd = c(2, 2, 1),
       col = c("#2166ac", "#e6ab02", "grey40"), bty = "n")
```

![](first-steps_files/figure-html/fig-h2-curve-1.png)

Figure 10.1: Energy of H₂ (6-31G) as a function of the H-H distance with
RHF and B3LYP; the dashed line is the energy of two separate H atoms.

In [Figure 10.1](#fig-h2-curve), both curves come from restricted
(closed-shell) calculations, in which the two electrons share one
spatial orbital. At long distances this is wrong: H₂ should separate
into two hydrogen atoms (−0.4982 Eh each in 6-31G, the dashed line), but
the restricted energies rise above that limit, HF much more than B3LYP.
Unrestricted methods
([`scf_UHF()`](https://akihav-utu.github.io/RPySCF/reference/scf_UHF.md),
[`dft_UKS()`](https://akihav-utu.github.io/RPySCF/reference/dft_UKS.md))
or correlated methods such as
[`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
and
[`fci_FCI()`](https://akihav-utu.github.io/RPySCF/reference/fci_FCI.md)
describe the dissociation better.

## 11 Comparison with reference values

[Table 11.1](#tbl-reference) collects the results above next to
experimental or high-accuracy values. The calculations use small basis
sets and, for water, a fixed geometry near the experimental one, so they
show the size of typical errors rather than converged answers.

``` r

b3lyp_gap <- dft_table$gap_eV[dft_table$method == "B3LYP"]
e_ccpvdz <- basis_table$energy_Eh[basis_table$basis == "cc-pvdz"]
reference <- data.frame(
  quantity = c("H-H bond length (Å)", "H-H bond length (Å)",
               "Water energy (Eh)",
               "Water first ionization energy (eV)",
               "Water HOMO-LUMO gap vs lowest absorption band (eV)",
               "Water HOMO-LUMO gap vs lowest absorption band (eV)",
               "Water dipole moment (D)"),
  calculation = c("RHF/6-31G", "B3LYP/6-31G", "RHF/cc-pVDZ",
                  "RHF/6-31G, Koopmans", "RHF/6-31G", "B3LYP/6-31G",
                  "RHF/6-31G"),
  computed = c(r_e[["HF"]], r_e[["B3LYP"]], e_ccpvdz, ie_koopmans,
               gap_eV, b3lyp_gap, sqrt(sum(dipole^2))),
  reference = c(0.74144, 0.74144, -76.0675, 12.621, 7.45, 7.45, 1.855),
  source = c("experiment", "experiment", "HF limit", "experiment",
             "experiment", "experiment", "experiment"))
digits <- c(4, 4, 4, 2, 2, 2, 3)
reference$computed  <- mapply(formatC, reference$computed,  digits = digits, format = "f")
reference$reference <- mapply(formatC, reference$reference, digits = digits, format = "f")
knitr::kable(reference, align = "llrrl")
```

| quantity | calculation | computed | reference | source |
|:---|:---|---:|---:|:---|
| H-H bond length (Å) | RHF/6-31G | 0.7300 | 0.7414 | experiment |
| H-H bond length (Å) | B3LYP/6-31G | 0.7428 | 0.7414 | experiment |
| Water energy (Eh) | RHF/cc-pVDZ | -76.0268 | -76.0675 | HF limit |
| Water first ionization energy (eV) | RHF/6-31G, Koopmans | 13.64 | 12.62 | experiment |
| Water HOMO-LUMO gap vs lowest absorption band (eV) | RHF/6-31G | 19.18 | 7.45 | experiment |
| Water HOMO-LUMO gap vs lowest absorption band (eV) | B3LYP/6-31G | 9.52 | 7.45 | experiment |
| Water dipole moment (D) | RHF/6-31G | 2.631 | 1.855 | experiment |

Table 11.1: Computed values from this page and reference values.

HF misses the correlation of the electrons’ motion by construction. For
water, the estimated exact nonrelativistic energy is −76.438 Eh ([Lüchow
et al. 1997](#ref-luchow1997)), 0.37 Eh below the HF limit; this
difference is the correlation energy. Correlated methods such as MP2 and
coupled cluster
([`mp_MP2()`](https://akihav-utu.github.io/RPySCF/reference/mp_MP2.md),
[`cc_CCSD()`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md))
recover most of it.

The reference values are from the following sources:

Famulari, A., M. Raimondi, M. Sironi, and E. Gianinetti. 1998.
“Hartree–Fock Limit Properties of the Water Dimer in Absence of BSSE.”
*Chemical Physics* 232: 275–87.
<https://doi.org/10.1016/S0301-0104(98)00121-9>.

Huber, K. P., and G. Herzberg. 1979. *Molecular Spectra and Molecular
Structure. IV. Constants of Diatomic Molecules*. Van Nostrand Reinhold.
<https://doi.org/10.1007/978-1-4757-0961-2>.

Lüchow, Arne, James B. Anderson, and David Feller. 1997. “Improved
Estimates of the Total Correlation Energy in the Ground State of the
Water Molecule.” *The Journal of Chemical Physics* 106: 7706–8.
<https://doi.org/10.1063/1.473770>.

Mota, R., R. Parafita, A. Giuliani, et al. 2005. “Water VUV Electronic
State Spectroscopy by Synchrotron Radiation.” *Chemical Physics Letters*
416: 152–59. <https://doi.org/10.1016/j.cplett.2005.09.073>.

National Institute of Standards and Technology. 2026. *NIST
Computational Chemistry Comparison and Benchmark Database, NIST Standard
Reference Database 101: Experimental Data for H2O*.
<https://cccbdb.nist.gov>.

Shostak, S. L., W. L. Ebenstein, and J. S. Muenter. 1991. “The Dipole
Moment of Water. I. Dipole Moments and Hyperfine Properties of H2O and
HDO in the Ground and Excited Vibrational States.” *The Journal of
Chemical Physics* 94: 5875–82. <https://doi.org/10.1063/1.460471>.

## 12 Where to go next

- [`?gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) and
  [`?scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) list
  the molecule and SCF functions, and
  [`?pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
  all 29 wrapped PySCF modules (DFT, coupled cluster, CASSCF, TDDFT,
  periodic systems, …).
- [`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md)
  loads any other PySCF submodule.
- [`?pyscf_indices`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
  explains the 0-based PySCF indices and the helpers
  [`idx1()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md),
  [`idx0()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md),
  [`ao_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md)
  and
  [`shells_by_atom()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_indices.md).
- The PySCF documentation and examples at <https://pyscf.org> apply
  directly;
  [`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md)
  shows how to translate them.
