# Full configuration interaction solvers
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module fci: Full configuration interaction solvers
#'
#' The Python module \code{pyscf.fci} itself is loaded with \code{pyscf_import("fci")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.fci} has an R wrapper named \code{fci_<Python name>} (11 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{fci_FCI}}, \code{\link{fci_FCIvector}} and \code{\link{fci_SCIvector}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{fci_FCI}}}{FCI solver.}
#'   \item{\code{\link{fci_FCIvector}}}{An 2D np array for FCI coefficients.}
#'   \item{\code{\link{fci_SCIvector}}}{An 2D np array for selected CI coefficients.}
#'   \item{\code{\link{fci_SelectedCI}}, \code{\link{fci_SCI}}}{Full CI solver.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{fci_as_SCIvector}}}{Attach the alpha and beta strings to selected CI coefficients.}
#'   \item{\code{\link{fci_make_diag_precond}}}{Returns a diagonal preconditioner function for the Davidson solver of FCI.}
#'   \item{\code{\link{fci_make_pspace_precond}}}{Returns a preconditioner function f(r, e, x0) for the Davidson solver of FCI that uses...}
#'   \item{\code{\link{fci_reorder_rdm}}}{Converts the 2-particle density matrix from the intermediate ordering of the FCI...}
#'   \item{\code{\link{fci_solver}}}{Returns an FCI solver object chosen by symmetry and spin.}
#'   \item{\code{\link{fci_spin_square}}}{General spin square operator.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("fci.addons")}: \code{addons}, \code{cistring}, \code{direct_nosym}, \code{direct_spin0}, \code{direct_spin0_symm}, \code{direct_spin1}, \code{direct_spin1_symm}, \code{direct_uhf}, \code{fci_dhf_slow}, \code{rdm}, \code{select_ci}, \code{selected_ci}, \code{selected_ci_spin0}, \code{selected_ci_spin0_symm}, \code{selected_ci_symm}, \code{spin_op}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.fci
#' @noMd
NULL

#' Attach the alpha and beta strings to selected CI coefficients (\code{pyscf.fci.as_SCIvector})
#'
#' Attach the alpha and beta strings to selected CI coefficients. R interface to the Python object \code{pyscf.fci.as_SCIvector}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.as_SCIvector} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param civec 2D array. Coefficients, of shape (len(ci_strs[0]), len(ci_strs[1])).
#' @param ci_strs tuple of two 1D integer arrays. Alpha and beta occupation strings, as produced by fci$cistring$make_strings.
#' @return An SCIvector view of civec.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.as_SCIvector} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Attach the alpha and beta strings to selected CI coefficients.
#'
#' Args:
#'     civec : 2D array
#'         Coefficients, of shape (len(ci_strs[0]), len(ci_strs[1])).
#'     ci_strs : tuple of two 1D integer arrays
#'         Alpha and beta occupation strings, as produced by
#'         fci$cistring$make_strings.
#'
#' Returns:
#'     An SCIvector view of civec.
#'
#' Examples:
#'
#' > cistring <- pyscf_import("fci.cistring")
#' > numpy <- reticulate::import("numpy")
#' > strs <- list(cistring$make_strings(0:1, 1L), numpy$asarray(list(0L)))
#' > civec <- fci_as_SCIvector(rbind(c(1.0), c(0.0)), strs)
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$as_SCIvector} for direct access to the Python object.
#' @noMd
#' @export
fci_as_SCIvector <- function(civec, ci_strs) {
  .pyscf_call("pyscf.fci", "as_SCIvector", .supplied_args())
}

