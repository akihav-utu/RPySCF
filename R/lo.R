# Orbital localization and local orbitals
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module lo: Orbital localization and local orbitals
#'
#' The Python module \code{pyscf.lo} itself is loaded with \code{pyscf_import("lo")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.lo} has an R wrapper named \code{lo_<Python name>} (15 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{lo_Boys}}, \code{\link{lo_EdmistonRuedenberg}} and \code{\link{lo_PipekMezey}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{lo_Boys}}, \code{\link{lo_BF}}}{Base class oflocalization optimizer that maximizes the orbital dipole.}
#'   \item{\code{\link{lo_EdmistonRuedenberg}}, \code{\link{lo_ER}}}{For most methods, there are three stream functions to pipe computing stream:}
#'   \item{\code{\link{lo_PipekMezey}}, \code{\link{lo_PM}}}{The Pipek-Mezey localization optimizer that maximizes the orbital population using...}
#'   \item{\code{\link{lo_PipekMezeyComplex}}, \code{\link{lo_PMComplex}}}{The Pipek-Mezey localization optimizer that maximizes the orbital population using...}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{lo_cholesky_mos}}}{Calculates localized orbitals through a pivoted Cholesky factorization of the density...}
#'   \item{\code{\link{lo_lowdin}}}{new basis is |mu> c^\{lowdin\}_\{mu i\}.}
#'   \item{\code{\link{lo_orth_ao}}}{Orthogonalize AOs.}
#'   \item{\code{\link{lo_schmidt}}}{Gram-Schmidt orthogonalization from an overlap matrix.}
#'   \item{\code{\link{lo_set_atom_conf}}}{Change the default atomic core and valence configuration to the one given by "description".}
#'   \item{\code{\link{lo_vec_lowdin}}}{lowdin orth for the metric t(c)*s*c and get x, then c*x.}
#'   \item{\code{\link{lo_vec_schmidt}}}{schmidt orth for the metric t(c)*s*c and get x, then c*x.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("lo.boys")}: \code{boys}, \code{cholesky}, \code{edmiston}, \code{iao}, \code{ibo}, \code{nao}, \code{orth}, \code{pipek}, \code{stability}, \code{vvo}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.lo
#' @noMd
NULL

