# The Pipek-Mezey localization optimizer that maximizes the orbital population using... (`pyscf.lo.PipekMezeyComplex`)

The Pipek-Mezey localization optimizer that maximizes the orbital
population using real-valued orthogonal rotation. R interface to the
Python object `pyscf.lo.PipekMezeyComplex`. The same Python object is
also available as `PMComplex` (R: `lo_PMComplex`).

## Usage

``` r
lo_PipekMezeyComplex(mol, mo_coeff, pop_method = NULL, kpt = NULL, ...)

lo_PMComplex(mol, mo_coeff, pop_method = NULL, kpt = NULL, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- mo_coeff:

  size (N,N) numpy\$array. The orbital space to localize for PM
  localization. When initializing the localization optimizer
  `bopt = PM(mo_coeff)`, Note these orbitals `mo_coeff` may or may not
  be used as initial guess, depending on the attribute `.init_guess` .
  If `.init_guess` is set to NULL, the `mo_coeff` will be used as
  initial guess. If `.init_guess` is 'atomic', a few atomic orbitals
  will be constructed inside the space of the input orbitals and the
  atomic orbitals will be used as initial guess. Note when calling
  .kernel(orb) method with a set of orbitals as argument, the orbitals
  will be used as initial guess regardless of the value of the
  attributes .mo_coeff and .init_guess.

- pop_method:

  str. How the orbital population is calculated, see JCTC 10, 642 (2014)
  for discussion. Options are: - 'meta-lowdin' (default) as defined in
  JCTC 10, 3784 (2014) - 'mulliken' original Pipek-Mezey scheme, JCP 90,
  4916 (1989) - 'lowdin' Lowdin charges, JCTC 10, 642 (2014) - 'iao' or
  'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin)
  orthogonalization, JCTC 9, 4384 (2013) - 'iao-biorth' biorthogonalized
  IAOs, JPCA 128, 8570 (2024) - 'becke' Becke charges, JCTC 10,
  642 (2014) The IAO and Becke charges do not depend explicitly on the
  basis set, and have a complete basis set limit \[JCTC 10, 642
  (2014)\]. PySCF default: `NULL`.

- kpt:

  For a periodic `Cell` (from
  [`pbc_M`](https://akihav-utu.github.io/RPySCF/reference/pbc_M.md)):
  the k-point (numeric vector of 3 Cartesian components, in 1/Bohr) at
  which the AO overlap matrix for the atomic populations is computed.
  For a molecule (`Mole`) it is ignored. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.lo.pipek.PipekMezeyComplex` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.lo.PipekMezeyComplex` and of the
methods of the returned object (copyright the PySCF developers, Apache
License 2.0; original documentation at <https://pyscf.org>), with Python
names and calls written in R. RPySCF added the notes on calling from R,
some page titles, the texts marked \[Reconstructed based on pyscf source
code ...\] or \[Taken from pyscf help prose\], and the method summaries
named in the note above the Methods list.

Creates the Python object from `mol`, `mo_coeff`, `pop_method`, `kpt`
and then sets the attributes given in `...`, the same as
`pyscf_import("lo")$PipekMezeyComplex(mol, mo_coeff, pop_method, kpt)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.lo.pipek.PipekMezeyComplex` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$atomic_pops`,
`$cost_function`, `$dump_flags`, `$extract_rotation`, `$gen_g_hop`,
`$get_grad`, `$identity_rotation`, `$init_guess_by_atomic`,
`$init_guess_by_cholesky`, `$pack_uniq_var`, `$rotate_orb`, `$sort_orb`,
`$stability`, `$stability_jacobi`, `$unpack_uniq_var`,
`$update_rotation`, `$zero_uniq_var` reconstructed from the PySCF source
code and tested to work; of `$get_proj_data` taken from the PySCF help
prose of the function the method calls.)

- `$atomic_pops(mol, mo_coeff, method = NULL, kpt = NULL, proj_data = NULL, mode = NULL, verbose = NULL)`:

  Returns the atomic population tensor of the orbitals `mo_coeff`, an
  array natm x n x n of matrix elements \<i\|P_A\|j\> (with
  `mode = "pop"` only the natm x n diagonal), using `$pop_method` unless
  `method` is given.

- `$cost_function(u = NULL, mode = "pop")`:

  Returns the Pipek-Mezey cost function, the sum over atoms and orbitals
  of the atomic populations raised to `$exponent`, for the orbitals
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

  Returns a list of the gradient (as from `$get_grad()`), a function
  giving the Hessian-vector product (takes a 1-d array such as
  `as.array(x)`) and the Hessian diagonal of the Pipek-Mezey cost
  function for complex orbital rotations (real and imaginary parts
  packed into one vector of length n(n-1)).

- `$get_grad(u = NULL, proj = NULL)`:

  Returns the gradient of the Pipek-Mezey cost function with respect to
  complex orbital rotations, real and imaginary parts packed into one
  real vector of length n(n-1) for n orbitals.

- `$get_init_guess(key = "atomic")`:

  Generate initial guess for localization

- `$get_proj_data(mol = NULL, mo_coeff = NULL, method = NULL, kpt = NULL, minao = NULL)`:

  Precompute data for atomic projectors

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

  Kernel function is the main driver of a method

