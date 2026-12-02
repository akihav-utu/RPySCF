# Analytical nuclear gradients
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module grad: Analytical nuclear gradients
#'
#' The Python module \code{pyscf.grad} itself is loaded with \code{pyscf_import("grad")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.grad} has an R wrapper named \code{grad_<Python name>} (10 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{grad_DHF}}, \code{\link{grad_GHF}} and \code{\link{grad_GKS}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{grad_DHF}}}{Unrestricted Dirac-Hartree-Fock gradients.}
#'   \item{\code{\link{grad_GHF}}}{Non-relativistic generalized Hartree-Fock gradients.}
#'   \item{\code{\link{grad_GKS}}}{Non-relativistic generalized Kohn-Sham gradients.}
#'   \item{\code{\link{grad_RHF}}}{Non-relativistic restricted Hartree-Fock gradients.}
#'   \item{\code{\link{grad_RKS}}}{Non-relativistic restricted Hartree-Fock gradients.}
#'   \item{\code{\link{grad_ROHF}}}{Non-relativistic restricted open-shell Hartree-Fock gradients.}
#'   \item{\code{\link{grad_ROKS}}}{Non-relativistic ROHF gradients.}
#'   \item{\code{\link{grad_UHF}}}{Non-relativistic unrestricted Hartree-Fock gradients.}
#'   \item{\code{\link{grad_UKS}}}{Non-relativistic unrestricted Hartree-Fock gradients.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{grad_grad_nuc}}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("grad.casci")}: \code{casci}, \code{casscf}, \code{ccsd}, \code{cisd}, \code{dhf}, \code{dispersion}, \code{gcp}, \code{ghf}, \code{gks}, \code{kscasci}, \code{lagrange}, \code{mp2}, \code{rhf}, \code{rks}, \code{rohf}, \code{roks}, \code{sacasscf}, \code{tdrhf}, \code{tdrks}, \code{tduhf}, \code{tduks}, \code{ucasci}, \code{uccsd}, \code{ucisd}, \code{uhf}, \code{uks}, \code{ukscasci}, \code{ump2}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.grad
#' @noMd
NULL

