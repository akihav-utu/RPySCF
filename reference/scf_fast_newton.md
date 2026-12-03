# This is a wrap function which combines several operations (`pyscf.scf.fast_newton`)

This is a wrap function which combines several operations. This function
first setup the initial guess from density fitting calculation then use
for Newton solver and call Newton solver. R interface to the Python
object `pyscf.scf.fast_newton`.

## Usage

``` r
scf_fast_newton(
  mf,
  mo_coeff = NULL,
  mo_occ = NULL,
  dm0 = NULL,
  auxbasis = NULL,
  dual_basis = NULL,
  ...
)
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

- mo_coeff:

  Initial orbital coefficients (AOs in rows; for UHF an array of the
  alpha and beta matrices) for the Newton solver. Used only together
  with `mo_occ`: if either is `NULL`, `mf$mo_coeff` and `mf$mo_occ` are
  used, and if those are `NULL` too, the initial guess is first made by
  a loosely converged density-fitted SCF run. Ignored if `dm0` is given.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- mo_occ:

  Occupation numbers of the initial orbitals `mo_coeff` (a vector, for
  UHF two rows for alpha and beta). Used only together with `mo_coeff`;
  if either is `NULL`, `mf$mo_coeff` and `mf$mo_occ` are used instead.
  Ignored if `dm0` is given. \[Reconstructed based on pyscf source code,
  tested to work.\]. PySCF default: `NULL`.

- dm0:

  Initial density matrix in the AO basis (for UHF an array of the alpha
  and beta matrices). If given, the initial orbitals of the Newton
  solver are derived from it, and `mo_coeff` and `mo_occ` are ignored.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- auxbasis:

  Auxiliary basis set (a name, or a basis specification as for
  `mol$basis`) of the density fitting used in the approximate Newton
  solver and in the initial-guess SCF run. With `NULL` an even-tempered
  basis generated from the `"ahlrichs"` fitting basis is used. The
  density fitting only approximates the solver: the final energy is that
  of `mf` without density fitting. \[Reconstructed based on pyscf source
  code, tested to work.\]. PySCF default: `NULL`.

- dual_basis:

  Basis set of a projected copy of the molecule on which the approximate
  (density-fitted) Newton solver evaluates the orbital Hessian, to make
  it cheaper. A basis name is applied to all elements; a named list
  (e.g. `list(O = "sto-3g")`) replaces, for the listed elements only,
  the PySCF choice (3-21G for nuclear charge up to 10, DZP for 11-12, DZ
  for 13-18, DZP up to 86, STO-3G above). With `NULL` the basis of `mf`
  is used. The final energy and orbitals are in the basis of `mf`.
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Further arguments passed to the Python function.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.scf.fast_newton` (copyright the PySCF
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

Docstring of `pyscf.scf.fast_newton` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    This is a wrap function which combines several operations. This
    function first setup the initial guess
    from density fitting calculation then use  for
    Newton solver and call Newton solver.

    Newton solver attributes [max_cycle_inner, max_stepsize, ah_start_tol,
    ah_conv_tol, ah_grad_trust_region, ...] can be passed through '...'.

## See also

[`scf`](https://akihav-utu.github.io/RPySCF/reference/scf.md) for an
overview of all `scf` wrappers; `scf$fast_newton` for direct access to
the Python object.
