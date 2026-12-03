# For most methods, there are three stream functions to pipe computing stream: (`pyscf.lo.EdmistonRuedenberg`)

For most methods, there are three stream functions to pipe computing
stream: R interface to the Python object `pyscf.lo.EdmistonRuedenberg`.
The same Python object is also available as `ER` (R: `lo_ER`).

## Usage

``` r
lo_EdmistonRuedenberg(mol, mo_coeff, ...)

lo_ER(mol, mo_coeff, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mo_coeff:

  Matrix of orbital coefficients (AOs in rows, one column per orbital)
  spanning the space to localize, e.g. the occupied columns of
  `mf$mo_coeff`. The localized orbitals returned by `$kernel()` are
  orthogonal rotations of these columns, so they span the same space.
  \[Reconstructed based on pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.lo.edmiston.EdmistonRuedenberg` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.EdmistonRuedenberg` and of the
methods of the returned object (copyright the PySCF developers, Apache
License 2.0; original documentation at <https://pyscf.org>), with Python
names and calls written in R. RPySCF added the notes on calling from R,
some page titles, the texts marked \[Reconstructed based on pyscf source
code ...\] or \[Taken from pyscf help prose\], and the method summaries
named in the note above the Methods list.

Creates the Python object from `mol`, `mo_coeff` and then sets the
attributes given in `...`, the same as
`pyscf_import("lo")$EdmistonRuedenberg(mol, mo_coeff)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.lo.edmiston.EdmistonRuedenberg` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$cost_function`,
`$dump_flags`, `$extract_rotation`, `$gen_g_hop`, `$get_grad`,
`$identity_rotation`, `$init_guess_by_atomic`,
`$init_guess_by_cholesky`, `$kernel`, `$pack_uniq_var`, `$rotate_orb`,
`$sort_orb`, `$stability`, `$unpack_uniq_var`, `$update_rotation`,
`$zero_uniq_var` reconstructed from the PySCF source code and tested to
work; of `$get_jk` taken from the PySCF help prose of the function the
method calls.)

- `$cost_function(u = NULL)`:

  Returns the Edmiston-Ruedenberg cost function, the sum of the orbital
  self-repulsion integrals (ii\|ii) (Hartree) of the orbitals
  `$rotate_orb(u)`; `$kernel()` maximises it.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts and
  similar) to the output log when `verbose` is 4 or higher; returns
  `NULL`.

- `$extract_rotation(dr, u0 = NULL)`:

  Returns the unitary rotation matrix exp(K) for the packed rotation
  parameters `dr` (a numpy array, e.g.
  [`reticulate::np_array()`](https://rstudio.github.io/reticulate/reference/np_array.html)),
  multiplied onto `u0` when given.

- `$gen_g_hop(u = NULL)`:

  Returns a list of the orbital-rotation gradient (as from
  `$get_grad()`), a function giving the Hessian-vector product (takes a
  1-d array such as `as.array(x)`) and the Hessian diagonal of the
  Edmiston-Ruedenberg cost function at the rotation `u`.

- `$get_grad(u = NULL)`:

  Returns the gradient of the Edmiston-Ruedenberg cost function with
  respect to the independent orbital rotations (a vector of length
  n(n-1)/2 for n orbitals), at the rotation `u` (`NULL`: none).

- `$get_init_guess(key = "atomic")`:

  Generate initial guess for localization

- `$get_jk(u = NULL)`:

  Compute J, K matrices for all input density matrices

- `$identity_rotation()`:

  Returns the norb x norb identity matrix, the rotation for zero
  parameters.

- `$init_guess_by_atomic()`:

  Returns the unitary n x n matrix (n orbitals) that rotates `$mo_coeff`
  towards orbitals resembling the atomic orbitals; used as the starting
  rotation when `init_guess = "atomic"`.

- `$init_guess_by_cholesky()`:

  Returns the unitary n x n matrix that rotates `$mo_coeff` into
  Cholesky-localized orbitals spanning the same space; used as the
  starting rotation when `init_guess = "cholesky"`.

- `$kernel(mo_coeff = NULL, callback = NULL, verbose = NULL)`:

  Runs the orbital localization starting from `$mo_coeff` (or the
  argument `mo_coeff`), stores the localized orbitals in `$mo_coeff` and
  returns them as a matrix.

- `$pack_uniq_var(mat)`:

  Returns the strictly lower-triangular elements (row by row) of the
  real part of a square matrix as a numeric vector.

- `$rotate_orb(u = NULL)`:

  Returns the orbital coefficient matrix `$mo_coeff` multiplied by the
  rotation matrix `u`, or `$mo_coeff` itself when `u` is `NULL`.

- `$sort_orb(u)`:

  Returns `$mo_coeff` rotated by `u` after reordering the columns of `u`
  so that each rotated orbital stays as close as possible to the
  corresponding input orbital.

- `$stability(verbose = NULL, return_status = FALSE)`:

  Checks the internal (second-order) stability of the localized orbitals
  and returns `$mo_coeff` if stable or orbitals rotated along the
  unstable direction otherwise; with `return_status = TRUE` returns a
  list of these orbitals and `TRUE`/`FALSE`.

- `$unpack_uniq_var(v)`:

  Returns the antisymmetric norb x norb matrix whose lower triangle is
  filled from `v` (a numpy array, e.g. `reticulate::np_array(v)`); the
  inverse of `$pack_uniq_var()`.

- `$update_rotation(u0, u1)`:

  Returns the matrix product of the rotations `u0` and `u1`.

- `$zero_uniq_var()`:

  Returns a zero vector of length `$pdim`, the number of independent
  rotation parameters.

## PySCF documentation

Docstring of `pyscf.lo.EdmistonRuedenberg` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    For most methods, there are three stream functions to pipe computing stream:

    1 .set_ function to update object attributes, eg
    mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
    mf = scf_RHF(mol); mf$conv_tol=1e-5

    2 .run function to execute the kernel function (the function arguments
    are passed to kernel function).  If keyword arguments is given, it will first
    call .set function to update object attributes then execute the kernel
    function.  Eg
    mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
    mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)

    3 .apply function to apply the given function/class to the current object
    (function arguments and keyword arguments are passed to the given function).
    Eg
    mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
    mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers;
`pyscf_import("lo")$EdmistonRuedenberg` for direct access to the Python
object.