#' Unrestricted Dirac-Hartree-Fock gradients (\code{pyscf.grad.DHF})
#'
#' Unrestricted Dirac-Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.DHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.DHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{scf_method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$DHF(scf_method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param scf_method The Dirac-Hartree-Fock object (e.g. from \code{\link{scf_DHF}}) whose nuclear gradients are computed; it becomes \code{$base} of the gradient object, and if it has not been run yet, \code{$kernel()} runs it first. Only \code{scf_method$with_ssss = TRUE} (the full SSSS level of the small-component integrals) is supported; otherwise an error is raised. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.dhf.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.dhf.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_hcore}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$get_veff}, \code{$grad}, \code{$grad_elec}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Returns the derivative integrals of the four-component core Hamiltonian used for nuclear gradients as a complex 3 x n x n array (x, y, z; n = 2 * \code{mol$nao_2c()}).}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals of the four-component basis used for nuclear gradients as a complex 3 x n x n array (x, y, z; n = 2 * \code{mol$nao_2c()}).}
#'   \item{\code{$get_veff(mol, dm)}}{Returns the nuclear-derivative integrals of the Dirac-Hartree-Fock Coulomb potential for density matrix \code{dm}, a complex 3 x n4c x n4c array (n4c = 2*nao_2c) including the small-component terms set by \code{$level}.}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Computes the electronic part of the Dirac-Hartree-Fock nuclear gradient (without nuclear repulsion) and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol)}}{Returns an R function of a 0-based atom index giving the derivative of the four-component core Hamiltonian with respect to that atom's coordinates, a complex 3 x n4c x n4c array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.DHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unrestricted Dirac-Hartree-Fock gradients
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$DHF} for direct access to the Python object.
#' @noMd
#' @export
grad_DHF <- function(scf_method, ...) {
  obj <- .pyscf_call("pyscf.grad", "DHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic generalized Hartree-Fock gradients (\code{pyscf.grad.GHF})
#'
#' Non-relativistic generalized Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.GHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.GHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$GHF(method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method The GHF object (e.g. from \code{\link{scf_GHF}}) whose nuclear gradients are computed; it becomes \code{$base} of the gradient object. If it has not been run yet, \code{$kernel()} of the gradient object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.ghf.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.ghf.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_veff}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of the GHF potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of GHF/GKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.GHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic generalized Hartree-Fock gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$GHF} for direct access to the Python object.
#' @noMd
#' @export
grad_GHF <- function(method, ...) {
  obj <- .pyscf_call("pyscf.grad", "GHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic generalized Kohn-Sham gradients (\code{pyscf.grad.GKS})
#'
#' Non-relativistic generalized Kohn-Sham gradients R interface to the Python object \code{pyscf.grad.GKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.GKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$GKS(mf)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.gks.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.gks.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of the GKS effective potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of GHF/GKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{grid_response}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nlcgrids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.GKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic generalized Kohn-Sham gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$GKS} for direct access to the Python object.
#' @noMd
#' @export
grad_GKS <- function(mf, ...) {
  obj <- .pyscf_call("pyscf.grad", "GKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Derivatives of nuclear repulsion energy wrt nuclear coordinates (\code{pyscf.grad.grad_nuc})
#'
#' Derivatives of nuclear repulsion energy wrt nuclear coordinates R interface to the Python object \code{pyscf.grad.grad_nuc}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.grad_nuc} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mol A built PySCF \code{Mole} object, see \code{\link{gto_M}}.
#' @param atmlst Integer vector of 0-based atom indices: only the rows of these atoms (in the given order) are returned. With \code{NULL} all atoms are returned. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.grad_nuc} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Derivatives of nuclear repulsion energy wrt nuclear coordinates
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$grad_nuc} for direct access to the Python object.
#' @noMd
#' @export
grad_grad_nuc <- function(mol, atmlst = NULL) {
  .pyscf_call("pyscf.grad", "grad_nuc", .supplied_args())
}

#' Non-relativistic restricted Hartree-Fock gradients (\code{pyscf.grad.RHF})
#'
#' Non-relativistic restricted Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.RHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.RHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$RHF(method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method The RHF object (e.g. from \code{\link{scf_RHF}}) whose nuclear gradients are computed; it becomes \code{$base} of the gradient object. If it has not been run yet, \code{$kernel()} of the gradient object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.rhf.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.rhf.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_veff}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Apply the MM charges in the QM gradients' method}
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{NR Hartree-Fock Coulomb repulsion}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of RHF/RKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.RHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic restricted Hartree-Fock gradients
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$RHF} for direct access to the Python object.
#' @noMd
#' @export
grad_RHF <- function(method, ...) {
  obj <- .pyscf_call("pyscf.grad", "RHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic restricted Hartree-Fock gradients (\code{pyscf.grad.RKS})
#'
#' Non-relativistic restricted Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.RKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.RKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$RKS(mf)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.rks.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.rks.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Apply the MM charges in the QM gradients' method}
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of DFT effective potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of RHF/RKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{grid_response}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nlcgrids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.RKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic restricted Hartree-Fock gradients
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$RKS} for direct access to the Python object.
#' @noMd
#' @export
grad_RKS <- function(mf, ...) {
  obj <- .pyscf_call("pyscf.grad", "RKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic restricted open-shell Hartree-Fock gradients (\code{pyscf.grad.ROHF})
#'
#' Non-relativistic restricted open-shell Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.ROHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.ROHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$ROHF(method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method The ROHF object (e.g. from \code{\link{scf_ROHF}}) whose nuclear gradients are computed; it becomes \code{$base} of the gradient object. If it has not been run yet, \code{$kernel()} of the gradient object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.rohf.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.rohf.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$grad_nuc} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Apply the MM charges in the QM gradients' method}
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol, dm)}}{First order derivative of HF potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of UHF/UKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy, mo_coeff, mo_occ)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.ROHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic restricted open-shell Hartree-Fock gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$ROHF} for direct access to the Python object.
#' @noMd
#' @export
grad_ROHF <- function(method, ...) {
  obj <- .pyscf_call("pyscf.grad", "ROHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic ROHF gradients (\code{pyscf.grad.ROKS})
#'
#' Non-relativistic ROHF gradients R interface to the Python object \code{pyscf.grad.ROKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.ROKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$ROKS(mf)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.roks.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.roks.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$grad_nuc} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$QMMM(atoms_or_coords, charges, radii = NULL, unit = NULL)}}{Apply the MM charges in the QM gradients' method}
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of DFT effective potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of UHF/UKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy, mo_coeff, mo_occ)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{grid_response}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nlcgrids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.ROKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic ROHF gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$ROKS} for direct access to the Python object.
#' @noMd
#' @export
grad_ROKS <- function(mf, ...) {
  obj <- .pyscf_call("pyscf.grad", "ROKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic unrestricted Hartree-Fock gradients (\code{pyscf.grad.UHF})
#'
#' Non-relativistic unrestricted Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.UHF}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.UHF} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{method} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$UHF(method)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param method The UHF object (e.g. from \code{\link{scf_UHF}}) whose nuclear gradients are computed; it becomes \code{$base} of the gradient object. If it has not been run yet, \code{$kernel()} of the gradient object runs the SCF first. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.uhf.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.uhf.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$get_veff}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of HF potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of UHF/UKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.UHF} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic unrestricted Hartree-Fock gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$UHF} for direct access to the Python object.
#' @noMd
#' @export
grad_UHF <- function(method, ...) {
  obj <- .pyscf_call("pyscf.grad", "UHF", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Non-relativistic unrestricted Hartree-Fock gradients (\code{pyscf.grad.UKS})
#'
#' Non-relativistic unrestricted Hartree-Fock gradients R interface to the Python object \code{pyscf.grad.UKS}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.grad.UKS} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("grad")$UKS(mf)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.grad.uks.Gradients} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.grad.uks.Gradients} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$dump_flags}, \code{$get_j}, \code{$get_k}, \code{$get_ovlp}, \code{$grad}, \code{$hcore_generator} reconstructed from the PySCF source code and tested to work; of \code{$get_hcore}, \code{$grad_nuc}, \code{$make_rdm1e} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$as_scanner()}}{Generating a nuclear gradients scanner/solver (for geometry optimizer)}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$extra_force(atom_id, envs)}}{Hook for extra contributions in analytical gradients}
#'   \item{\code{$get_dispersion(disp = NULL, with_3body = NULL, verbose = NULL)}}{gradient of DFTD3/DFTD4 dispersion correction}
#'   \item{\code{$get_gcp(gcp = NULL, verbose = NULL)}}{gradient of the gCP/SRB correction}
#'   \item{\code{$get_hcore(mol = NULL)}}{Part of the nuclear gradients of core Hamiltonian}
#'   \item{\code{$get_j(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative Coulomb matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_jk(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{J = ((-nabla i) j| kl) D_lk K = ((-nabla i) j| kl) D_jk}
#'   \item{\code{$get_k(mol = NULL, dm = NULL, hermi = 0L, omega = NULL)}}{Returns the nuclear-derivative exchange matrices (a 3 x nao x nao array) for density matrix \code{dm}, by default the density of \code{$base}; fails on \code{\link{grad_DHF}} objects in PySCF 2.15.0.}
#'   \item{\code{$get_ovlp(mol = NULL)}}{Returns the overlap derivative integrals used for nuclear gradients, minus \code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).}
#'   \item{\code{$get_veff(mol = NULL, dm = NULL)}}{First order derivative of DFT effective potential matrix (wrt electron coordinates)}
#'   \item{\code{$grad(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Alias of \code{$kernel()}: computes the nuclear gradient, stores it in \code{$de} and returns it as an natm x 3 matrix.}
#'   \item{\code{$grad_elec(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Electronic part of UHF/UKS gradients}
#'   \item{\code{$grad_nuc(mol = NULL, atmlst = NULL)}}{Derivatives of nuclear repulsion energy wrt nuclear coordinates}
#'   \item{\code{$hcore_generator(mol = NULL)}}{Returns an R function of a 0-based atom index giving the derivative of the core Hamiltonian (including ECP or X2C terms) with respect to that atom's coordinates, a 3 x nao x nao array.}
#'   \item{\code{$kernel(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL, atmlst = NULL)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1e(mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Energy weighted density matrix}
#'   \item{\code{$optimizer(solver = "geometric")}}{Geometry optimization solver}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$symmetrize(de, atmlst = NULL)}}{Symmetrize the gradients wrt the point group symmetry of the molecule}
#'   \item{\code{$to_gpu(out = NULL)}}{Convert a method to its corresponding GPU variant, and recursively converts all attributes of a method to cupy objects or gpu4pyscf objects}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{atmlst}}{(Installed default: \code{NULL}.)}
#'   \item{\code{de}}{(Installed default: \code{NULL}.)}
#'   \item{\code{grid_response}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{grids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{max_memory}}{(Installed default: \code{4000}.)}
#'   \item{\code{nlcgrids}}{(Installed default: \code{NULL}.)}
#'   \item{\code{unit}}{(Installed default: \code{"au"}.)}
#'   \item{\code{verbose}}{(Installed default: \code{0}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.grad.UKS} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Non-relativistic unrestricted Hartree-Fock gradients
#'
#' }
#' @seealso \code{\link{pyscf.grad}} for an overview of all \code{grad} wrappers; \code{pyscf_import("grad")$UKS} for direct access to the Python object.
#' @noMd
#' @export
grad_UKS <- function(mf, ...) {
  obj <- .pyscf_call("pyscf.grad", "UKS", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
