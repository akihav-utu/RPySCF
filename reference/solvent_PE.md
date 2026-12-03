# Initialize polarizable embedding model (`pyscf.solvent.PE`)

Initialize polarizable embedding model. R interface to the Python object
`pyscf.solvent.PE`.

## Usage

``` r
solvent_PE(method_or_mol, solvent_obj = NULL, dm = NULL)
```

## Arguments

- method_or_mol:

  pyscf method object or gto_Mole object. If method_or_mol is gto_Mole
  object, this function returns a PolEmbed object constructed with this
  Mole object.

- solvent_obj:

  PolEmbed object or dictionary with options or str. If solvent_obj is
  an object of PolEmbed class, the PE-enabled method will be created
  using solvent_obj. If solvent_obj is dict or str, a PolEmbed object
  will be created first with the solvent_obj, on top of which PE-enabled
  method will be created. PySCF default: `NULL`.

- dm:

  Density matrix in the AO basis (e.g. `mf$make_rdm1()`) from which a
  frozen polarizable-embedding potential is computed once: the
  environment then does not respond to changes of the density during the
  calculation. Not used for a `Mole` input. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default: `NULL`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.solvent.PE` (copyright the PySCF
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

Docstring of `pyscf.solvent.PE` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Initialize polarizable embedding model.

    Args:
        method_or_mol (pyscf method object or gto_Mole object)
            If method_or_mol is gto_Mole object, this function returns a
            PolEmbed object constructed with this Mole object.
        solvent_obj (PolEmbed object or dictionary with options or str)
            If solvent_obj is an object of PolEmbed class, the PE-enabled
            method will be created using solvent_obj.
            If solvent_obj is dict or str, a PolEmbed object will
            be created first with the solvent_obj, on top of which PE-enabled
            method will be created.

    Examples:

    > pe_options <- list(potfile = "pyframe.pot")
    > mf <- solvent_PE(scf_RHF(mol), pe_options)
    > mf$kernel()

## See also

[`pyscf.solvent`](https://akihav-utu.github.io/RPySCF/reference/pyscf.solvent.md)
for an overview of all `solvent` wrappers; `pyscf_import("solvent")$PE`
for direct access to the Python object.
