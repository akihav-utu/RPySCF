# FCI solver (`pyscf.fci.FCI`)

FCI solver R interface to the Python object `pyscf.fci.FCI`.

## Usage

``` r
fci_FCI(mol_or_mf, mo = NULL, singlet = FALSE, ...)
```

## Arguments

- mol_or_mf:

  A Mole object or an SCF object

- mo:

  Molecular orbital coefficients. PySCF default: `NULL`.

- singlet:

  Whether to enable spin symmetry for S=0 RHF-based FCI solver. PySCF
  default: `FALSE`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A FCI object

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.fci.FCI` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol_or_mf`, `mo`, `singlet` and then
sets the attributes given in `...`, the same as
`pyscf_import("fci")$FCI(mol_or_mf, mo, singlet)$set(...)`. Attributes
that hold an `int` in PySCF also receive whole numbers as `int`. R
matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.fci.CISolver` object, called with `$` and
the Python argument names. Their arguments are converted like those of
the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$contract_ss`,
`$dump_flags`, `$eig`, `$gen_linkstr`, `$kernel`, `$make_precond`
reconstructed from the PySCF source code and tested to work; of
`$large_ci`, `$transform_ci_for_orbital_rotation` taken from the PySCF
help prose of the function the method calls.)

- `$absorb_h1e(h1e, eri, norb, nelec, fac = 1L)`:

  Modify 2e Hamiltonian to include 1e Hamiltonian contribution

- `$contract_1e(f1e, fcivec, norb, nelec, link_index = NULL, ...)`:

  Contract the 1-electron Hamiltonian with a FCI vector to get a new FCI
  vector

- `$contract_2e(eri, fcivec, norb, nelec, link_index = NULL, ...)`:

  Contract the 4-index tensor eri\[pqrs\] with a FCI vector