#' FCI solver (\code{pyscf.fci.FCI})
#'
#' FCI solver R interface to the Python object \code{pyscf.fci.FCI}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.FCI} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol_or_mf}, \code{mo}, \code{singlet} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("fci")$FCI(mol_or_mf, mo, singlet)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol_or_mf A Mole object or an SCF object
#' @param mo Molecular orbital coefficients. PySCF default: \code{NULL}.
#' @param singlet Whether to enable spin symmetry for S=0 RHF-based FCI solver. PySCF default: \code{FALSE}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A FCI object
#' @section Methods:
#' Methods of the returned \code{pyscf.fci.CISolver} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$contract_ss}, \code{$dump_flags}, \code{$eig}, \code{$gen_linkstr}, \code{$kernel}, \code{$make_precond} reconstructed from the PySCF source code and tested to work; of \code{$large_ci}, \code{$transform_ci_for_orbital_rotation} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$absorb_h1e(h1e, eri, norb, nelec, fac = 1L)}}{Modify 2e Hamiltonian to include 1e Hamiltonian contribution}
#'   \item{\code{$contract_1e(f1e, fcivec, norb, nelec, link_index = NULL, ...)}}{Contract the 1-electron Hamiltonian with a FCI vector to get a new FCI vector}
#'   \item{\code{$contract_2e(eri, fcivec, norb, nelec, link_index = NULL, ...)}}{Contract the 4-index tensor eri[pqrs] with a FCI vector}
#'   \item{\code{$contract_ss(fcivec, norb, nelec)}}{Applies the total-spin operator S^2 to an FCI vector for \code{norb} orbitals and \code{nelec} electrons and returns the result as a matrix of the same shape.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eig(op, x0 = NULL, precond = NULL, ...)}}{Diagonalizes a Hamiltonian given as a matrix (all eigenpairs) or as a function (Davidson; then \code{x0}, \code{precond} and \code{nroots} are needed), sets \code{$converged}, and returns a list of eigenvalues and eigenvectors.}
#'   \item{\code{$energy(h1e, eri, fcivec, norb, nelec, link_index = NULL)}}{Compute the FCI electronic energy for given Hamiltonian and FCI vector}
#'   \item{\code{$gen_linkstr(norb, nelec, tril = TRUE, spin = NULL)}}{Returns a list of the alpha and beta string link tables (integer arrays) used by the FCI contraction routines for \code{norb} orbitals and \code{nelec} electrons; \code{tril = TRUE} gives the triangular pair-index form.}
#'   \item{\code{$get_init_guess(norb, nelec, nroots, hdiag)}}{Initial guess is the single Slater determinant}
#'   \item{\code{$kernel(h1e = <array>, eri = <array>, norb = 7L, nelec = c(5L, 5L), ci0 = NULL, ecore = 9.188258417746113, ...)}}{Runs FCI using by default the MO integrals, orbital and electron numbers and nuclear repulsion of the object given to \code{\link{fci_FCI}}, stores \code{$e_tot} and \code{$ci}, and returns a list of the total energy and the CI matrix (alpha x beta strings).}
#'   \item{\code{$large_ci(fcivec, norb, nelec, tol = 0.1, return_strs = TRUE)}}{Search for the largest CI coefficients}
#'   \item{\code{$make_hdiag(h1e, eri, norb, nelec, compress = FALSE)}}{Diagonal Hamiltonian for Davidson preconditioner}
#'   \item{\code{$make_precond(hdiag, pspaceig = NULL, pspaceci = NULL, addr = NULL)}}{Returns a Davidson preconditioner, a function of a vector and an energy that divides the vector by \code{hdiag} minus the energy (shifted by \code{$level_shift}), or uses the P-space Hamiltonian when \code{pspaceig} is given.}
#'   \item{\code{$make_rdm1(fcivec, norb, nelec, link_index = NULL)}}{Spin-traced one-particle density matrix}
#'   \item{\code{$make_rdm12(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 1- and 2-particle density matrices}
#'   \item{\code{$make_rdm123(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 1-, 2-, and 3-particle density matrices}
#'   \item{\code{$make_rdm1234(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 1-, 2-, 3, 4-particle density matrices}
#'   \item{\code{$make_rdm1234s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1-, 2-, 3, 4-particle density matrices}
#'   \item{\code{$make_rdm123s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1-, 2-, and 3-particle density matrices}
#'   \item{\code{$make_rdm12s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1- and 2-particle density matrices}
#'   \item{\code{$make_rdm1s(fcivec, norb, nelec, link_index = NULL)}}{Spin separated 1-particle density matrices}
#'   \item{\code{$make_rdm2(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 2-particle density matrice}
#'   \item{\code{$pspace(h1e, eri, norb, nelec, hdiag = NULL, np = 400L)}}{pspace Hamiltonian to improve Davidson preconditioner}
#'   \item{\code{$spin_square(fcivec, norb, nelec)}}{Spin square for RHF-FCI CI wfn only (obtained from spin-degenerated Hamiltonian)}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$trans_rdm1(cibra, ciket, norb, nelec, link_index = NULL)}}{Spin traced transition 1-particle transition density matrices}
#'   \item{\code{$trans_rdm12(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced transition 1- and 2-particle transition density matrices}
#'   \item{\code{$trans_rdm12s(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1- and 2-particle transition density matrices}
#'   \item{\code{$trans_rdm1s(cibra, ciket, norb, nelec, link_index = NULL)}}{Spin separated transition 1-particle density matrices}
#'   \item{\code{$transform_ci_for_orbital_rotation(fcivec, norb, nelec, u)}}{Transform CI coefficients (dimension conserved) to the representation in new one-particle basis}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{int. Total number of iterations. Default is 100. (Installed default: \code{100}.)}
#'   \item{\code{max_space}}{tuple of int. Davidson iteration space size. Default is 14. (Installed default: \code{12}.)}
#'   \item{\code{conv_tol}}{float. Energy convergence tolerance. Default is 1e-10. (Installed default: \code{1e-10}.)}
#'   \item{\code{level_shift}}{float. Level shift applied in the preconditioner to avoid singularity. Default is 1e-3. (Installed default: \code{0.001}.)}
#'   \item{\code{davidson_only}}{bool. By default, the entire Hamiltonian matrix will be constructed and diagonalized if the system is small (see attribute pspace_size). Setting this parameter to TRUE will enforce the eigenvalue problems being solved by Davidson subspace algorithm.  This flag should be enabled when initial guess is given or particular spin symmetry or point-group symmetry is required because the initial guess or symmetry are completely ignored in the direct diagonalization. (Installed default: \code{FALSE}.)}
#'   \item{\code{pspace_size}}{int. The dimension of Hamiltonian matrix over which Davidson iteration algorithm will be used for the eigenvalue problem.  Default is 400. This is roughly corresponding to a (6e,6o) system. (Installed default: \code{400}.)}
#'   \item{\code{nroots}}{int. Number of states to be solved.  Default is 1, the ground state. (Installed default: \code{1}.)}
#'   \item{\code{spin}}{int or NULL. Spin (2S = nalpha-nbeta) of the system.  If this attribute is NULL, spin will be determined by the argument nelec (number of electrons) of the kernel function. (Installed default: \code{NULL}.)}
#'   \item{\code{wfnsym}}{str or int. Symmetry of wavefunction.  It is used only in direct_spin1_symm and direct_spin0_symm solver. (Installed default: \code{NULL}.)}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{conv_tol_residual}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{eci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{lessio}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nelec}}{(Installed default: \code{NULL}.)}
#'   \item{\code{norb}}{(Installed default: \code{NULL}.)}
#'   \item{\code{orbsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{threads}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.FCI} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' FCI solver
#'
#' Args:
#'     mol_or_mf :
#'         A Mole object or an SCF object
#'
#' Kwargs:
#'     mo :
#'         Molecular orbital coefficients
#'     singlet :
#'         Whether to enable spin symmetry for S=0 RHF-based FCI solver.
#'
#' Returns:
#'     A FCI object
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$FCI} for direct access to the Python object.
#' @noMd
#' @export
fci_FCI <- function(mol_or_mf, mo = NULL, singlet = FALSE, ...) {
  obj <- .pyscf_call("pyscf.fci", "FCI", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' An 2D np array for FCI coefficients (\code{pyscf.fci.FCIvector})
#'
#' An 2D np array for FCI coefficients R interface to the Python object \code{pyscf.fci.FCIvector}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.FCIvector} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{shape}, \code{dtype}, \code{buffer}, \code{offset}, \code{strides}, \code{order} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("fci")$FCIvector(shape, dtype, buffer, offset, strides, order)$set(...)}.
#' Whole numbers given for \code{offset} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param shape Integer vector of the array dimensions, e.g. \code{c(4L, 4L)} for a matrix of FCI coefficients (alpha strings in rows, beta strings in columns). The values must be R integers: a double vector such as \code{c(4, 4)} raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param dtype Character. Element type of the array as a NumPy type name, e.g. \code{"float64"} (real) or \code{"complex128"} (complex; the result arrives in R as a complex matrix). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param buffer Data that fill the array: a numeric (or complex) R \code{array}, e.g. \code{array(c(1, 2, 3, 4))}, which must hold at least \code{prod(shape)} values after \code{offset}; a plain vector such as \code{c(1, 2, 3, 4)} is not accepted (it is passed as a list). With \code{NULL} the array contents are uninitialised (arbitrary). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param offset Integer. Offset in bytes of the first element within \code{buffer}; one \code{"float64"} value takes 8 bytes, so \code{8L} skips the first value. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param strides Integer vector with the step in bytes between neighbouring elements along each dimension, used when reading \code{buffer}; e.g. \code{c(8L, 16L)} reads a 2 x 2 \code{"float64"} array column by column. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param order Character, \code{"C"} (row-major: the last index runs fastest) or \code{"F"} (column-major, as in R): memory layout in which \code{buffer} is read. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.fci.direct_spin1.FCIvector} object.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.FCIvector} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' An 2D np array for FCI coefficients
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$FCIvector} for direct access to the Python object.
#' @noMd
#' @export
fci_FCIvector <- function(shape, dtype = NULL, buffer = NULL, offset = 0L,
                          strides = NULL, order = NULL, ...) {
  obj <- .pyscf_call("pyscf.fci", "FCIvector", .supplied_args(dots = FALSE),
              int_args = c("offset"))
  .pyscf_set(obj, list(...))
}

#' Returns a diagonal preconditioner function for the Davidson solver of FCI (\code{pyscf.fci.make_diag_precond})
#'
#' Returns a diagonal preconditioner function for the Davidson solver of FCI: it divides a residual by \code{hdiag - (e - level_shift)}, where denominator values smaller than 1e-8 in magnitude are replaced by 1e-8. The P-space arguments are accepted for a common interface and are not used. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.fci.make_diag_precond}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.fci.make_diag_precond}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{level_shift} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param hdiag Numeric vector. Diagonal of the FCI Hamiltonian over all determinants (as from the solver method \code{$make_hdiag()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param pspaceig Not used by this function; accepted so that it has the same arguments as \code{\link{fci_make_pspace_precond}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param pspaceci Not used by this function; accepted so that it has the same arguments as \code{\link{fci_make_pspace_precond}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param addr Not used by this function; accepted so that it has the same arguments as \code{\link{fci_make_pspace_precond}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param level_shift Numeric (Hartree). Shift subtracted from the current eigenvalue estimate in the denominator \code{hdiag - (e - level_shift)}; it keeps the preconditioned vectors linearly independent when the Hamiltonian is nearly diagonal. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$make_diag_precond} for direct access to the Python object.
#' @noMd
#' @export
fci_make_diag_precond <- function(hdiag, pspaceig, pspaceci, addr,
                                  level_shift = 0L) {
  .pyscf_call("pyscf.fci", "make_diag_precond", .supplied_args(),
              int_args = c("level_shift"))
}

#' Returns a preconditioner function f(r, e, x0) for the Davidson solver of FCI that uses... (\code{pyscf.fci.make_pspace_precond})
#'
#' Returns a preconditioner function \code{f(r, e, x0)} for the Davidson solver of FCI that uses an Olsen-type correction: it returns \code{(r - e1 * x0) / (hdiag - (e - level_shift))}, where \code{e1} is the ratio of \code{x0 . M^-1 r} to \code{x0 . M^-1 x0}, and \code{M^-1} applies the inverse of \code{H0 - (e - level_shift)} exactly within the P-space of selected determinants (from its eigenvalues and eigenvectors) and the inverse diagonal elsewhere. Inverse-diagonal values larger than 1e8 in magnitude are set to 1e8. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.fci.make_pspace_precond}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.fci.make_pspace_precond}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{level_shift} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param hdiag Numeric vector. Diagonal of the FCI Hamiltonian over all determinants (as from the solver method \code{$make_hdiag()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param pspaceig Numeric vector. Eigenvalues of the P-space Hamiltonian (the matrix returned by the solver method \code{$pspace()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param pspaceci Matrix. Eigenvectors (columns) of the P-space Hamiltonian, in the order of \code{pspaceig}. [Reconstructed based on pyscf source code, tested to work.]
#' @param addr Integer vector. 0-based addresses of the P-space determinants in the FCI vector, as returned by \code{$pspace()}. [Reconstructed based on pyscf source code, tested to work.]
#' @param level_shift Numeric (Hartree). Shift subtracted from the current eigenvalue estimate \code{e}: the preconditioner uses \code{H0 - (e - level_shift)} in the P-space and \code{hdiag - (e - level_shift)} elsewhere. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$make_pspace_precond} for direct access to the Python object.
#' @noMd
#' @export
fci_make_pspace_precond <- function(hdiag, pspaceig, pspaceci, addr,
                                    level_shift = 0L) {
  .pyscf_call("pyscf.fci", "make_pspace_precond", .supplied_args(),
              int_args = c("level_shift"))
}

#' Converts the 2-particle density matrix from the intermediate ordering of the FCI... (\code{pyscf.fci.reorder_rdm})
#'
#' Converts the 2-particle density matrix from the intermediate ordering of the FCI density-matrix kernels to the standard 2-RDM: the transposed 1-RDM element \code{[s,p]} is subtracted from the elements \code{[p,k,k,s]}, and the result is averaged over particle exchange. Returns a list of \code{rdm1} (unchanged) and the reordered \code{rdm2}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.fci.reorder_rdm}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.fci.reorder_rdm}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param rdm1 Matrix (norb x norb). One-particle density matrix. [Reconstructed based on pyscf source code, tested to work.]
#' @param rdm2 Array (norb x norb x norb x norb). Two-particle density matrix in the non-reordered form (as produced by the FCI \code{make_rdm12} methods with \code{reorder = FALSE}). [Reconstructed based on pyscf source code, tested to work.]
#' @param inplace Logical. If \code{FALSE}, a copy of \code{rdm2} is reordered and the input is left unchanged. If \code{TRUE}, a numpy array given as \code{rdm2} is overwritten with intermediate values (it does not equal the returned \code{rdm2}); an R array is always converted to a new numpy array, so an R object is never changed. The returned value is the same in both cases. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$reorder_rdm} for direct access to the Python object.
#' @noMd
#' @export
fci_reorder_rdm <- function(rdm1, rdm2, inplace = FALSE) {
  .pyscf_call("pyscf.fci", "reorder_rdm", .supplied_args())
}

#' An 2D np array for selected CI coefficients (\code{pyscf.fci.SCIvector})
#'
#' An 2D np array for selected CI coefficients R interface to the Python object \code{pyscf.fci.SCIvector}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.SCIvector} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{shape}, \code{dtype}, \code{buffer}, \code{offset}, \code{strides}, \code{order} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("fci")$SCIvector(shape, dtype, buffer, offset, strides, order)$set(...)}.
#' Whole numbers given for \code{offset} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param shape Integer vector of the array dimensions, e.g. \code{c(4L, 4L)} for a matrix of selected-CI coefficients (alpha strings in rows, beta strings in columns). The values must be R integers: a double vector such as \code{c(4, 4)} raises an error. [Reconstructed based on pyscf source code, tested to work.]
#' @param dtype Character. Element type of the array as a NumPy type name, e.g. \code{"float64"} (real) or \code{"complex128"} (complex; the result arrives in R as a complex matrix). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param buffer Data that fill the array: a numeric (or complex) R \code{array}, e.g. \code{array(c(1, 2, 3, 4))}, which must hold at least \code{prod(shape)} values after \code{offset}; a plain vector such as \code{c(1, 2, 3, 4)} is not accepted (it is passed as a list). With \code{NULL} the array contents are uninitialised (arbitrary). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param offset Integer. Offset in bytes of the first element within \code{buffer}; one \code{"float64"} value takes 8 bytes, so \code{8L} skips the first value. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{0L}.
#' @param strides Integer vector with the step in bytes between neighbouring elements along each dimension, used when reading \code{buffer}; e.g. \code{c(8L, 16L)} reads a 2 x 2 \code{"float64"} array column by column. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param order Character, \code{"C"} (row-major: the last index runs fastest) or \code{"F"} (column-major, as in R): memory layout in which \code{buffer} is read. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.fci.selected_ci.SCIvector} object.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.SCIvector} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' An 2D np array for selected CI coefficients
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$SCIvector} for direct access to the Python object.
#' @noMd
#' @export
fci_SCIvector <- function(shape, dtype = NULL, buffer = NULL, offset = 0L,
                          strides = NULL, order = NULL, ...) {
  obj <- .pyscf_call("pyscf.fci", "SCIvector", .supplied_args(dots = FALSE),
              int_args = c("offset"))
  .pyscf_set(obj, list(...))
}

