# Sets the seed for the random number generator used by the md module (`pyscf.md.set_seed`)

Sets the seed for the random number generator used by the md module R
interface to the Python object `pyscf.md.set_seed`.

## Usage

``` r
md_set_seed(seed)
```

## Arguments

- seed:

  Integer seed. Replaces the random number generator `md$rng` of the
  molecular dynamics module (`md <- pyscf_import("md")`) by a new NumPy
  generator with this seed. Functions with the default `rng = md$rng`,
  such as `md$distributions$MaxwellBoltzmannVelocity` (initial
  velocities), keep the generator that existed when the module was
  imported; pass `rng = md$rng` to them for reproducible results.
  \[Reconstructed based on pyscf source code, tested to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.md.set_seed` (copyright the PySCF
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

Docstring of `pyscf.md.set_seed` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Sets the seed for the random number generator used by the md module

## See also

[`pyscf.md`](https://akihav-utu.github.io/RPySCF/reference/pyscf.md.md)
for an overview of all `md` wrappers; `pyscf_import("md")$set_seed` for
direct access to the Python object.
