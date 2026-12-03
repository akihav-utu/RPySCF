# Apply the MM charges in the QM gradients' method (`pyscf.qmmm.add_mm_charges_grad`)

Apply the MM charges in the QM gradients' method. It affects both the
electronic and nuclear parts of the QM fragment. R interface to the
Python object `pyscf.qmmm.add_mm_charges_grad`. The same Python object
is also available as `mm_charge_grad` (R: `qmmm_mm_charge_grad`).

## Usage

``` r
qmmm_add_mm_charges_grad(
  scf_grad,
  atoms_or_coords,
  charges,
  radii = NULL,
  unit = NULL
)

qmmm_mm_charge_grad(
  scf_grad,
  atoms_or_coords,
  charges,
  radii = NULL,
  unit = NULL
)
```

## Arguments

- scf_grad:

  a HF or DFT gradient object (grad\$HF or grad_RKS etc). Once the
  add_mm_charges_grad was applied, it affects all post-HF calculations
  eg MP2, CCSD, MCSCF etc

- atoms_or_coords:

  Positions of the MM point charges: a numeric matrix with one row (x,
  y, z) per charge, in the unit `unit` (or `mol$unit` if `unit` is
  `NULL`). They should be the MM charges of the QM/MM SCF calculation
  (e.g. from
  [`qmmm_mm_charge`](https://akihav-utu.github.io/RPySCF/reference/qmmm_add_mm_charges.md)):
  they replace the MM charges of the SCF object `scf_grad$base`, and the
  returned gradient object includes their effect on the QM atoms.
  \[Reconstructed based on pyscf source code, tested to work.\]

- charges:

  1D array. MM particle charges

- radii:

  1D array. The Gaussian charge distribution radii of MM atoms. PySCF
  default: `NULL`.

- unit:

  str. Bohr, AU, Ang (case insensitive). Default is the same to
  mol\$unit. PySCF default: `NULL`.

## Value

Same gradeints method object as the input scf_grad method

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.qmmm.add_mm_charges_grad` (copyright
the PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.qmmm.add_mm_charges_grad` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    Apply the MM charges in the QM gradients' method.  It affects both the
    electronic and nuclear parts of the QM fragment.

    Args:
        scf_grad : a HF or DFT gradient object (grad$HF or grad_RKS etc)
            Once the add_mm_charges_grad was applied, it affects all post-HF
            calculations eg MP2, CCSD, MCSCF etc
        coords : 2D array, shape (N,3)
            MM particle coordinates
        charges : 1D array
            MM particle charges
    Kwargs:
        radii : 1D array
            The Gaussian charge distribution radii of MM atoms.
        unit : str
            Bohr, AU, Ang (case insensitive). Default is the same to mol$unit

    Returns:
        Same gradeints method object as the input scf_grad method

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "H 0 0 0; F 0 0 1", basis = "ccpvdz", verbose = 0L)
    > mf <- qmmm_mm_charge(scf_RHF(mol), list(c(0.5, 0.6, 0.8)), list(-0.3))
    > mf$kernel()
    -101.940495711284
    > hfg <- qmmm_mm_charge_grad(grad_RHF(mf), coords, charges)
    > hfg$kernel()
    [[-0.25912357 -0.29235976 -0.38245077]
     [-1.70497052 -1.89423883  1.2794798 ]]

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers;
`pyscf_import("qmmm")$add_mm_charges_grad` for direct access to the
Python object.