#' Full CI solver (\code{pyscf.fci.SelectedCI})
#'
#' Full CI solver R interface to the Python object \code{pyscf.fci.SelectedCI}.
#' The same Python object is also available as \code{SCI} (R: \code{fci_SCI}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.SelectedCI} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("fci")$SelectedCI(mol)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.fci.selected_ci.SelectedCI} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.fci.selected_ci.SelectedCI} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$contract_ss}, \code{$dump_flags}, \code{$eig}, \code{$enlarge_space}, \code{$gen_linkstr}, \code{$kernel}, \code{$kernel_fixed_space}, \code{$large_ci}, \code{$make_hdiag}, \code{$make_precond} reconstructed from the PySCF source code and tested to work; of \code{$transform_ci_for_orbital_rotation} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$absorb_h1e(h1e, eri, norb, nelec, fac = 1L)}}{Modify 2e Hamiltonian to include 1e Hamiltonian contribution}
#'   \item{\code{$contract_1e(f1e, fcivec, norb, nelec, link_index = NULL, ...)}}{Contract the 1-electron Hamiltonian with a FCI vector to get a new FCI vector}
#'   \item{\code{$contract_2e(eri, civec_strs, norb, nelec, link_index = NULL, ...)}}{Contract the 4-index tensor eri[pqrs] with a FCI vector}
#'   \item{\code{$contract_ss(fcivec, norb, nelec)}}{Applies S^2 to a selected-CI vector and returns the resulting matrix; the vector must be a C-ordered SCIvector that carries its determinant strings, so a plain R matrix fails.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$eig(op, x0 = NULL, precond = NULL, ...)}}{Diagonalizes a Hamiltonian given as a matrix (all eigenpairs) or as a function (Davidson; then \code{x0}, \code{precond} and \code{nroots} are needed), sets \code{$converged}, and returns a list of eigenvalues and eigenvectors.}
#'   \item{\code{$energy(h1e, eri, fcivec, norb, nelec, link_index = NULL)}}{Compute the FCI electronic energy for given Hamiltonian and FCI vector}
#'   \item{\code{$enlarge_space(civec_strs, eri, norb, nelec)}}{Adds the determinant strings connected to the current ones by large Hamiltonian elements (\code{$select_cutoff}, \code{$ci_coeff_cutoff}) and returns the CI vector embedded in the enlarged space as a matrix; \code{civec_strs} must carry its strings.}
#'   \item{\code{$gen_linkstr(norb, nelec, tril = TRUE, spin = NULL, ci_strs = NULL)}}{Returns a list of four link tables (alpha creation-annihilation, alpha double-annihilation, and the same for beta) for the selected determinant strings \code{ci_strs} (default \code{$_strs}).}
#'   \item{\code{$get_init_guess(ci_strs, norb, nelec, nroots, hdiag)}}{Initial guess is the single Slater determinant}
#'   \item{\code{$kernel(h1e, eri, norb, nelec, ci0 = NULL, tol = NULL, lindep = NULL, max_cycle = NULL, max_space = NULL, nroots = NULL, davidson_only = NULL, max_memory = NULL, verbose = NULL, ecore = 0L, ...)}}{Runs selected CI, growing the determinant space from the HF determinant until the energy converges; stores the strings in \code{$_strs} and returns a list of the energy (plus \code{ecore}) and the CI matrix.}
#'   \item{\code{$kernel_fixed_space(h1e, eri, norb, nelec, ci_strs, ci0 = NULL, tol = NULL, lindep = NULL, max_cycle = NULL, max_space = NULL, nroots = NULL, davidson_only = NULL, max_memory = NULL, verbose = NULL, ecore = 0L, ...)}}{Diagonalizes the Hamiltonian in the fixed determinant space \code{ci_strs} (list of alpha and beta bit-string integers) and returns a list of the energy (plus \code{ecore}) and the CI matrix (alpha x beta strings).}
#'   \item{\code{$large_ci(civec_strs, norb, nelec, tol = 0.1, return_strs = TRUE)}}{Returns a list of (coefficient, alpha string, beta string) triples for the determinants with absolute coefficient above \code{tol}; strings are binary character strings, or 0-based occupied-orbital vectors if \code{return_strs = FALSE}.}
#'   \item{\code{$make_hdiag(eri, ci_strs, norb, nelec, compress = FALSE)}}{Returns the diagonal Hamiltonian elements (without core energy) for all alpha x beta pairs of the determinant strings \code{ci_strs} as a vector.}
#'   \item{\code{$make_precond(hdiag, pspaceig = NULL, pspaceci = NULL, addr = NULL)}}{Returns a Davidson preconditioner, a function of a vector and an energy that divides the vector by \code{hdiag} minus the energy (shifted by \code{$level_shift}), or uses the P-space Hamiltonian when \code{pspaceig} is given.}
#'   \item{\code{$make_rdm1(civec_strs, norb, nelec, link_index = NULL)}}{Spin-traced 1-particle density matrix}
#'   \item{\code{$make_rdm12(civec_strs, norb, nelec, link_index = NULL, ...)}}{Spin traced 1- and 2-particle density matrices}
#'   \item{\code{$make_rdm123(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 1-, 2-, and 3-particle density matrices}
#'   \item{\code{$make_rdm1234(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced 1-, 2-, 3, 4-particle density matrices}
#'   \item{\code{$make_rdm1234s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1-, 2-, 3, 4-particle density matrices}
#'   \item{\code{$make_rdm123s(fcivec, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1-, 2-, and 3-particle density matrices}
#'   \item{\code{$make_rdm12s(civec_strs, norb, nelec, link_index = NULL, ...)}}{Spin separated 1- and 2-particle density matrices}
#'   \item{\code{$make_rdm1s(civec_strs, norb, nelec, link_index = NULL)}}{Spin separated 1-particle density matrices}
#'   \item{\code{$make_rdm2(civec_strs, norb, nelec, link_index = NULL, ...)}}{Spin-traced two-particle density matrix}
#'   \item{\code{$make_rdm2s(civec_strs, norb, nelec, link_index = NULL, ...)}}{Spin separated 2-particle density matrices}
#'   \item{\code{$pspace(h1e, eri, norb, nelec, hdiag = NULL, np = 400L)}}{pspace Hamiltonian to improve Davidson preconditioner}
#'   \item{\code{$spin_square(civec_strs, norb, nelec)}}{Spin square for RHF-FCI CI wfn only (obtained from spin-degenerated Hamiltonian)}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#'   \item{\code{$trans_rdm1(cibra, ciket, norb, nelec, link_index = NULL)}}{Spin traced transition 1-particle density matrices}
#'   \item{\code{$trans_rdm12(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin traced transition 1- and 2-particle transition density matrices}
#'   \item{\code{$trans_rdm12s(cibra, ciket, norb, nelec, link_index = NULL, reorder = TRUE)}}{Spin separated 1- and 2-particle transition density matrices}
#'   \item{\code{$trans_rdm1s(cibra, ciket, norb, nelec, link_index = NULL)}}{Spin separated transition 1-particle density matrices}
#'   \item{\code{$transform_ci_for_orbital_rotation(fcivec, norb, nelec, u)}}{Transform CI coefficients (dimension conserved) to the representation in new one-particle basis}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_cycle}}{int. Total number of iterations. Default is 100. (Installed default: \code{100}.)}
#'   \item{\code{max_space}}{tuple of int. Davidson iteration space size. Default is 14. (Installed default: \code{12}.)}
#'   \item{\code{conv_tol}}{float. Energy convergence tolerance. Default is 1e-10. (Installed default: \code{1e-09}.)}
#'   \item{\code{level_shift}}{float. Level shift applied in the preconditioner to avoid singularity. Default is 1e-3. (Installed default: \code{0.001}.)}
#'   \item{\code{davidson_only}}{bool. By default, the entire Hamiltonian matrix will be constructed and diagonalized if the system is small (see attribute pspace_size). Setting this parameter to TRUE will enforce the eigenvalue problems being solved by Davidson subspace algorithm.  This flag should be enabled when initial guess is given or particular spin symmetry or point-group symmetry is required because the initial guess or symmetry are completely ignored in the direct diagonalization. (Installed default: \code{FALSE}.)}
#'   \item{\code{pspace_size}}{int. The dimension of Hamiltonian matrix over which Davidson iteration algorithm will be used for the eigenvalue problem.  Default is 400. This is roughly corresponding to a (6e,6o) system. (Installed default: \code{400}.)}
#'   \item{\code{nroots}}{int. Number of states to be solved.  Default is 1, the ground state. (Installed default: \code{1}.)}
#'   \item{\code{spin}}{int or NULL. Spin (2S = nalpha-nbeta) of the system.  If this attribute is NULL, spin will be determined by the argument nelec (number of electrons) of the kernel function. (Installed default: \code{NULL}.)}
#'   \item{\code{wfnsym}}{str or int. Symmetry of wavefunction.  It is used only in direct_spin1_symm and direct_spin0_symm solver. (Installed default: \code{NULL}.)}
#'   \item{\code{ci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{ci_coeff_cutoff}}{(Installed default: \code{0.0005}.)}
#'   \item{\code{conv_tol_residual}}{(Installed default: \code{NULL}.)}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{eci}}{(Installed default: \code{NULL}.)}
#'   \item{\code{lessio}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nelec}}{(Installed default: \code{NULL}.)}
#'   \item{\code{norb}}{(Installed default: \code{NULL}.)}
#'   \item{\code{orbsym}}{(Installed default: \code{NULL}.)}
#'   \item{\code{select_cutoff}}{(Installed default: \code{0.0005}.)}
#'   \item{\code{start_tol}}{(Installed default: \code{0.0003}.)}
#'   \item{\code{threads}}{(Installed default: \code{NULL}.)}
#'   \item{\code{tol_decay_rate}}{(Installed default: \code{0.3}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.SelectedCI} (PySCF 2.15.0), with the Python names and calls in it written in R. The examples are R code using the RPySCF wrappers, shown with R's prompts (\code{>}, \code{+}); the lines after them are the output printed by PySCF.
#' \preformatted{
#' Full CI solver
#'
#' Attributes:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose.
#'     max_cycle : int
#'         Total number of iterations. Default is 100
#'     max_space : tuple of int
#'         Davidson iteration space size. Default is 14.
#'     conv_tol : float
#'         Energy convergence tolerance. Default is 1e-10.
#'     level_shift : float
#'         Level shift applied in the preconditioner to avoid singularity.
#'         Default is 1e-3
#'     davidson_only : bool
#'         By default, the entire Hamiltonian matrix will be constructed and
#'         diagonalized if the system is small (see attribute pspace_size).
#'         Setting this parameter to TRUE will enforce the eigenvalue
#'         problems being solved by Davidson subspace algorithm.  This flag
#'         should be enabled when initial guess is given or particular spin
#'         symmetry or point-group symmetry is required because the initial
#'         guess or symmetry are completely ignored in the direct diagonalization.
#'     pspace_size : int
#'         The dimension of Hamiltonian matrix over which Davidson iteration
#'         algorithm will be used for the eigenvalue problem.  Default is 400.
#'         This is roughly corresponding to a (6e,6o) system.
#'     nroots : int
#'         Number of states to be solved.  Default is 1, the ground state.
#'     spin : int or NULL
#'         Spin (2S = nalpha-nbeta) of the system.  If this attribute is NULL,
#'         spin will be determined by the argument nelec (number of electrons)
#'         of the kernel function.
#'     wfnsym : str or int
#'         Symmetry of wavefunction.  It is used only in direct_spin1_symm
#'         and direct_spin0_symm solver.
#'
#' Saved results
#'
#'     eci : float or a list of float
#'         FCI energy(ies)
#'     ci : nparray
#'         FCI wfn vector(s)
#'     converged : bool (or a list of bool for multiple roots)
#'         Whether davidson iteration is converged
#'
#' Examples:
#'
#' > library(RPySCF)
#' > mol <- gto_M(atom = "Li 0 0 0; Li 0 0 1", basis = "sto-3g")
#' > mf <- scf_RHF(mol)$run()
#' > h1 <- t(mf$mo_coeff) \%*\% mf$get_hcore() \%*\% mf$mo_coeff
#' > eri <- ao2mo_kernel(mol, mf$mo_coeff)
#' > cisolver <- fci_FCI(mol)
#' > res <- cisolver$kernel(h1, eri, dim(h1)[[2]], mol$nelec, ecore = mol$energy_nuc())
#' > e <- res[[1]]
#' > ci <- res[[2]]
#' > print(e)
#' -14.4197890826
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$SelectedCI} for direct access to the Python object.
#' @noMd
#' @export
fci_SelectedCI <- function(mol = NULL, ...) {
  obj <- .pyscf_call("pyscf.fci", "SelectedCI", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname fci_SelectedCI
#' @export
fci_SCI <- function(mol = NULL, ...) {
  obj <- .pyscf_call("pyscf.fci", "SCI", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Returns an FCI solver object chosen by symmetry and spin (\code{pyscf.fci.solver})
#'
#' Returns an FCI solver object chosen by symmetry and spin: a point-group-symmetry solver (direct_spin1_symm, or direct_spin0_symm for \code{singlet = TRUE}) if symmetry is used, otherwise direct_spin1 (or direct_spin0). If \code{symm} is \code{NULL}, \code{mol$symmetry} decides (see also \code{\link{fci_FCI}}). [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.fci.solver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.fci.solver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param singlet Logical. If \code{TRUE}, return the spin-0 (singlet) solver, direct_spin0 or direct_spin0_symm; otherwise the general direct_spin1 or direct_spin1_symm solver. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{FALSE}.
#' @param symm Logical. Whether to return a point-group-symmetry solver (direct_spin1_symm or direct_spin0_symm). \code{NULL} takes \code{mol$symmetry} when \code{mol} is given; with neither, a solver without symmetry is returned. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$solver} for direct access to the Python object.
#' @noMd
#' @export
fci_solver <- function(mol = NULL, singlet = FALSE, symm = NULL) {
  .pyscf_call("pyscf.fci", "solver", .supplied_args())
}

#' General spin square operator (\code{pyscf.fci.spin_square})
#'
#' General spin square operator. R interface to the Python object \code{pyscf.fci.spin_square}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.fci.spin_square} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{ovlp} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param fcivec CI coefficient matrix of the wavefunction (alpha strings in rows, beta strings in columns), e.g. the CI vector from an FCI solver or \code{mc$ci} of a CASCI/CASSCF object. Returns a list: the expectation value of S^2 and the multiplicity 2S + 1. [Reconstructed based on pyscf source code, tested to work.]
#' @param norb Integer. Number of (active) orbitals spanned by \code{fcivec}. [Reconstructed based on pyscf source code, tested to work.]
#' @param nelec Number of electrons in the orbitals of \code{fcivec}: one integer (split into alpha and beta electrons, with the extra electron alpha for an odd number) or an integer vector \code{c(nalpha, nbeta)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param mo_coeff Orbital coefficients of the alpha and beta orbitals of \code{fcivec} (AOs in rows, the \code{norb} orbitals in columns): a list of two matrices (alpha, beta) or one matrix for both. Only their overlaps enter (computed with \code{ovlp}), which matters when alpha and beta orbitals differ (UHF-based CI). \code{NULL} means orthonormal, identical alpha and beta orbitals. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ovlp AO overlap matrix used to compute the overlaps of the orbitals in \code{mo_coeff} (e.g. \code{mol$intor_symmetric("int1e_ovlp")}); a number instead of a matrix means the AO basis is treated as orthonormal (overlaps \code{t(Ca) \%*\% Cb}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{1L}.
#' @param fcisolver FCI solver object (e.g. from \code{\link{fci_solver}}) whose \code{make_rdm12s} method gives the 1- and 2-particle density matrices of \code{fcivec}; \code{NULL} uses the general (spin-unrestricted) FCI code. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.fci.spin_square} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' General spin square operator.
#'
#' ... math::
#'
#'     <CI|S_+*S_-|CI> &= n_\\alpha + \\delta_\{ik\}\\delta_\{jl\}Gamma_\{i\\alpha k\\beta ,j\\beta l\\alpha \} \\\\
#'     <CI|S_-*S_+|CI> &= n_\\beta + \\delta_\{ik\}\\delta_\{jl\}Gamma_\{i\\beta k\\alpha ,j\\alpha l\\beta \} \\\\
#'     <CI|S_z*S_z|CI> &= \\delta_\{ik\}\\delta_\{jl\}(Gamma_\{i\\alpha k\\alpha ,j\\alpha l\\alpha \}
#'                      - Gamma_\{i\\alpha k\\alpha ,j\\beta l\\beta \}
#'                      - Gamma_\{i\\beta k\\beta ,j\\alpha l\\alpha\}
#'                      + Gamma_\{i\\beta k\\beta ,j\\beta l\\beta\})
#'                      + (n_\\alpha+n_\\beta)/4
#'
#' Given the overlap between non-degenerate alpha and beta orbitals, this
#' function can compute the expectation value spin square operator for
#' UHF-FCI wavefunction
#' }
#' @seealso \code{\link{pyscf.fci}} for an overview of all \code{fci} wrappers; \code{pyscf_import("fci")$spin_square} for direct access to the Python object.
#' @noMd
#' @export
fci_spin_square <- function(fcivec, norb, nelec, mo_coeff = NULL, ovlp = 1L,
                            fcisolver = NULL) {
  .pyscf_call("pyscf.fci", "spin_square", .supplied_args(),
              int_args = c("ovlp"))
}
