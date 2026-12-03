# Object to perform seminumerical evaluation of J/K matrix (`pyscf.sgx.SGX`)

Object to perform seminumerical evaluation of J/K matrix. R interface to
the Python object `pyscf.sgx.SGX`.

## Usage

``` r
sgx_SGX(mol, auxbasis = NULL, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- auxbasis:

  Auxiliary basis set (a name, or a basis specification as for
  `mol$basis`) for the density-fitted Coulomb matrix J, which is used
  when `$dfj` is `TRUE`; the exchange matrix K is always evaluated
  seminumerically. With `NULL` a default auxiliary basis for `mol$basis`
  is chosen. Available as `$auxbasis`. \[Reconstructed based on pyscf
  source code, tested to work.\]. PySCF default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.sgx.sgx.SGX` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.sgx.SGX` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol`, `auxbasis` and then sets the
attributes given in `...`, the same as
`pyscf_import("sgx")$SGX(mol, auxbasis)$set(...)`. Attributes that hold
an `int` in PySCF also receive whole numbers as `int`. R matrices are
sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.sgx.sgx.SGX` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$build`,
`$dump_flags`, `$get_jk` reconstructed from the PySCF source code and
tested to work.)

- `$build(level = NULL)`:

  Generates the seminumerical-exchange integration grids (`$grids`,
  level `grids_level_f` unless `level` is given) and the integral
  optimizer, clears cached data and returns the SGX object.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$get_jk(dm, hermi = 1L, vhfopt = NULL, with_j = TRUE, with_k = TRUE, direct_scf_tol = 1e-13, omega = NULL)`:

  Returns `list(vj, vk)` for density matrix `dm`, with exchange from
  seminumerical integration and Coulomb from density fitting, exact
  integrals or the grid; an entry not requested is `NULL`.

- `$kernel(...)`:

  Kernel function is the main driver of a method

- `$reset(mol = NULL)`:

  Reset mol and clean up relevant attributes for scanner mode

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `auxmol`:

  (Installed default: `NULL`.)

- `blockdim`:

  (Installed default: `1200`.)

- `bound_algo`:

  (Installed default: `"sample_pos"`.)

- `debug`:

  (Installed default: `FALSE`.)

- `dfj`:

  (Installed default: `TRUE`.)

- `direct_j`:

  (Installed default: `FALSE`.)

- `fit_ovlp`:

  (Installed default: `TRUE`.)

- `grids`:

  (Installed default: `NULL`.)

- `grids_level_f`:

  (Installed default: `2`.)

- `grids_level_i`:

  (Installed default: `2`.)

- `grids_switch_thrd`:

  (Installed default: `0.03`.)

- `grids_thrd`:

  (Installed default: `1e-10`.)

- `max_memory`:

  (Installed default: `4000`.)

- `optk`:

  (Installed default: `TRUE`.)

- `sgx_tol_energy`:

  (Installed default: `"auto"`.)

- `sgx_tol_potential`:

  (Installed default: `"auto"`.)

- `use_opt_grids`:

  (Installed default: `TRUE`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.sgx.SGX` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Object to perform seminumerical evaluation of J/K matrix.

    Basic attributes:
        grids_thrd : float
            Remove grids with small weights using this threshold.
            Default is 1e-10.
        grids_level_i : int
            Initial grids level (coarse grid for early SCF iterations).
            Default is 2.
        grids_level_f : int
            Final grids level (dense grid for final SCF iterations).
            Default is 2.
        use_opt_grids : bool
            Use optimized grids for SGX based on ORCA. Default is TRUE.
        fit_ovlp : bool
            Numerically fit overlap matrix to improve numerical precision.
            Default is TRUE.
        grids_switch_thrd : float
            Threshold of density matrix convergence to switch from the coarse
            initial grid (grids_level_i) to the denser final grid
            (grids_level_f). Ignored if grids_level_i == grids_level_f.
            Default is 0.03.
        dfj : bool
            Compute J matrix using DF and K matrix using SGX, like in the
            RIJCOSX method in ORCA. Default is TRUE.

    Optimized SGX-K Attributes:
        optk : bool
            Turn on optimization for evaluating the K-matrix with SGX.
            Only has an effect if dfj is TRUE. Default is TRUE.
        sgx_tol_energy : float or str
            DM screening error tolerance for the energy. "auto" means
            set automatically using direct_scf_tol. Default="auto".
        sgx_tol_potential : float or str
            DM screening error tolerance for the potential (K-matrix).
            "auto" means set to sqrt(sgx_tol_energy), or sqrt(direct_scf_tol)
            if sgx_tol_energy is NULL. Default="auto".
        bound_algo : str
            Bound algo determines how the three-center integral upper bounds
            are estimated. Default is "sample_pos".

    If (sgx_tol_energy, sgx_tol_potential) is
        (float/"auto", float/"auto"): Bound energy and potential error;
        (float/"auto", NULL): Bound energy error only;
        (NULL, float/"auto"): Bound potential error only;
        (NULL, NULL): Turn off DM screening (no energy or potential error).
    It is recommended to bound both energy and potential error
    for numerical stability.

    Attribute bound_algo can be
        "ovlp":
            Screen integrals based on overlap of
            orbital pairs. Overlap serves as a rough
            approximation of the maximum ESP integral.
        "sample":
            Provide an approximate but accurate
            upper bound for the ESP integrals by sampling
            _nquad points for each shell pair.
        "sample_pos":
            Same as sample, but the ESP
            bounds are position-dependent, which gives
            a slight speed increase for large systems
            and a significant speed increase for
            short-range hybrids.
    Default is "sample_pos" and is recommended for most cases.

    Debugging Attributes:
        debug : bool
            Whether to use debug mode. Default is FALSE.
        blockdim : int
            Max block size for grids when debug=TRUE. Default 1200.
        direct_j : bool
            Run the calculation with direct integral J-matrix. Default FALSE.
        _symm_ovlp_fit: bool
            Default TRUE. Perform a "symmetric" overlap fit when optk is TRUE.
            When fit_ovlp=TRUE, _symm_ovlp_fit=TRUE is required for exact
            analytical gradients. Note that symmetric overlap fitting is not
            "exact" overlap fitting. It fits the overlap correctly to
            first order in the difference between the exact and numerical
            overlap matrix. This difference is quite small for any reasonable
            grid, so this approximation typically works well. Set to FALSE
            (not typically recommended) to obtain "exact" overlap fitting
            and abandon exact analytical gradients.

## See also

[`pyscf.sgx`](https://akihav-utu.github.io/RPySCF/reference/pyscf.sgx.md)
for an overview of all `sgx` wrappers; `pyscf_import("sgx")$SGX` for
direct access to the Python object.