#' Base class oflocalization optimizer that maximizes the orbital dipole (\code{pyscf.lo.Boys})
#'
#' Base class oflocalization optimizer that maximizes the orbital dipole R interface to the Python object \code{pyscf.lo.Boys}.
#' The same Python object is also available as \code{BF} (R: \code{lo_BF}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.Boys} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{mo_coeff} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("lo")$Boys(mol, mo_coeff)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo_coeff size (N,N) numpy$array. The orbital space to localize for Boys localization. When initializing the localization optimizer \code{bopt = Boys(mo_coeff)}, Note these orbitals \code{mo_coeff} may or may not be used as initial guess, depending on the attribute \code{.init_guess} . If \code{.init_guess} is set to NULL, the \code{mo_coeff} will be used as initial guess. If \code{.init_guess} is 'atomic', a few atomic orbitals will be constructed inside the space of the input orbitals and the atomic orbitals will be used as initial guess. Note when calling .kernel(orb) method with a set of orbitals as argument, the orbitals will be used as initial guess regardless of the value of the attributes .mo_coeff and .init_guess.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lo.boys.Boys} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lo.boys.Boys} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$cost_function}, \code{$dump_flags}, \code{$extract_rotation}, \code{$gen_g_hop}, \code{$get_grad}, \code{$identity_rotation}, \code{$init_guess_by_atomic}, \code{$init_guess_by_cholesky}, \code{$kernel}, \code{$pack_uniq_var}, \code{$rotate_orb}, \code{$sort_orb}, \code{$stability}, \code{$unpack_uniq_var}, \code{$update_rotation}, \code{$zero_uniq_var} reconstructed from the PySCF source code and tested to work.)
#' \describe{
#'   \item{\code{$cost_function(u = NULL)}}{Returns the Boys cost function, the sum of the orbital spreads <r^2> - <r>^2 (Bohr^2) of the orbitals \code{$rotate_orb(u)}; \code{$kernel()} minimises it.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$extract_rotation(dr, u0 = NULL)}}{Returns the unitary rotation matrix exp(K) for the packed rotation parameters \code{dr} (a numpy array, e.g. \code{reticulate::np_array()}), multiplied onto \code{u0} when given.}
#'   \item{\code{$gen_g_hop(u = NULL)}}{Returns a list of the orbital-rotation gradient (as from \code{$get_grad()}), a function giving the Hessian-vector product (takes a 1-d array such as \code{as.array(x)}) and the Hessian diagonal of the Boys cost function at the rotation \code{u}.}
#'   \item{\code{$get_grad(u = NULL, dip = NULL)}}{Returns the gradient of the Boys cost function with respect to the independent orbital rotations (a vector of length n(n-1)/2 for n orbitals), at the rotation \code{u} (\code{NULL}: none); it is zero after \code{$kernel()}.}
#'   \item{\code{$get_init_guess(key = "atomic")}}{Generate initial guess for localization}
#'   \item{\code{$identity_rotation()}}{Returns the norb x norb identity matrix, the rotation for zero parameters.}
#'   \item{\code{$init_guess_by_atomic()}}{Returns the unitary n x n matrix (n orbitals) that rotates \code{$mo_coeff} towards orbitals resembling the atomic orbitals; used as the starting rotation when \code{init_guess = "atomic"}.}
#'   \item{\code{$init_guess_by_cholesky()}}{Returns the unitary n x n matrix that rotates \code{$mo_coeff} into Cholesky-localized orbitals spanning the same space; used as the starting rotation when \code{init_guess = "cholesky"}.}
#'   \item{\code{$kernel(mo_coeff = NULL, callback = NULL, verbose = NULL)}}{Runs the orbital localization starting from \code{$mo_coeff} (or the argument \code{mo_coeff}), stores the localized orbitals in \code{$mo_coeff} and returns them as a matrix.}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the strictly lower-triangular elements (row by row) of the real part of a square matrix as a numeric vector.}
#'   \item{\code{$rotate_orb(u = NULL)}}{Returns the orbital coefficient matrix \code{$mo_coeff} multiplied by the rotation matrix \code{u}, or \code{$mo_coeff} itself when \code{u} is \code{NULL}.}
#'   \item{\code{$sort_orb(u)}}{Returns \code{$mo_coeff} rotated by \code{u} after reordering the columns of \code{u} so that each rotated orbital stays as close as possible to the corresponding input orbital.}
#'   \item{\code{$stability(verbose = NULL, return_status = FALSE)}}{Checks the internal (second-order) stability of the localized orbitals and returns \code{$mo_coeff} if stable or orbitals rotated along the unstable direction otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the antisymmetric norb x norb matrix whose lower triangle is filled from \code{v} (a numpy array, e.g. \code{reticulate::np_array(v)}); the inverse of \code{$pack_uniq_var()}.}
#'   \item{\code{$update_rotation(u0, u1)}}{Returns the matrix product of the rotations \code{u0} and \code{u1}.}
#'   \item{\code{$zero_uniq_var()}}{Returns a zero vector of length \code{$pdim}, the number of independent rotation parameters.}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level.  Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{conv_tol}}{float. Converge threshold.  Default 1e-6. (Installed default: \code{1e-06}.)}
#'   \item{\code{conv_tol_grad}}{float. Converge threshold for orbital rotation gradients.  Default 1e-3. (Installed default: \code{NULL}.)}
#'   \item{\code{max_cycle}}{int. The max. number of macro iterations. Default 100. (Installed default: \code{100}.)}
#'   \item{\code{max_iters}}{int. The max. number of iterations in each macro iteration. Default 20. (Installed default: \code{20}.)}
#'   \item{\code{max_stepsize}}{float. The step size for orbital rotation.  Small step (0.005 - 0.05) is preferred. Default 0.03. (Installed default: \code{0.05}.)}
#'   \item{\code{init_guess}}{str or NULL. Initial guess for optimization. If set to NULL, orbitals defined by the attribute .mo_coeff will be used as initial guess. If set to 'atomic', atomic orbitals will be used as initial guess. If set to 'cholesky', then cholesky orbitals will be used as the initial guess. Default is 'atomic'. (Installed default: \code{"atomic"}.)}
#'   \item{\code{ah_conv_tol}}{(Installed default: \code{1e-12}.)}
#'   \item{\code{ah_level_shift}}{(Installed default: \code{0}.)}
#'   \item{\code{ah_lindep}}{(Installed default: \code{1e-14}.)}
#'   \item{\code{ah_max_cycle}}{(Installed default: \code{40}.)}
#'   \item{\code{ah_start_cycle}}{(Installed default: \code{1}.)}
#'   \item{\code{ah_start_tol}}{(Installed default: \code{1000000000.0}.)}
#'   \item{\code{ah_trust_region}}{(Installed default: \code{3}.)}
#'   \item{\code{algorithm}}{(Installed default: \code{"ciah"}.)}
#'   \item{\code{kf_interval}}{(Installed default: \code{5}.)}
#'   \item{\code{kf_trust_region}}{(Installed default: \code{5}.)}
#'   \item{\code{maximize}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{norb}}{(Installed default: \code{5}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.Boys} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Base class oflocalization optimizer that maximizes the orbital dipole
#'
#' \\sum_i | <i| r |i> |^2
#'
#' Args:
#'     mol : Mole object
#'
#'     mo_coeff : size (N,N) numpy$array
#'         The orbital space to localize for Boys localization.
#'         When initializing the localization optimizer bopt = Boys(mo_coeff),
#'
#'         Note these orbitals mo_coeff may or may not be used as initial
#'         guess, depending on the attribute .init_guess . If .init_guess
#'         is set to NULL, the mo_coeff will be used as initial guess. If
#'         .init_guess is 'atomic', a few atomic orbitals will be
#'         constructed inside the space of the input orbitals and the atomic
#'         orbitals will be used as initial guess.
#'
#'         Note when calling .kernel(orb) method with a set of orbitals as
#'         argument, the orbitals will be used as initial guess regardless of
#'         the value of the attributes .mo_coeff and .init_guess.
#'
#' Attributes for Boys class:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose.
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory.
#'     conv_tol : float
#'         Converge threshold.  Default 1e-6
#'     conv_tol_grad : float
#'         Converge threshold for orbital rotation gradients.  Default 1e-3
#'     max_cycle : int
#'         The max. number of macro iterations. Default 100
#'     max_iters : int
#'         The max. number of iterations in each macro iteration. Default 20
#'     max_stepsize : float
#'         The step size for orbital rotation.  Small step (0.005 - 0.05) is preferred.
#'         Default 0.03.
#'     init_guess : str or NULL
#'         Initial guess for optimization. If set to NULL, orbitals defined
#'         by the attribute .mo_coeff will be used as initial guess. If set
#'         to 'atomic', atomic orbitals will be used as initial guess. If set
#'         to 'cholesky', then cholesky orbitals will be used as the initial guess.
#'         Default is 'atomic'.
#'
#' Saved results
#'
#'     mo_coeff : ndarray
#'         Localized orbitals
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$Boys} for direct access to the Python object.
#' @noMd
#' @export
lo_Boys <- function(mol, mo_coeff, ...) {
  obj <- .pyscf_call("pyscf.lo", "Boys", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname lo_Boys
#' @export
lo_BF <- function(mol, mo_coeff, ...) {
  obj <- .pyscf_call("pyscf.lo", "BF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Calculates localized orbitals through a pivoted Cholesky factorization of the density... (\code{pyscf.lo.cholesky_mos})
#'
#' Calculates localized orbitals through a pivoted Cholesky factorization of the density matrix. R interface to the Python object \code{pyscf.lo.cholesky_mos}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.cholesky_mos} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mo_coeff block of MO coefficients to be localized
#' @return the localized MOs
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.cholesky_mos} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Calculates localized orbitals through a pivoted Cholesky factorization
#' of the density matrix.
#'
#' Args:
#'     mo_coeff: block of MO coefficients to be localized
#'
#' Returns:
#'     the localized MOs
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$cholesky_mos} for direct access to the Python object.
#' @noMd
#' @export
lo_cholesky_mos <- function(mo_coeff) {
  .pyscf_call("pyscf.lo", "cholesky_mos", .supplied_args())
}

#' For most methods, there are three stream functions to pipe computing stream: (\code{pyscf.lo.EdmistonRuedenberg})
#'
#' For most methods, there are three stream functions to pipe computing stream: R interface to the Python object \code{pyscf.lo.EdmistonRuedenberg}.
#' The same Python object is also available as \code{ER} (R: \code{lo_ER}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.EdmistonRuedenberg} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{mo_coeff} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("lo")$EdmistonRuedenberg(mol, mo_coeff)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows, one column per orbital) spanning the space to localize, e.g. the occupied columns of \code{mf$mo_coeff}. The localized orbitals returned by \code{$kernel()} are orthogonal rotations of these columns, so they span the same space. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lo.edmiston.EdmistonRuedenberg} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lo.edmiston.EdmistonRuedenberg} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$cost_function}, \code{$dump_flags}, \code{$extract_rotation}, \code{$gen_g_hop}, \code{$get_grad}, \code{$identity_rotation}, \code{$init_guess_by_atomic}, \code{$init_guess_by_cholesky}, \code{$kernel}, \code{$pack_uniq_var}, \code{$rotate_orb}, \code{$sort_orb}, \code{$stability}, \code{$unpack_uniq_var}, \code{$update_rotation}, \code{$zero_uniq_var} reconstructed from the PySCF source code and tested to work; of \code{$get_jk} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$cost_function(u = NULL)}}{Returns the Edmiston-Ruedenberg cost function, the sum of the orbital self-repulsion integrals (ii|ii) (Hartree) of the orbitals \code{$rotate_orb(u)}; \code{$kernel()} maximises it.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$extract_rotation(dr, u0 = NULL)}}{Returns the unitary rotation matrix exp(K) for the packed rotation parameters \code{dr} (a numpy array, e.g. \code{reticulate::np_array()}), multiplied onto \code{u0} when given.}
#'   \item{\code{$gen_g_hop(u = NULL)}}{Returns a list of the orbital-rotation gradient (as from \code{$get_grad()}), a function giving the Hessian-vector product (takes a 1-d array such as \code{as.array(x)}) and the Hessian diagonal of the Edmiston-Ruedenberg cost function at the rotation \code{u}.}
#'   \item{\code{$get_grad(u = NULL)}}{Returns the gradient of the Edmiston-Ruedenberg cost function with respect to the independent orbital rotations (a vector of length n(n-1)/2 for n orbitals), at the rotation \code{u} (\code{NULL}: none).}
#'   \item{\code{$get_init_guess(key = "atomic")}}{Generate initial guess for localization}
#'   \item{\code{$get_jk(u = NULL)}}{Compute J, K matrices for all input density matrices}
#'   \item{\code{$identity_rotation()}}{Returns the norb x norb identity matrix, the rotation for zero parameters.}
#'   \item{\code{$init_guess_by_atomic()}}{Returns the unitary n x n matrix (n orbitals) that rotates \code{$mo_coeff} towards orbitals resembling the atomic orbitals; used as the starting rotation when \code{init_guess = "atomic"}.}
#'   \item{\code{$init_guess_by_cholesky()}}{Returns the unitary n x n matrix that rotates \code{$mo_coeff} into Cholesky-localized orbitals spanning the same space; used as the starting rotation when \code{init_guess = "cholesky"}.}
#'   \item{\code{$kernel(mo_coeff = NULL, callback = NULL, verbose = NULL)}}{Runs the orbital localization starting from \code{$mo_coeff} (or the argument \code{mo_coeff}), stores the localized orbitals in \code{$mo_coeff} and returns them as a matrix.}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the strictly lower-triangular elements (row by row) of the real part of a square matrix as a numeric vector.}
#'   \item{\code{$rotate_orb(u = NULL)}}{Returns the orbital coefficient matrix \code{$mo_coeff} multiplied by the rotation matrix \code{u}, or \code{$mo_coeff} itself when \code{u} is \code{NULL}.}
#'   \item{\code{$sort_orb(u)}}{Returns \code{$mo_coeff} rotated by \code{u} after reordering the columns of \code{u} so that each rotated orbital stays as close as possible to the corresponding input orbital.}
#'   \item{\code{$stability(verbose = NULL, return_status = FALSE)}}{Checks the internal (second-order) stability of the localized orbitals and returns \code{$mo_coeff} if stable or orbitals rotated along the unstable direction otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the antisymmetric norb x norb matrix whose lower triangle is filled from \code{v} (a numpy array, e.g. \code{reticulate::np_array(v)}); the inverse of \code{$pack_uniq_var()}.}
#'   \item{\code{$update_rotation(u0, u1)}}{Returns the matrix product of the rotations \code{u0} and \code{u1}.}
#'   \item{\code{$zero_uniq_var()}}{Returns a zero vector of length \code{$pdim}, the number of independent rotation parameters.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.EdmistonRuedenberg} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' For most methods, there are three stream functions to pipe computing stream:
#'
#' 1 .set_ function to update object attributes, eg
#' mf = scf_RHF(mol).set(conv_tol=1e-5) is identical to proceed in two steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5
#'
#' 2 .run function to execute the kernel function (the function arguments
#' are passed to kernel function).  If keyword arguments is given, it will first
#' call .set function to update object attributes then execute the kernel
#' function.  Eg
#' mf = scf_RHF(mol).run(dm_init, conv_tol=1e-5) is identical to three steps
#' mf = scf_RHF(mol); mf$conv_tol=1e-5; mf$kernel(dm_init)
#'
#' 3 .apply function to apply the given function/class to the current object
#' (function arguments and keyword arguments are passed to the given function).
#' Eg
#' mol$apply(scf_RHF)$run()$apply(mcscf_CASSCF, 6L, 4L, frozen = 4L) is identical to
#' mf = scf_RHF(mol); mf$kernel(); mcscf_CASSCF(mf, 6, 4, frozen=4)
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$EdmistonRuedenberg} for direct access to the Python object.
#' @noMd
#' @export
lo_EdmistonRuedenberg <- function(mol, mo_coeff, ...) {
  obj <- .pyscf_call("pyscf.lo", "EdmistonRuedenberg", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname lo_EdmistonRuedenberg
#' @export
lo_ER <- function(mol, mo_coeff, ...) {
  obj <- .pyscf_call("pyscf.lo", "ER", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' new basis is |mu> c^\{lowdin\}_\{mu i\} (\code{pyscf.lo.lowdin})
#'
#' new basis is |mu> c^\{lowdin\}_\{mu i\} R interface to the Python object \code{pyscf.lo.lowdin}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.lowdin} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param s Overlap matrix (symmetric, positive definite), e.g. \code{mol$intor("int1e_ovlp")}. The result is S^(-1/2). [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.lowdin} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' new basis is |mu> c^\{lowdin\}_\{mu i\}
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$lowdin} for direct access to the Python object.
#' @noMd
#' @export
lo_lowdin <- function(s) {
  .pyscf_call("pyscf.lo", "lowdin", .supplied_args())
}

#' Orthogonalize AOs (\code{pyscf.lo.orth_ao})
#'
#' Orthogonalize AOs R interface to the Python object \code{pyscf.lo.orth_ao}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.orth_ao} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf_or_mol A molecule (\code{Mole}, e.g. from \code{\link{gto_M}}) or an SCF object (e.g. from \code{\link{scf_RHF}}), of which \code{$mol} is used. An SCF object (run, with orbitals) is required for \code{method = "nao"}. [Reconstructed based on pyscf source code, tested to work.]
#' @param method str. One of | lowdin : Symmetric orthogonalization | meta-lowdin : Lowdin orth within core, valence, virtual space separately (JCTC, 10, 3784) | NAO. PySCF default: \code{"meta_lowdin"}.
#' @param pre_orth_ao numpy$ndarray or basis str or basis dict. Basis functions may not have AO characters. This variable is the coefficients to restore AO characters for arbitrary basis. If a string of basis name (can be the filename of a basis set) or a dict of basis sets are given, they are interpreted as the reference basis (by default ANO basis) that the projection coefficients are generated based on.  Skip this projection step by setting this variable to NULL. PySCF default: \code{"ANO"}.
#' @param s AO overlap matrix (the metric of the orthogonalization). With \code{NULL} it is computed from the molecule (for a periodic \code{Cell}, at the Gamma point). The columns of the result are orthonormal in this metric. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param adjust_phase boolean. If set TRUE and if real-valued orbitals, the sign of diagonal orb coeff matrix is adjusted to positive. Defaul is TRUE. PySCF default: \code{TRUE}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.orth_ao} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Orthogonalize AOs
#'
#' Kwargs:
#'     method : str
#'         One of
#'         | lowdin : Symmetric orthogonalization
#'         | meta-lowdin : Lowdin orth within core, valence, virtual space separately
#'                         (JCTC, 10, 3784)
#'         | NAO
#'
#'     pre_orth_ao: numpy$ndarray or basis str or basis dict
#'         Basis functions may not have AO characters. This variable is the
#'         coefficients to restore AO characters for arbitrary basis. If a
#'         string of basis name (can be the filename of a basis set) or a
#'         dict of basis sets are given, they are interpreted as the
#'         reference basis (by default ANO basis) that the projection
#'         coefficients are generated based on.  Skip this projection step by
#'         setting this variable to NULL.
#'
#'     adjust_phase : boolean
#'         If set TRUE and if real-valued orbitals, the sign of diagonal orb coeff matrix
#'         is adjusted to positive. Defaul is TRUE.
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$orth_ao} for direct access to the Python object.
#' @noMd
#' @export
lo_orth_ao <- function(mf_or_mol, method = "meta_lowdin", pre_orth_ao = "ANO",
                       s = NULL, adjust_phase = TRUE) {
  .pyscf_call("pyscf.lo", "orth_ao", .supplied_args())
}

#' The Pipek-Mezey localization optimizer that maximizes the orbital population using... (\code{pyscf.lo.PipekMezey})
#'
#' The Pipek-Mezey localization optimizer that maximizes the orbital population using real-valued orthogonal rotation. R interface to the Python object \code{pyscf.lo.PipekMezey}.
#' The same Python object is also available as \code{PM} (R: \code{lo_PM}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.PipekMezey} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{mo_coeff}, \code{pop_method}, \code{kpt} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("lo")$PipekMezey(mol, mo_coeff, pop_method, kpt)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo_coeff size (N,N) numpy$array. The orbital space to localize for PM localization. When initializing the localization optimizer \code{bopt = PM(mo_coeff)}, Note these orbitals \code{mo_coeff} may or may not be used as initial guess, depending on the attribute \code{.init_guess} . If \code{.init_guess} is set to NULL, the \code{mo_coeff} will be used as initial guess. If \code{.init_guess} is 'atomic', a few atomic orbitals will be constructed inside the space of the input orbitals and the atomic orbitals will be used as initial guess. Note when calling .kernel(orb) method with a set of orbitals as argument, the orbitals will be used as initial guess regardless of the value of the attributes .mo_coeff and .init_guess.
#' @param pop_method str. How the orbital population is calculated, see JCTC 10, 642 (2014) for discussion. Options are: - 'meta-lowdin' (default) as defined in JCTC 10, 3784 (2014) - 'mulliken' original Pipek-Mezey scheme, JCP 90, 4916 (1989) - 'lowdin' Lowdin charges, JCTC 10, 642 (2014) - 'iao' or 'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin) orthogonalization, JCTC 9, 4384 (2013) - 'iao-biorth' biorthogonalized IAOs, JPCA 128, 8570 (2024) - 'becke' Becke charges, JCTC 10, 642 (2014) The IAO and Becke charges do not depend explicitly on the basis set, and have a complete basis set limit [JCTC 10, 642 (2014)]. PySCF default: \code{NULL}.
#' @param kpt For a periodic \code{Cell} (from \code{\link{pbc_M}}): the k-point (numeric vector of 3 Cartesian components, in 1/Bohr) at which the AO overlap matrix for the atomic populations is computed. For a molecule (\code{Mole}) it is ignored. A k-point other than Gamma gives a complex overlap matrix, which needs complex orbitals and \code{\link{lo_PMComplex}}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lo.pipek.PipekMezey} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lo.pipek.PipekMezey} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$atomic_pops}, \code{$cost_function}, \code{$dump_flags}, \code{$extract_rotation}, \code{$gen_g_hop}, \code{$get_grad}, \code{$identity_rotation}, \code{$init_guess_by_atomic}, \code{$init_guess_by_cholesky}, \code{$pack_uniq_var}, \code{$rotate_orb}, \code{$sort_orb}, \code{$stability}, \code{$stability_jacobi}, \code{$unpack_uniq_var}, \code{$update_rotation}, \code{$zero_uniq_var} reconstructed from the PySCF source code and tested to work; of \code{$get_proj_data} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$atomic_pops(mol, mo_coeff, method = NULL, kpt = NULL, proj_data = NULL, mode = NULL, verbose = NULL)}}{Returns the atomic population tensor of the orbitals \code{mo_coeff}, an array natm x n x n of matrix elements <i|P_A|j> (with \code{mode = "pop"} only the natm x n diagonal), using \code{$pop_method} unless \code{method} is given.}
#'   \item{\code{$cost_function(u = NULL, mode = "pop")}}{Returns the Pipek-Mezey cost function, the sum over atoms and orbitals of the atomic populations raised to \code{$exponent}, for the orbitals \code{$rotate_orb(u)}; \code{$kernel()} maximises it.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$extract_rotation(dr, u0 = NULL)}}{Returns the unitary rotation matrix exp(K) for the packed rotation parameters \code{dr} (a numpy array, e.g. \code{reticulate::np_array()}), multiplied onto \code{u0} when given.}
#'   \item{\code{$gen_g_hop(u = NULL)}}{Returns a list of the orbital-rotation gradient (as from \code{$get_grad()}), a function giving the Hessian-vector product (takes a 1-d array such as \code{as.array(x)}) and the Hessian diagonal of the Pipek-Mezey cost function at the rotation \code{u}.}
#'   \item{\code{$get_grad(u = NULL, proj = NULL)}}{Returns the gradient of the Pipek-Mezey cost function with respect to the independent orbital rotations (a vector of length n(n-1)/2 for n orbitals), at the rotation \code{u} (\code{NULL}: none).}
#'   \item{\code{$get_init_guess(key = "atomic")}}{Generate initial guess for localization}
#'   \item{\code{$get_proj_data(mol = NULL, mo_coeff = NULL, method = NULL, kpt = NULL, minao = NULL)}}{Precompute data for atomic projectors}
#'   \item{\code{$identity_rotation()}}{Returns the norb x norb identity matrix, the rotation for zero parameters.}
#'   \item{\code{$init_guess_by_atomic()}}{Returns the unitary n x n matrix (n orbitals) that rotates \code{$mo_coeff} towards orbitals resembling the atomic orbitals; used as the starting rotation when \code{init_guess = "atomic"}.}
#'   \item{\code{$init_guess_by_cholesky()}}{Returns the unitary n x n matrix that rotates \code{$mo_coeff} into Cholesky-localized orbitals spanning the same space; used as the starting rotation when \code{init_guess = "cholesky"}.}
#'   \item{\code{$kernel(mo_coeff = NULL, callback = NULL, verbose = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the strictly lower-triangular elements (row by row) of the real part of a square matrix as a numeric vector.}
#'   \item{\code{$rotate_orb(u = NULL)}}{Returns the orbital coefficient matrix \code{$mo_coeff} multiplied by the rotation matrix \code{u}, or \code{$mo_coeff} itself when \code{u} is \code{NULL}.}
#'   \item{\code{$sort_orb(u)}}{Returns \code{$mo_coeff} rotated by \code{u} after reordering the columns of \code{u} so that each rotated orbital stays as close as possible to the corresponding input orbital.}
#'   \item{\code{$stability(verbose = NULL, return_status = FALSE)}}{Checks the internal (second-order) stability of the Pipek-Mezey orbitals and returns \code{$mo_coeff} if stable or orbitals rotated along the unstable direction otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$stability_jacobi(verbose = NULL, return_status = FALSE)}}{Checks the stability of the Pipek-Mezey orbitals against 2 x 2 (Jacobi) rotations of orbital pairs and returns \code{$mo_coeff} if stable or the improved orbitals otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the antisymmetric norb x norb matrix whose lower triangle is filled from \code{v} (a numpy array, e.g. \code{reticulate::np_array(v)}); the inverse of \code{$pack_uniq_var()}.}
#'   \item{\code{$update_rotation(u0, u1)}}{Returns the matrix product of the rotations \code{u0} and \code{u1}.}
#'   \item{\code{$zero_uniq_var()}}{Returns a zero vector of length \code{$pdim}, the number of independent rotation parameters.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.PipekMezey} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The Pipek-Mezey localization optimizer that maximizes the orbital
#' population using real-valued orthogonal rotation.
#'
#' Args:
#'     mol : Mole object
#'
#'     mo_coeff : size (N,N) numpy$array
#'         The orbital space to localize for PM localization.
#'         When initializing the localization optimizer bopt = PM(mo_coeff),
#'
#'         Note these orbitals mo_coeff may or may not be used as initial
#'         guess, depending on the attribute .init_guess . If .init_guess
#'         is set to NULL, the mo_coeff will be used as initial guess. If
#'         .init_guess is 'atomic', a few atomic orbitals will be
#'         constructed inside the space of the input orbitals and the atomic
#'         orbitals will be used as initial guess.
#'
#'         Note when calling .kernel(orb) method with a set of orbitals as
#'         argument, the orbitals will be used as initial guess regardless of
#'         the value of the attributes .mo_coeff and .init_guess.
#'
#' Attributes for PM class:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose.
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory.
#'     conv_tol : float
#'         Converge threshold.  Default 1e-6
#'     conv_tol_grad : float
#'         Converge threshold for orbital rotation gradients.  Default 1e-3
#'     max_cycle : int
#'         The max. number of macro iterations. Default 100
#'     max_iters : int
#'         The max. number of iterations in each macro iteration. Default 20
#'     max_stepsize : float
#'         The step size for orbital rotation.  Small step (0.005 - 0.05) is preferred.
#'         Default 0.03.
#'     init_guess : str or NULL
#'         Initial guess for optimization. If set to NULL, orbitals defined
#'         by the attribute .mo_coeff will be used as initial guess. If set
#'         to 'atomic', atomic orbitals will be used as initial guess.
#'         Default 'atomic'
#'     pop_method : str
#'         How the orbital population is calculated, see JCTC 10, 642
#'         (2014) for discussion. Options are:
#'         - 'meta-lowdin' (default) as defined in JCTC 10, 3784 (2014)
#'         - 'mulliken' original Pipek-Mezey scheme, JCP 90, 4916 (1989)
#'         - 'lowdin' Lowdin charges, JCTC 10, 642 (2014)
#'         - 'iao' or 'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin)
#'           orthogonalization, JCTC 9, 4384 (2013)
#'         - 'iao-biorth' biorthogonalized IAOs, JPCA 128, 8570 (2024)
#'         - 'becke' Becke charges, JCTC 10, 642 (2014)
#'         The IAO and Becke charges do not depend explicitly on the
#'         basis set, and have a complete basis set limit [JCTC 10,
#'         642 (2014)].
#'     exponent : int
#'         The power to define norm. It can be any integer >= 2. Default 2.
#'     algorithm : str
#'         Algorithm for maximizing the PM metric function. Currently support
#'         'ciah' and 'bfgs'. Default 'ciah'.
#'     minao : str or basis
#'         MINAO for constructing IAO. This switch only affects calculations with
#'         pop_method = 'iao'/'ibo'/'iao-biorth'. Default 'minao'.
#'
#' Saved results
#'
#'     mo_coeff : ndarray
#'         Localized orbitals
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$PipekMezey} for direct access to the Python object.
#' @noMd
#' @export
lo_PipekMezey <- function(mol, mo_coeff, pop_method = NULL, kpt = NULL, ...) {
  obj <- .pyscf_call("pyscf.lo", "PipekMezey", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname lo_PipekMezey
#' @export
lo_PM <- function(mol, mo_coeff, pop_method = NULL, kpt = NULL, ...) {
  obj <- .pyscf_call("pyscf.lo", "PM", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' The Pipek-Mezey localization optimizer that maximizes the orbital population using... (\code{pyscf.lo.PipekMezeyComplex})
#'
#' The Pipek-Mezey localization optimizer that maximizes the orbital population using real-valued orthogonal rotation. R interface to the Python object \code{pyscf.lo.PipekMezeyComplex}.
#' The same Python object is also available as \code{PMComplex} (R: \code{lo_PMComplex}).
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.PipekMezeyComplex} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mol}, \code{mo_coeff}, \code{pop_method}, \code{kpt} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("lo")$PipekMezeyComplex(mol, mo_coeff, pop_method, kpt)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param mo_coeff size (N,N) numpy$array. The orbital space to localize for PM localization. When initializing the localization optimizer \code{bopt = PM(mo_coeff)}, Note these orbitals \code{mo_coeff} may or may not be used as initial guess, depending on the attribute \code{.init_guess} . If \code{.init_guess} is set to NULL, the \code{mo_coeff} will be used as initial guess. If \code{.init_guess} is 'atomic', a few atomic orbitals will be constructed inside the space of the input orbitals and the atomic orbitals will be used as initial guess. Note when calling .kernel(orb) method with a set of orbitals as argument, the orbitals will be used as initial guess regardless of the value of the attributes .mo_coeff and .init_guess.
#' @param pop_method str. How the orbital population is calculated, see JCTC 10, 642 (2014) for discussion. Options are: - 'meta-lowdin' (default) as defined in JCTC 10, 3784 (2014) - 'mulliken' original Pipek-Mezey scheme, JCP 90, 4916 (1989) - 'lowdin' Lowdin charges, JCTC 10, 642 (2014) - 'iao' or 'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin) orthogonalization, JCTC 9, 4384 (2013) - 'iao-biorth' biorthogonalized IAOs, JPCA 128, 8570 (2024) - 'becke' Becke charges, JCTC 10, 642 (2014) The IAO and Becke charges do not depend explicitly on the basis set, and have a complete basis set limit [JCTC 10, 642 (2014)]. PySCF default: \code{NULL}.
#' @param kpt For a periodic \code{Cell} (from \code{\link{pbc_M}}): the k-point (numeric vector of 3 Cartesian components, in 1/Bohr) at which the AO overlap matrix for the atomic populations is computed. For a molecule (\code{Mole}) it is ignored. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.lo.pipek.PipekMezeyComplex} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.lo.pipek.PipekMezeyComplex} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$atomic_pops}, \code{$cost_function}, \code{$dump_flags}, \code{$extract_rotation}, \code{$gen_g_hop}, \code{$get_grad}, \code{$identity_rotation}, \code{$init_guess_by_atomic}, \code{$init_guess_by_cholesky}, \code{$pack_uniq_var}, \code{$rotate_orb}, \code{$sort_orb}, \code{$stability}, \code{$stability_jacobi}, \code{$unpack_uniq_var}, \code{$update_rotation}, \code{$zero_uniq_var} reconstructed from the PySCF source code and tested to work; of \code{$get_proj_data} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$atomic_pops(mol, mo_coeff, method = NULL, kpt = NULL, proj_data = NULL, mode = NULL, verbose = NULL)}}{Returns the atomic population tensor of the orbitals \code{mo_coeff}, an array natm x n x n of matrix elements <i|P_A|j> (with \code{mode = "pop"} only the natm x n diagonal), using \code{$pop_method} unless \code{method} is given.}
#'   \item{\code{$cost_function(u = NULL, mode = "pop")}}{Returns the Pipek-Mezey cost function, the sum over atoms and orbitals of the atomic populations raised to \code{$exponent}, for the orbitals \code{$rotate_orb(u)}; \code{$kernel()} maximises it.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts and similar) to the output log when \code{verbose} is 4 or higher; returns \code{NULL}.}
#'   \item{\code{$extract_rotation(dr, u0 = NULL)}}{Returns the unitary rotation matrix exp(K) for the packed rotation parameters \code{dr} (a numpy array, e.g. \code{reticulate::np_array()}), multiplied onto \code{u0} when given.}
#'   \item{\code{$gen_g_hop(u = NULL)}}{Returns a list of the gradient (as from \code{$get_grad()}), a function giving the Hessian-vector product (takes a 1-d array such as \code{as.array(x)}) and the Hessian diagonal of the Pipek-Mezey cost function for complex orbital rotations (real and imaginary parts packed into one vector of length n(n-1)).}
#'   \item{\code{$get_grad(u = NULL, proj = NULL)}}{Returns the gradient of the Pipek-Mezey cost function with respect to complex orbital rotations, real and imaginary parts packed into one real vector of length n(n-1) for n orbitals.}
#'   \item{\code{$get_init_guess(key = "atomic")}}{Generate initial guess for localization}
#'   \item{\code{$get_proj_data(mol = NULL, mo_coeff = NULL, method = NULL, kpt = NULL, minao = NULL)}}{Precompute data for atomic projectors}
#'   \item{\code{$identity_rotation()}}{Returns the norb x norb identity matrix, the rotation for zero parameters.}
#'   \item{\code{$init_guess_by_atomic()}}{Returns the unitary n x n matrix (n orbitals) that rotates \code{$mo_coeff} towards orbitals resembling the atomic orbitals; used as the starting rotation when \code{init_guess = "atomic"}.}
#'   \item{\code{$init_guess_by_cholesky()}}{Returns the unitary n x n matrix that rotates \code{$mo_coeff} into Cholesky-localized orbitals spanning the same space; used as the starting rotation when \code{init_guess = "cholesky"}.}
#'   \item{\code{$kernel(mo_coeff = NULL, callback = NULL, verbose = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$pack_uniq_var(mat)}}{Returns the strictly lower-triangular elements (row by row) of a complex square matrix as one real vector, real parts followed by imaginary parts.}
#'   \item{\code{$rotate_orb(u = NULL)}}{Returns the orbital coefficient matrix \code{$mo_coeff} multiplied by the rotation matrix \code{u}, or \code{$mo_coeff} itself when \code{u} is \code{NULL}.}
#'   \item{\code{$sort_orb(u)}}{Returns \code{$mo_coeff} rotated by \code{u} after reordering the columns of \code{u} so that each rotated orbital stays as close as possible to the corresponding input orbital.}
#'   \item{\code{$stability(verbose = NULL, return_status = FALSE)}}{Checks the internal (second-order) stability of the Pipek-Mezey orbitals and returns \code{$mo_coeff} if stable or orbitals rotated along the unstable direction otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$stability_jacobi(verbose = NULL, return_status = FALSE)}}{Checks the stability of the Pipek-Mezey orbitals against 2 x 2 (Jacobi) rotations of orbital pairs and returns \code{$mo_coeff} if stable or the improved orbitals otherwise; with \code{return_status = TRUE} returns a list of these orbitals and \code{TRUE}/\code{FALSE}.}
#'   \item{\code{$unpack_uniq_var(v)}}{Returns the anti-Hermitian complex norb x norb matrix built from \code{v} (real then imaginary lower-triangle parts, a numpy array of length norb*(norb-1)); the inverse of \code{$pack_uniq_var()}.}
#'   \item{\code{$update_rotation(u0, u1)}}{Returns the matrix product of the rotations \code{u0} and \code{u1}.}
#'   \item{\code{$zero_uniq_var()}}{Returns a zero vector of length \code{$pdim}, the number of independent rotation parameters.}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.PipekMezeyComplex} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' The Pipek-Mezey localization optimizer that maximizes the orbital
#' population using real-valued orthogonal rotation.
#'
#' Args:
#'     mol : Mole object
#'
#'     mo_coeff : size (N,N) numpy$array
#'         The orbital space to localize for PM localization.
#'         When initializing the localization optimizer bopt = PM(mo_coeff),
#'
#'         Note these orbitals mo_coeff may or may not be used as initial
#'         guess, depending on the attribute .init_guess . If .init_guess
#'         is set to NULL, the mo_coeff will be used as initial guess. If
#'         .init_guess is 'atomic', a few atomic orbitals will be
#'         constructed inside the space of the input orbitals and the atomic
#'         orbitals will be used as initial guess.
#'
#'         Note when calling .kernel(orb) method with a set of orbitals as
#'         argument, the orbitals will be used as initial guess regardless of
#'         the value of the attributes .mo_coeff and .init_guess.
#'
#' Attributes for PM class:
#'     verbose : int
#'         Print level.  Default value equals to Mole$verbose.
#'     max_memory : float or int
#'         Allowed memory in MB.  Default value equals to Mole$max_memory.
#'     conv_tol : float
#'         Converge threshold.  Default 1e-6
#'     conv_tol_grad : float
#'         Converge threshold for orbital rotation gradients.  Default 1e-3
#'     max_cycle : int
#'         The max. number of macro iterations. Default 100
#'     max_iters : int
#'         The max. number of iterations in each macro iteration. Default 20
#'     max_stepsize : float
#'         The step size for orbital rotation.  Small step (0.005 - 0.05) is preferred.
#'         Default 0.03.
#'     init_guess : str or NULL
#'         Initial guess for optimization. If set to NULL, orbitals defined
#'         by the attribute .mo_coeff will be used as initial guess. If set
#'         to 'atomic', atomic orbitals will be used as initial guess.
#'         Default 'atomic'
#'     pop_method : str
#'         How the orbital population is calculated, see JCTC 10, 642
#'         (2014) for discussion. Options are:
#'         - 'meta-lowdin' (default) as defined in JCTC 10, 3784 (2014)
#'         - 'mulliken' original Pipek-Mezey scheme, JCP 90, 4916 (1989)
#'         - 'lowdin' Lowdin charges, JCTC 10, 642 (2014)
#'         - 'iao' or 'ibo' intrinsic atomic orbitals with symmetric (i.e., Lowdin)
#'           orthogonalization, JCTC 9, 4384 (2013)
#'         - 'iao-biorth' biorthogonalized IAOs, JPCA 128, 8570 (2024)
#'         - 'becke' Becke charges, JCTC 10, 642 (2014)
#'         The IAO and Becke charges do not depend explicitly on the
#'         basis set, and have a complete basis set limit [JCTC 10,
#'         642 (2014)].
#'     exponent : int
#'         The power to define norm. It can be any integer >= 2. Default 2.
#'     algorithm : str
#'         Algorithm for maximizing the PM metric function. Currently support
#'         'ciah' and 'bfgs'. Default 'ciah'.
#'     minao : str or basis
#'         MINAO for constructing IAO. This switch only affects calculations with
#'         pop_method = 'iao'/'ibo'/'iao-biorth'. Default 'minao'.
#'
#' Saved results
#'
#'     mo_coeff : ndarray
#'         Localized orbitals
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$PipekMezeyComplex} for direct access to the Python object.
#' @noMd
#' @export
lo_PipekMezeyComplex <- function(mol, mo_coeff, pop_method = NULL, kpt = NULL,
                                 ...) {
  obj <- .pyscf_call("pyscf.lo", "PipekMezeyComplex", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' @rdname lo_PipekMezeyComplex
#' @export
lo_PMComplex <- function(mol, mo_coeff, pop_method = NULL, kpt = NULL, ...) {
  obj <- .pyscf_call("pyscf.lo", "PMComplex", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Gram-Schmidt orthogonalization from an overlap matrix (\code{pyscf.lo.schmidt})
#'
#' Gram-Schmidt orthogonalization from an overlap matrix: returns the upper triangular matrix \code{c} (the conjugate transpose of the inverse of the Cholesky factor of \code{s}) for which \code{t(Conj(c)) \%*\% s \%*\% c} is the identity matrix. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.lo.schmidt}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.lo.schmidt}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param s Overlap matrix (symmetric or Hermitian, positive definite), e.g. the AO overlap matrix \code{mol$intor_symmetric("int1e_ovlp")}. [Reconstructed based on pyscf source code, tested to work.]
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$schmidt} for direct access to the Python object.
#' @noMd
#' @export
lo_schmidt <- function(s) {
  .pyscf_call("pyscf.lo", "schmidt", .supplied_args())
}

#' Change the default atomic core and valence configuration to the one given by "description" (\code{pyscf.lo.set_atom_conf})
#'
#' Change the default atomic core and valence configuration to the one given by "description". See data/elements.py for the default configuration. R interface to the Python object \code{pyscf.lo.set_atom_conf}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.set_atom_conf} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param element str or int. Element symbol or nuclear charge
#' @param description str or a list of str. | "double p" : double p shell | "double d" : double d shell | "double f" : double f shell | "polarize" : add one polarized shell | "1s1d"     : keep core unchanged and set 1 s 1 d shells for valence | ("3s2p","1d") : 3 s, 2 p shells for core and 1 d shells for valence
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.set_atom_conf} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Change the default atomic core and valence configuration to the one
#' given by "description".
#' See data/elements.py for the default configuration.
#'
#' Args:
#'     element : str or int
#'         Element symbol or nuclear charge
#'     description : str or a list of str
#'         | "double p" : double p shell
#'         | "double d" : double d shell
#'         | "double f" : double f shell
#'         | "polarize" : add one polarized shell
#'         | "1s1d"     : keep core unchanged and set 1 s 1 d shells for valence
#'         | ("3s2p","1d") : 3 s, 2 p shells for core and 1 d shells for valence
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$set_atom_conf} for direct access to the Python object.
#' @noMd
#' @export
lo_set_atom_conf <- function(element, description) {
  .pyscf_call("pyscf.lo", "set_atom_conf", .supplied_args())
}

#' lowdin orth for the metric t(c)*s*c and get x, then c*x (\code{pyscf.lo.vec_lowdin})
#'
#' lowdin orth for the metric t(c)*s*c and get x, then c*x R interface to the Python object \code{pyscf.lo.vec_lowdin}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.vec_lowdin} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{s} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param c Matrix whose columns are the vectors to orthonormalize. The result is c x with x = (t(c) s c)^(-1/2) (symmetric Lowdin orthogonalization in the metric \code{s}), so its columns are orthonormal in that metric and span the same space as the columns of \code{c}. [Taken from pyscf help prose]
#' @param s Metric (overlap) matrix in which the columns of \code{c} are orthonormalized, e.g. \code{mol$intor("int1e_ovlp")}; the number \code{1} means the identity metric (ordinary orthonormality). [Taken from pyscf help prose]. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.vec_lowdin} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' lowdin orth for the metric t(c)*s*c and get x, then c*x
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$vec_lowdin} for direct access to the Python object.
#' @noMd
#' @export
lo_vec_lowdin <- function(c, s = 1L) {
  .pyscf_call("pyscf.lo", "vec_lowdin", .supplied_args(),
              int_args = c("s"))
}

#' schmidt orth for the metric t(c)*s*c and get x, then c*x (\code{pyscf.lo.vec_schmidt})
#'
#' schmidt orth for the metric t(c)*s*c and get x, then c*x R interface to the Python object \code{pyscf.lo.vec_schmidt}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.lo.vec_schmidt} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{s} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param c Matrix whose columns are orthonormalized in order (Gram-Schmidt orthogonalization in the metric \code{s}): column k of the result is a combination of the first k columns of \code{c}. [Taken from pyscf help prose]
#' @param s Metric (overlap) matrix in which the columns of \code{c} are orthonormalized, e.g. \code{mol$intor("int1e_ovlp")}. If \code{s} is not a matrix (e.g. the number \code{1}), the identity metric is used (QR decomposition of \code{c}, where the signs of the columns may differ). [Taken from pyscf help prose]. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.lo.vec_schmidt} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' schmidt orth for the metric t(c)*s*c and get x, then c*x
#' }
#' @seealso \code{\link{pyscf.lo}} for an overview of all \code{lo} wrappers; \code{pyscf_import("lo")$vec_schmidt} for direct access to the Python object.
#' @noMd
#' @export
lo_vec_schmidt <- function(c, s = 1L) {
  .pyscf_call("pyscf.lo", "vec_schmidt", .supplied_args(),
              int_args = c("s"))
}
