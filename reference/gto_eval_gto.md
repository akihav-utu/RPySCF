# Evaluate atomic orbitals on grid points (`pyscf.gto.eval_gto`)

Evaluate AO function value on the given grids, R interface to the Python
object `pyscf.gto.eval_gto`.

## Usage

``` r
gto_eval_gto(
  mol,
  eval_name,
  coords,
  comp = NULL,
  shls_slice = NULL,
  non0tab = NULL,
  ao_loc = NULL,
  cutoff = NULL,
  out = NULL
)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- eval_name:

  str. The possible values are listed in a table in section 'PySCF
  documentation'.

- coords:

  2D array, shape (N,3). The coordinates of the grids.

- comp:

  int. Number of the components of the operator. PySCF default: `NULL`.

- shls_slice:

  2-element list. (shl_start, shl_end). If given, only part of AOs
  (shl_start \<= shell_id \< shl_end) are evaluated. By default, all
  shells defined in mol will be evaluated. PySCF default: `NULL`.

- non0tab:

  2D bool array. mask array to indicate whether the AO values are zero.
  The mask array can be obtained by calling `dft$gen_grid$make_mask`.
  PySCF default: `NULL`.

- ao_loc:

  Integer vector of AO offsets of the shells, as from `mol$ao_loc_nr()`
  (or `mol$ao_loc_2c()` for spinors). `NULL`: computed from `mol` and
  `eval_name`. \[Reconstructed based on pyscf source code, tested to
  work.\]. PySCF default: `NULL`.

- cutoff:

  float. AO values smaller than cutoff will be set to zero. The default
  cutoff threshold is ~1e-22 (defined in gto/grid_ao_drv.h). PySCF
  default: `NULL`.

- out:

  ndarray. If provided, results are written into this array. PySCF
  default: `NULL`.

## Value

An 2D to 4D array for AO values on grids. If eval_name is scalar
functions, such as GTOval and GTOval_ip_cart, the shape of the return is
(N,nao) for GTOval, and (\*,N,nao) for other functions. If eval_name is
spinor functions, such as GTOval_spinor and GTOval_sp_spinor, the shape
of the return is (2,N,nao) for GTOval_spinor, and (2,\*,N,nao) for other
functions. The leading dimension 2 represents the spin-up and spin-down
components of the spinor basis.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.eval_gto` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `comp` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.eval_gto` (PySCF 2.15.0), with the Python names
and calls in it written in R. The examples are R code using the RPySCF
wrappers, shown with R's prompts (`>`, `+`); the lines after them are
the output printed by PySCF.


    Evaluate AO function value on the given grids,

    Args:
        eval_name : str

            ========================  ======  =======================
            Function                  comp    Expression
            ========================  ======  =======================
            "GTOval_sph"              1       |AO>
            "GTOval_ip_sph"           3       nabla |AO>
            "GTOval_ig_sph"           3       (#C(0 1) g) |AO>
            "GTOval_ipig_sph"         9       (#C(0 1) nabla g) |AO>
            "GTOval_cart"             1       |AO>
            "GTOval_ip_cart"          3       nabla |AO>
            "GTOval_ig_cart"          3       (#C(0 1) g)|AO>
            "GTOval_sph_deriv1"       4       GTO value and 1st order GTO values
            "GTOval_sph_deriv2"       10      All derivatives up to 2nd order
            "GTOval_sph_deriv3"       20      All derivatives up to 3rd order
            "GTOval_sph_deriv4"       35      All derivatives up to 4th order
            "GTOval_sp_spinor"        1       sigma dot p |AO> (spinor basis)
            "GTOval_ipsp_spinor"      3       nabla sigma dot p |AO> (spinor basis)
            "GTOval_ipipsp_spinor"    9       nabla nabla sigma dot p |AO> (spinor basis)
            ========================  ======  =======================

        atm : int32 ndarray
            libcint integral function argument
        bas : int32 ndarray
            libcint integral function argument
        env : float64 ndarray
            libcint integral function argument

        coords : 2D array, shape (N,3)
            The coordinates of the grids.

    Kwargs:
        comp : int
            Number of the components of the operator
        shls_slice : 2-element list
            (shl_start, shl_end).
            If given, only part of AOs (shl_start <= shell_id < shl_end) are
            evaluated.  By default, all shells defined in mol will be evaluated.
        non0tab : 2D bool array
            mask array to indicate whether the AO values are zero.  The mask
            array can be obtained by calling dft$gen_grid$make_mask
        cutoff : float
            AO values smaller than cutoff will be set to zero. The default
            cutoff threshold is ~1e-22 (defined in gto/grid_ao_drv.h)
        out : ndarray
            If provided, results are written into this array.

    Returns:
        An 2D to 4D array for AO values on grids.
        If eval_name is scalar functions, such as GTOval and GTOval_ip_cart,
        the shape of the return is (N,nao) for GTOval, and (*,N,nao) for other
        functions.
        If eval_name is spinor functions, such as GTOval_spinor and GTOval_sp_spinor,
        the shape of the return is (2,N,nao) for GTOval_spinor, and (2,*,N,nao)
        for other functions. The leading dimension 2 represents the spin-up and
        spin-down components of the spinor basis.

    Examples:

    > mol <- gto_M(atom = "O 0 0 0; H 0 0 1; H 0 1 0", basis = "ccpvdz")
    > coords <- matrix(runif(100 * 3), 100, 3)  # 100 random points
    > ao_value <- mol$eval_gto("GTOval_sph", coords)
    > print(dim(ao_value))
    (100, 24)
    > ao_value <- mol$eval_gto("GTOval_ig_sph", coords)
    > print(dim(ao_value))
    (3, 100, 24)
    > res <- mol$eval_gto("GTOval_spinor", coords)
    > ao_a <- res[[1]]
    > ao_b <- res[[2]]
    > print(dim(ao_a))
    (100, 24)

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$eval_gto` for direct access to the
Python object.