- `$pack_uniq_var(mat)`:

  Returns the strictly lower-triangular elements (row by row) of a
  complex square matrix as one real vector, real parts followed by
  imaginary parts.

- `$rotate_orb(u = NULL)`:

  Returns the orbital coefficient matrix `$mo_coeff` multiplied by the
  rotation matrix `u`, or `$mo_coeff` itself when `u` is `NULL`.

- `$sort_orb(u)`:

  Returns `$mo_coeff` rotated by `u` after reordering the columns of `u`
  so that each rotated orbital stays as close as possible to the
  corresponding input orbital.

- `$stability(verbose = NULL, return_status = FALSE)`:

  Checks the internal (second-order) stability of the Pipek-Mezey
  orbitals and returns `$mo_coeff` if stable or orbitals rotated along
  the unstable direction otherwise; with `return_status = TRUE` returns
  a list of these orbitals and `TRUE`/`FALSE`.

- `$stability_jacobi(verbose = NULL, return_status = FALSE)`:

  Checks the stability of the Pipek-Mezey orbitals against 2 x 2
  (Jacobi) rotations of orbital pairs and returns `$mo_coeff` if stable
  or the improved orbitals otherwise; with `return_status = TRUE`
  returns a list of these orbitals and `TRUE`/`FALSE`.

- `$unpack_uniq_var(v)`:

  Returns the anti-Hermitian complex norb x norb matrix built from `v`
  (real then imaginary lower-triangle parts, a numpy array of length
  norb\*(norb-1)); the inverse of `$pack_uniq_var()`.

- `$update_rotation(u0, u1)`:

  Returns the matrix product of the rotations `u0` and `u1`.

- `$zero_uniq_var()`:

  Returns a zero vector of length `$pdim`, the number of independent
  rotation parameters.

## PySCF documentation

Docstring of `pyscf.lo.PipekMezeyComplex` (PySCF 2.15.0), with the
Python names and calls in it written in R.


    The Pipek-Mezey localization optimizer that maximizes the orbital
    population using real-valued orthogonal rotation.

    Args:
        mol : Mole object

        mo_coeff : size (N,N) numpy$array
            The orbital space to localize for PM localization.
            When initializing the localization optimizer bopt = PM(mo_coeff),

            Note these orbitals mo_coeff may or may not be used as initial
            guess, depending on the attribute .init_guess . If .init_guess
            is set to NULL, the mo_coeff will be used as initial guess. If
            .init_guess is 'atomic', a few atomic orbitals will be
            constructed inside the space of the input orbitals and the atomic
            orbitals will be used as initial guess.

            Note when calling .kernel(orb) method with a set of orbitals as
            argument, the orbitals will be used as initial guess regardless of
            the value of the attributes .mo_coeff and .init_guess.

    Attributes for PM class:
        verbose : int
            Print level.  Default value equals to Mole$verbose.
        max_memory : float or int
            Allowed memory in MB.  Default value equals to Mole$max_memory.
        conv_tol : float
            Converge threshold.  Default 1e-6
        conv_tol_grad : float
            Converge threshold for orbital rotation gradients.  Default 1e-3
        max_cycle : int
            The max. number of macro iterations. Default 100
        max_iters : int
            The max. number of iterations in each macro iteration. Default 20
        max_stepsize : float
            The step size for orbital rotation.  Small step (0.005 - 0.05) is preferred.
            Default 0.03.
        init_guess : str or NULL
            Initial guess for optimization. If set to NULL, orbitals defined
            by the attribute .mo_coeff will be used as initial guess. If set
            to 'atomic', atomic orbitals will be used as initial guess.
            Default 'atomic'
        pop_method : str
            How the orbital population is calculated, see JCTC 10, 642
            (2014) for discussion. Options are:
            - 'meta-lowdin' (default) as defined in JCTC 10, 3784 (2014)
            - 'mulliken' original Pipek-Mezey scheme, JCP 90, 4916 (1989)
            - 'lowdin' Lowdin charges, JCTC 10, 642 (2014)
            - 'iao' or 'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin)
              orthogonalization, JCTC 9, 4384 (2013)
            - 'iao-biorth' biorthogonalized IAOs, JPCA 128, 8570 (2024)
            - 'becke' Becke charges, JCTC 10, 642 (2014)
            The IAO and Becke charges do not depend explicitly on the
            basis set, and have a complete basis set limit [JCTC 10,
            642 (2014)].
        exponent : int
            The power to define norm. It can be any integer >= 2. Default 2.
        algorithm : str
            Algorithm for maximizing the PM metric function. Currently support
            'ciah' and 'bfgs'. Default 'ciah'.
        minao : str or basis
            MINAO for constructing IAO. This switch only affects calculations with
            pop_method = 'iao'/'ibo'/'iao-biorth'. Default 'minao'.

    Saved results

        mo_coeff : ndarray
            Localized orbitals

## See also

[`pyscf.lo`](https://akihav-utu.github.io/RPySCF/reference/pyscf.lo.md)
for an overview of all `lo` wrappers;
`pyscf_import("lo")$PipekMezeyComplex` for direct access to the Python
object.
