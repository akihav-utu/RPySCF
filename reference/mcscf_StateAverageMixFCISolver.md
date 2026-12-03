# State-averaged solver built from several FCI solvers (e.g (`pyscf.mcscf.StateAverageMixFCISolver`)

State-averaged solver built from several FCI solvers (e.g. for different
spin or symmetry states): `$kernel()` runs each solver for its own
`nroots`, collects all state energies in `$e_states` and returns the
weighted average energy. It is normally created by
[`mcscf_state_average_mix`](https://akihav-utu.github.io/RPySCF/reference/mcscf_state_average_mix.md).
\[Reconstructed based on pyscf source code, tested to work.\] R
interface to the Python object `pyscf.mcscf.StateAverageMixFCISolver`.

## Usage

``` r
mcscf_StateAverageMixFCISolver(fcisolvers, weights, ...)
```

## Arguments

- fcisolvers:

  List of FCI solver objects (e.g. from
  [`fci_solver`](https://akihav-utu.github.io/RPySCF/reference/fci_solver.md)),
  each with its own `nroots`; the attributes of the first solver are
  copied into the new object. \[Reconstructed based on pyscf source
  code, tested to work.\]

- weights:

  Numeric vector of state weights, one per state in the order of the
  solvers and their roots; its length sets `$nroots`. \[Reconstructed
  based on pyscf source code, tested to work.\]

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.mcscf.addons.StateAverageMixFCISolver` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.mcscf.StateAverageMixFCISolver`; the description and argument
texts on this page were written for RPySCF from the PySCF source code
and are marked \[Reconstructed based on pyscf source code ...\]. Method
summaries not named in the note above the Methods list are taken from
the PySCF docstrings of the methods (copyright the PySCF developers,
Apache License 2.0).

Creates the Python object from `fcisolvers`, `weights` and then sets the
attributes given in `...`, the same as
`pyscf_import("mcscf")$StateAverageMixFCISolver(fcisolvers, weights)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.mcscf.addons.StateAverageMixFCISolver`
object, called with `$` and the Python argument names. Their arguments
are converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$approx_kernel`,
`$dump_flags`, `$kernel`, `$make_rdm1`, `$make_rdm12`, `$make_rdm12s`,
`$make_rdm1s`, `$states_make_rdm1`, `$states_make_rdm12`,
`$states_make_rdm12s`, `$states_make_rdm1s`, `$states_trans_rdm12`,
`$trans_rdm12`, `$undo_state_average` reconstructed from the PySCF
source code and tested to work.)

- `$approx_kernel(h1, h2, norb, nelec, ci0 = NULL, ...)`:

  Solves the CI problem approximately with every solver in `fcisolvers`
  (falling back to `$kernel()`) and returns a list of the
  weight-averaged energy and the list of CI vectors.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$kernel(h1, h2, norb, nelec, ci0 = NULL, verbose = 0L, ...)`:

  Solves the CI problem with every solver in `fcisolvers` (each with its
  own spin), sets `$e_states` and `$converged`, and returns a list of
  the weight-averaged energy and the list of CI vectors.

- `$make_rdm1(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns the state-averaged (weighted) spin-traced one-particle density
  matrix of the active space, a ncas x ncas matrix.

- `$make_rdm12(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of the state-averaged (weighted) spin-traced
  one-particle (matrix) and two-particle (4-d array) density matrices of
  the active space.

- `$make_rdm12s(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of the state-averaged spin-separated density matrices:
  a 2 x n x n array (alpha, beta) of one-particle and a 3 x n x n x n x
  n array (aa, ab, bb) of two-particle density matrices.

- `$make_rdm1s(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of the state-averaged (weighted) alpha and beta
  one-particle density matrices of the active space.

- `$states_make_rdm1(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list with the spin-traced one-particle density matrix (ncas
  x ncas matrix) of each state, using each solver's electron count.

- `$states_make_rdm12(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of two lists, the spin-traced one-particle density
  matrices (matrices) and two-particle density matrices (4-d arrays) of
  each state.

- `$states_make_rdm12s(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns the spin-separated density matrices of each state as a nested
  list, list(list(alpha, beta), list(aa, ab, bb)), where each element is
  a list with one matrix or 4-d array per state.

- `$states_make_rdm1s(ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of two lists, the alpha and the beta one-particle
  density matrices of each state (each solver with its own spin).

- `$states_trans_rdm12(ci1, ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of two lists with the spin-traced one- and two-particle
  transition density matrices between the paired states `ci1[[i]]` and
  `ci0[[i]]`.

- `$trans_rdm12(ci1, ci0, norb, nelec, link_index = NULL, ...)`:

  Returns a list of the weight-averaged spin-traced one-particle
  (matrix) and two-particle (4-d array) transition density matrices
  between the paired states of `ci1` and `ci0`.

- `$undo_state_average()`:

  Returns a copy of the solver as an object of the original FCI solver
  class, without the `weights`, `e_states` and `fcisolvers` attributes;
  the solver itself is unchanged.

## See also

[`pyscf.mcscf`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcscf.md)
for an overview of all `mcscf` wrappers;
`pyscf_import("mcscf")$StateAverageMixFCISolver` for direct access to
the Python object.