- `$contract_ss(fcivec, norb, nelec)`:

  Applies the total-spin operator S^2 to an FCI vector for `norb`
  orbitals and `nelec` electrons and returns the result as a matrix of
  the same shape.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$eig(op, x0 = NULL, precond = NULL, ...)`:

  Diagonalizes a Hamiltonian given as a matrix (all eigenpairs) or as a
  function (Davidson; then `x0`, `precond` and `nroots` are needed),
  sets `$converged`, and returns a list of eigenvalues and eigenvectors.

- `$energy(h1e, eri, fcivec, norb, nelec, link_index = NULL)`:

  Compute the FCI electronic energy for given Hamiltonian and FCI vector

- `$gen_linkstr(norb, nelec, tril = TRUE, spin = NULL)`:

  Returns a list of the alpha and beta string link tables (integer
  arrays) used by the FCI contraction routines for `norb` orbitals and
  `nelec` electrons; `tril = TRUE` gives the triangular pair-index form.

- `$get_init_guess(norb, nelec, nroots, hdiag)`:

  Initial guess is the single Slater determinant

- `$kernel(h1e = <array>, eri = <array>, norb = 7L, nelec = c(5L, 5L), ci0 = NULL, ecore = 9.188258417746113, ...)`:

  Runs FCI using by default the MO integrals, orbital and electron
  numbers and nuclear repulsion of the object given to `fci_FCI`, stores
  `$e_tot` and `$ci`, and returns a list of the total energy and the CI
  matrix (alpha x beta strings).

- `$large_ci(fcivec, norb, nelec, tol = 0.1, return_strs = TRUE)`:

  Search for the largest CI coefficients

- `$make_hdiag(h1e, eri, norb, nelec, compress = FALSE)`:

  Diagonal Hamiltonian for Davidson preconditioner

- `$make_precond(hdiag, pspaceig = NULL, pspaceci = NULL, addr = NULL)`:

  Returns a Davidson preconditioner, a function of a vector and an
  energy that divides the vector by `hdiag` minus the energy (shifted by
  `$level_shift`), or uses the P-space Hamiltonian when `pspaceig` is
  given.

- `$make_rdm1(fcivec, norb, nelec, link_index = NULL)`:

  Spin-traced one-particle density matrix

- `$make_rdm12(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 1- and 2-particle density matrices

- `$make_rdm123(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 1-, 2-, and 3-particle density matrices

- `$make_rdm1234(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 1-, 2-, 3, 4-particle density matrices

- `$make_rdm1234s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1-, 2-, 3, 4-particle density matrices

- `$make_rdm123s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1-, 2-, and 3-particle density matrices

- `$make_rdm12s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1- and 2-particle density matrices

- `$make_rdm1s(fcivec, norb, nelec, link_index = NULL)`:

  Spin separated 1-particle density matrices

- `$make_rdm2(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 2-particle density matrice

- `$pspace(h1e, eri, norb, nelec, hdiag = NULL, np = 400L)`:

  pspace Hamiltonian to improve Davidson preconditioner

- `$spin_square(fcivec, norb, nelec)`:

  Spin square for RHF-FCI CI wfn only (obtained from spin-degenerated
  Hamiltonian)

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$trans_rdm1(cibra, ciket, norb, nelec, link_index = NULL)`:

  Spin traced transition 1-particle transition density matrices

- `$trans_rdm12(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced transition 1- and 2-particle transition density matrices

- `$trans_rdm12s(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1- and 2-particle transition density matrices

- `$trans_rdm1s(cibra, ciket, norb, nelec, link_index = NULL)`:

  Spin separated transition 1-particle density matrices

- `$transform_ci_for_orbital_rotation(fcivec, norb, nelec, u)`:

  Transform CI coefficients (dimension conserved) to the representation
  in new one-particle basis

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `verbose`:

  int. Print level. Default value equals to `Mole$verbose`. (Installed
  default: `0`.)

- `max_cycle`:

  int. Total number of iterations. Default is 100. (Installed default:
  `100`.)

- `max_space`:

  tuple of int. Davidson iteration space size. Default is 14. (Installed
  default: `12`.)

- `conv_tol`:

  float. Energy convergence tolerance. Default is 1e-10. (Installed
  default: `1e-10`.)

- `level_shift`:

  float. Level shift applied in the preconditioner to avoid singularity.
  Default is 1e-3. (Installed default: `0.001`.)

- `davidson_only`:

  bool. By default, the entire Hamiltonian matrix will be constructed
  and diagonalized if the system is small (see attribute pspace_size).
  Setting this parameter to TRUE will enforce the eigenvalue problems
  being solved by Davidson subspace algorithm. This flag should be
  enabled when initial guess is given or particular spin symmetry or
  point-group symmetry is required because the initial guess or symmetry
  are completely ignored in the direct diagonalization. (Installed
  default: `FALSE`.)

- `pspace_size`:

  int. The dimension of Hamiltonian matrix over which Davidson iteration
  algorithm will be used for the eigenvalue problem. Default is 400.
  This is roughly corresponding to a (6e,6o) system. (Installed default:
  `400`.)

- `nroots`:

  int. Number of states to be solved. Default is 1, the ground state.
  (Installed default: `1`.)

- `spin`:

  int or NULL. Spin (2S = nalpha-nbeta) of the system. If this attribute
  is NULL, spin will be determined by the argument nelec (number of
  electrons) of the kernel function. (Installed default: `NULL`.)

- `wfnsym`:

  str or int. Symmetry of wavefunction. It is used only in
  direct_spin1_symm and direct_spin0_symm solver. (Installed default:
  `NULL`.)

- `ci`:

  (Installed default: `NULL`.)

- `conv_tol_residual`:

  (Installed default: `NULL`.)

- `converged`:

  (Installed default: `FALSE`.)

- `eci`:

  (Installed default: `NULL`.)

- `lessio`:

  (Installed default: `FALSE`.)

- `lindep`:

  (Installed default: `1e-14`.)

- `max_memory`:

  (Installed default: `4000`.)

- `nelec`:

  (Installed default: `NULL`.)

- `norb`:

  (Installed default: `NULL`.)

- `orbsym`:

  (Installed default: `NULL`.)

- `threads`:

  (Installed default: `NULL`.)

## PySCF documentation

Docstring of `pyscf.fci.FCI` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    FCI solver

    Args:
        mol_or_mf :
            A Mole object or an SCF object

    Kwargs:
        mo :
            Molecular orbital coefficients
        singlet :
            Whether to enable spin symmetry for S=0 RHF-based FCI solver.

    Returns:
        A FCI object

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$FCI` for
direct access to the Python object.
