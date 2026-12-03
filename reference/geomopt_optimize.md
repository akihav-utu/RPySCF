# Optimize the geometry with geomeTRIC (or PyBerny if geomeTRIC is missing) (`pyscf.geomopt.optimize`)

Optimizes the molecular geometry for the given method and returns a new
`Mole` object with the optimized geometry. It uses the geomeTRIC library
if installed, otherwise pyberny; further arguments (e.g. `maxsteps`,
`constraints`, `callback` or convergence parameters) are passed to that
solver. \[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.geomopt.optimize`.

## Usage

``` r
geomopt_optimize(method, ...)
```

## Arguments

- method:

  The method whose energy is minimized: an SCF or post-SCF object with
  nuclear gradients (e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)),
  a gradients object, or a gradients scanner. \[Reconstructed based on
  pyscf source code, tested to work.\]

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.geomopt.optimize`; the description and argument texts on this
page were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`pyscf.geomopt`](https://akihav-utu.github.io/RPySCF/reference/pyscf.geomopt.md)
for an overview of all `geomopt` wrappers;
`pyscf_import("geomopt")$optimize` for direct access to the Python
object.
