# Second-order (Newton) SCF solver (`pyscf.scf.newton`)

Returns a second-order SCF object built from `mf` that converges the SCF
with the co-iterative augmented Hessian (CIAH) Newton solver; the solver
class matches the type of `mf` (RHF, ROHF, UHF, GHF, DHF and their
Kohn-Sham counterparts). An object that already is a second-order SCF
object is returned unchanged. Run it with `$kernel()`. \[Reconstructed
based on pyscf source code, tested to work.\] R interface to the Python
object `pyscf.scf.newton`.

## Usage

``` r
scf_newton(mf)
```

## Arguments

- mf:

  An SCF object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md)
  (Hartree-Fock) or
  [`dft_RKS`](https://akihav-utu.github.io/RPySCF/reference/dft_RKS.md)
  (Kohn-Sham), as the method requires. Correlated methods such as
  [`cc_CCSD`](https://akihav-utu.github.io/RPySCF/reference/cc_CCSD.md)
  and
  [`ci_CISD`](https://akihav-utu.github.io/RPySCF/reference/ci_CISD.md)
  need a Hartree-Fock object (an error for a Kohn-Sham one; convert it
  with `mf$to_hf()`). \[Reconstructed based on pyscf source code, tested
  to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.scf.newton`; the description and argument texts on this page were
written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$newton` for direct access to the
Python object.
