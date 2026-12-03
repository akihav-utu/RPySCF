# Full CI solver (`pyscf.fci.SelectedCI`)

Full CI solver R interface to the Python object `pyscf.fci.SelectedCI`.
The same Python object is also available as `SCI` (R: `fci_SCI`).

## Usage

``` r
fci_SelectedCI(mol = NULL, ...)

fci_SCI(mol = NULL, ...)
```

## Arguments

- mol:

  A built PySCF `Mole` object, see
  [`gto_M`](https://akihav-utu.github.io/RPySCF/reference/gto_M.md).

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.fci.selected_ci.SelectedCI` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.fci.SelectedCI` and of the methods of
the returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `mol` and then sets the attributes given
in `...`, the same as `pyscf_import("fci")$SelectedCI(mol)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.fci.selected_ci.SelectedCI` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$contract_ss`,
`$dump_flags`, `$eig`, `$enlarge_space`, `$gen_linkstr`, `$kernel`,
`$kernel_fixed_space`, `$large_ci`, `$make_hdiag`, `$make_precond`
reconstructed from the PySCF source code and tested to work; of
`$transform_ci_for_orbital_rotation` taken from the PySCF help prose of
the function the method calls.)

- `$absorb_h1e(h1e, eri, norb, nelec, fac = 1L)`:

  Modify 2e Hamiltonian to include 1e Hamiltonian contribution

- `$contract_1e(f1e, fcivec, norb, nelec, link_index = NULL, ...)`:

  Contract the 1-electron Hamiltonian with a FCI vector to get a new FCI
  vector

- `$contract_2e(eri, civec_strs, norb, nelec, link_index = NULL, ...)`:

  Contract the 4-index tensor eri\[pqrs\] with a FCI vector

- `$contract_ss(fcivec, norb, nelec)`:

  Applies S^2 to a selected-CI vector and returns the resulting matrix;
  the vector must be a C-ordered SCIvector that carries its determinant
  strings, so a plain R matrix fails.

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts and
  similar) to the output log when `verbose` is 4 or higher; returns
  `NULL`.

- `$eig(op, x0 = NULL, precond = NULL, ...)`:

  Diagonalizes a Hamiltonian given as a matrix (all eigenpairs) or as a
  function (Davidson; then `x0`, `precond` and `nroots` are needed),
  sets `$converged`, and returns a list of eigenvalues and eigenvectors.

- `$energy(h1e, eri, fcivec, norb, nelec, link_index = NULL)`:

  Compute the FCI electronic energy for given Hamiltonian and FCI vector

- `$enlarge_space(civec_strs, eri, norb, nelec)`:

  Adds the determinant strings connected to the current ones by large
  Hamiltonian elements (`$select_cutoff`, `$ci_coeff_cutoff`) and
  returns the CI vector embedded in the enlarged space as a matrix;
  `civec_strs` must carry its strings.

- `$gen_linkstr(norb, nelec, tril = TRUE, spin = NULL, ci_strs = NULL)`:

  Returns a list of four link tables (alpha creation-annihilation, alpha
  double-annihilation, and the same for beta) for the selected
  determinant strings `ci_strs` (default `$_strs`).

- `$get_init_guess(ci_strs, norb, nelec, nroots, hdiag)`:

  Initial guess is the single Slater determinant

- `$kernel(h1e, eri, norb, nelec, ci0 = NULL, tol = NULL, lindep = NULL, max_cycle = NULL, max_space = NULL, nroots = NULL, davidson_only = NULL, max_memory = NULL, verbose = NULL, ecore = 0L, ...)`:

  Runs selected CI, growing the determinant space from the HF
  determinant until the energy converges; stores the strings in `$_strs`
  and returns a list of the energy (plus `ecore`) and the CI matrix.

- `$kernel_fixed_space(h1e, eri, norb, nelec, ci_strs, ci0 = NULL, tol = NULL, lindep = NULL, max_cycle = NULL, max_space = NULL, nroots = NULL, davidson_only = NULL, max_memory = NULL, verbose = NULL, ecore = 0L, ...)`:

  Diagonalizes the Hamiltonian in the fixed determinant space `ci_strs`
  (list of alpha and beta bit-string integers) and returns a list of the
  energy (plus `ecore`) and the CI matrix (alpha x beta strings).

- `$large_ci(civec_strs, norb, nelec, tol = 0.1, return_strs = TRUE)`:

  Returns a list of (coefficient, alpha string, beta string) triples for
  the determinants with absolute coefficient above `tol`; strings are
  binary character strings, or 0-based occupied-orbital vectors if
  `return_strs = FALSE`.

- `$make_hdiag(eri, ci_strs, norb, nelec, compress = FALSE)`:

  Returns the diagonal Hamiltonian elements (without core energy) for
  all alpha x beta pairs of the determinant strings `ci_strs` as a
  vector.

- `$make_precond(hdiag, pspaceig = NULL, pspaceci = NULL, addr = NULL)`:

  Returns a Davidson preconditioner, a function of a vector and an
  energy that divides the vector by `hdiag` minus the energy (shifted by
  `$level_shift`), or uses the P-space Hamiltonian when `pspaceig` is
  given.

- `$make_rdm1(civec_strs, norb, nelec, link_index = NULL)`:

  Spin-traced 1-particle density matrix

- `$make_rdm12(civec_strs, norb, nelec, link_index = NULL, ...)`:

  Spin traced 1- and 2-particle density matrices

- `$make_rdm123(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 1-, 2-, and 3-particle density matrices

- `$make_rdm1234(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin traced 1-, 2-, 3, 4-particle density matrices

- `$make_rdm1234s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1-, 2-, 3, 4-particle density matrices

- `$make_rdm123s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)`:

  Spin separated 1-, 2-, and 3-particle density matrices

- `$make_rdm12s(civec_strs, norb, nelec, link_index = NULL, ...)`:

  Spin separated 1- and 2-particle density matrices

- `$make_rdm1s(civec_strs, norb, nelec, link_index = NULL)`:

  Spin separated 1-particle density matrices

- `$make_rdm2(civec_strs, norb, nelec, link_index = NULL, ...)`:

  Spin-traced two-particle density matrix

- `$make_rdm2s(civec_strs, norb, nelec, link_index = NULL, ...)`:

  Spin separated 2-particle density matrices

- `$pspace(h1e, eri, norb, nelec, hdiag = NULL, np = 400L)`:

  pspace Hamiltonian to improve Davidson preconditioner

- `$spin_square(civec_strs, norb, nelec)`:

  Spin square for RHF-FCI CI wfn only (obtained from spin-degenerated
  Hamiltonian)

- `$to_gpu(out = NULL)`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$trans_rdm1(cibra, ciket, norb, nelec, link_index = NULL)`:

  Spin traced transition 1-particle density matrices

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
  default: `1e-09`.)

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

- `ci_coeff_cutoff`:

  (Installed default: `0.0005`.)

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

- `select_cutoff`:

  (Installed default: `0.0005`.)

- `start_tol`:

  (Installed default: `0.0003`.)

- `threads`:

  (Installed default: `NULL`.)

- `tol_decay_rate`:

  (Installed default: `0.3`.)

## PySCF documentation

Docstring of `pyscf.fci.SelectedCI` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Full CI solver

    Attributes:
        verbose : int
            Print level.  Default value equals to Mole$verbose.
        max_cycle : int
            Total number of iterations. Default is 100
        max_space : tuple of int
            Davidson iteration space size. Default is 14.
        conv_tol : float
            Energy convergence tolerance. Default is 1e-10.
        level_shift : float
            Level shift applied in the preconditioner to avoid singularity.
            Default is 1e-3
        davidson_only : bool
            By default, the entire Hamiltonian matrix will be constructed and
            diagonalized if the system is small (see attribute pspace_size).
            Setting this parameter to TRUE will enforce the eigenvalue
            problems being solved by Davidson subspace algorithm.  This flag
            should be enabled when initial guess is given or particular spin
            symmetry or point-group symmetry is required because the initial
            guess or symmetry are completely ignored in the direct diagonalization.
        pspace_size : int
            The dimension of Hamiltonian matrix over which Davidson iteration
            algorithm will be used for the eigenvalue problem.  Default is 400.
            This is roughly corresponding to a (6e,6o) system.
        nroots : int
            Number of states to be solved.  Default is 1, the ground state.
        spin : int or NULL
            Spin (2S = nalpha-nbeta) of the system.  If this attribute is NULL,
            spin will be determined by the argument nelec (number of electrons)
            of the kernel function.
        wfnsym : str or int
            Symmetry of wavefunction.  It is used only in direct_spin1_symm
            and direct_spin0_symm solver.

    Saved results

        eci : float or a list of float
            FCI energy(ies)
        ci : nparray
            FCI wfn vector(s)
        converged : bool (or a list of bool for multiple roots)
            Whether davidson iteration is converged

    Examples:

    > library(RPySCF)
    > mol <- gto_M(atom = "Li 0 0 0; Li 0 0 1", basis = "sto-3g")
    > mf <- scf_RHF(mol)$run()
    > h1 <- t(mf$mo_coeff) %*% mf$get_hcore() %*% mf$mo_coeff
    > eri <- ao2mo_kernel(mol, mf$mo_coeff)
    > cisolver <- fci_FCI(mol)
    > res <- cisolver$kernel(h1, eri, dim(h1)[[2]], mol$nelec, ecore = mol$energy_nuc())
    > e <- res[[1]]
    > ci <- res[[2]]
    > print(e)
    -14.4197890826

## See also

[`pyscf.fci`](https://akihav-utu.github.io/RPySCF/reference/pyscf.fci.md)
for an overview of all `fci` wrappers; `pyscf_import("fci")$SelectedCI`
for direct access to the Python object.
