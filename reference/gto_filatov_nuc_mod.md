# Generate the nuclear charge distribution parameter zeta rho(r) = nuc_charge \* Norm \*... (`pyscf.gto.filatov_nuc_mod`)

Generate the nuclear charge distribution parameter zeta rho(r) =
nuc_charge \* Norm \* exp(-zeta \* r^2) R interface to the Python object
`pyscf.gto.filatov_nuc_mod`.

## Usage

``` r
gto_filatov_nuc_mod(nuc_charge, nucprop = NULL)
```

## Arguments

- nuc_charge:

  Nuclear charge Z (a number) or element symbol (character, e.g. `"O"`)
  of the nucleus with charge distribution rho(r) = Z N exp(-zeta r^2);
  zeta (in Bohr^-2) is computed from Z only. \[Reconstructed based on
  pyscf source code, tested to work.\]

- nucprop:

  Named list of nuclear properties. It is not used by this model
  (accepted for a common interface with
  [`gto_dyall_nuc_mod`](https://akihav-utu.github.io/RPySCF/reference/gto_dyall_nuc_mod.md));
  the result depends on `nuc_charge` only. \[Reconstructed based on
  pyscf source code, tested to work.\]. PySCF default:
  [`list()`](https://rdrr.io/r/base/list.html).

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.filatov_nuc_mod` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.filatov_nuc_mod` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Generate the nuclear charge distribution parameter zeta
    rho(r) = nuc_charge * Norm * exp(-zeta * r^2)

    Ref. M. Filatov and D. Cremer, Theor. Chem. Acc. 108, 168 (2002)
         M. Filatov and D. Cremer, Chem. Phys. Lett. 351, 259 (2002)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$filatov_nuc_mod` for direct access
to the Python object.
