# Initialize ddPCM model (`pyscf.solvent.ddPCM`)

Initialize ddPCM model. R interface to the Python object
`pyscf.solvent.ddPCM`. The same Python object is also available as
`DDPCM` (R: `solvent_DDPCM`).

## Usage

``` r
solvent_ddPCM(method_or_mol, solvent_obj = NULL, dm = NULL)

solvent_DDPCM(method_or_mol, solvent_obj = NULL, dm = NULL)
```

## Arguments

- method_or_mol:

  Either a molecule (`Mole`, e.g. from
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md)),
  for which a bare ddPCM solvent-model object is returned, or an SCF
  object (HF or DFT, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)),
  a CASCI/CASSCF object, a TDDFT object or a post-HF object (with
  `$_scf`), to which the solvent model is attached; the solvated version
  of it is returned. \[Reconstructed based on pyscf source code, tested
  to work.\]

- solvent_obj:

  Solvent: a solvent name (character, e.g. `"water"`, `"toluene"`), for
  which a new ddPCM object with the dielectric constant (`$eps`) of that
  solvent is created, or an existing ddPCM solvent object (e.g. from
  `solvent_DDPCM(mol)`) to attach. With `NULL` a new object with the
  dielectric constant of water is created. For a `Mole` input only a
  name is used (other values are ignored). \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

- dm:

  Density matrix in the AO basis (e.g. `mf$make_rdm1()`) from which a
  frozen solvent potential is computed once: the solvent then does not
  respond to changes of the density during the calculation
  (`$with_solvent$frozen` is `TRUE`). Ignored for a `Mole` input.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.solvent.ddPCM` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.solvent.ddPCM` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Initialize ddPCM model.

    The solvent can be specified by its name, or through the attributes of the
    ddPCM object (see solvent$ddpcm$ddPCM).

    Examples:

    > mf <- solvent_ddPCM(scf_RHF(mol))
    > mf$kernel()
    > sol <- solvent_ddPCM(mol, "toluene")
    > mc <- solvent_ddPCM(mcpdft_CASCI(mf, 6L, 6L), sol)
    > mc$kernel()

## See also

[`pyscf.solvent`](https://akihav-utu.github.io/RPySCF/reference/pyscf.solvent.md)
for an overview of all `solvent` wrappers;
`pyscf_import("solvent")$ddPCM` for direct access to the Python object.
