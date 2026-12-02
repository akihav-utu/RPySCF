# Auxiliary second-order Green's function perturbation theory (AGF2)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module agf2: Auxiliary second-order Green's function perturbation theory (AGF2)
#'
#' The Python module \code{pyscf.agf2} itself is loaded with \code{pyscf_import("agf2")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.agf2} has an R wrapper named \code{agf2_<Python name>} (6 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{agf2_AGF2}}, \code{\link{agf2_AuxiliarySpace}} and \code{\link{agf2_GreensFunction}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{agf2_AGF2}}}{Restricted AGF2 with canonical HF reference.}
#'   \item{\code{\link{agf2_AuxiliarySpace}}}{Simple container to hold the energies, couplings and chemical potential associated...}
#'   \item{\code{\link{agf2_GreensFunction}}}{Defines a Green's function represented as a AuxiliarySpace object.}
#'   \item{\code{\link{agf2_RAGF2}}}{Restricted AGF2 with canonical HF reference.}
#'   \item{\code{\link{agf2_SelfEnergy}}}{Defines a self-energy represented as a AuxiliarySpace object.}
#'   \item{\code{\link{agf2_UAGF2}}}{Unrestricted AGF2 with canonical HF reference.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("agf2.aux")}: \code{aux}, \code{aux_space}, \code{chempot}, \code{chkfile}, \code{dfragf2}, \code{dfuagf2}, \code{mpi_helper}, \code{ragf2}, \code{ragf2_slow}, \code{uagf2}, \code{uagf2_slow}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.agf2
#' @noMd
NULL

#' Restricted AGF2 with canonical HF reference (\code{pyscf.agf2.AGF2})
#'
#' Restricted AGF2 with canonical HF reference R interface to the Python object \code{pyscf.agf2.AGF2}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.AGF2} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{nmom}, \code{frozen}, \code{mo_energy}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$AGF2(mf, nmom, frozen, mo_energy, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param nmom Two-element list \code{list(n_gf, n_se)}: the numbers of moments of the Green's function and of the self-energy conserved when the auxiliary space is compressed (integers; \code{NULL} means no compression at that step). \code{list(NULL, 0L)}, or any value with second element 0 and first element not 0, gives the standard AGF2 method. Other values use a slower general implementation with different results, and cannot be combined with a density-fitted \code{mf} (error). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list(NULL, 0L)}.
#' @param frozen Orbitals excluded from the self-energy: \code{NULL} or 0 for none, an integer n for the first n orbitals, or an integer vector or list of 0-based orbital indices (a single integer is read as a count, so give one index as \code{list(0L)}). For a UHF or ROHF \code{mf} the indices apply to alpha and beta orbitals alike, or a list of two index lists sets them separately. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy Orbital energies (Hartree) used instead of \code{mf$mo_energy}: a 1-d array for an RHF \code{mf}, a 2-row matrix like \code{mf$mo_energy} of \code{\link{scf_UHF}} for a UHF \code{mf}. They are the poles of the initial (Hartree-Fock) Green's function and enter the initial MP2 energy \code{e_init}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_coeff Orbital coefficients used instead of \code{mf$mo_coeff}: a matrix (AOs in rows) for an RHF \code{mf}, a list of two matrices or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}} for a UHF \code{mf}. The two-electron integrals and the initial Fock matrix are transformed into these orbitals; they set the starting point and the initial MP2 energy \code{e_init}, but the converged AGF2 energy does not change when the orbitals are rotated, because the Fock matrix is rebuilt self-consistently. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Occupation numbers used instead of \code{mf$mo_occ}: a 1-d array for an RHF \code{mf} (e.g. \code{c(2, 2, 0)}), a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}} for a UHF \code{mf}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it gives the density of the initial Fock matrix, which the self-consistent iterations then rebuild. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.ragf2.RAGF2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.ragf2.RAGF2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$energy_nuc}, \code{$get_ea}, \code{$get_ip}, \code{$update}, \code{$update_from_chk}, \code{$update_from_chk_} reconstructed from the PySCF source code and tested to work; of \code{$energy_mp2} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Get the electronic repulsion integrals in MO basis}
#'   \item{\code{$build_gf(eri = NULL, gf = NULL, se = NULL)}}{Builds the auxiliaries of the Green's function by solving the Dyson equation}
#'   \item{\code{$build_se(eri = NULL, gf = NULL, os_factor = NULL, ss_factor = NULL, se_prev = NULL)}}{Builds the auxiliaries of the self-energy}
#'   \item{\code{$build_se_part(eri, gf_occ, gf_vir, os_factor = 1.0, ss_factor = 1.0)}}{Builds either the auxiliaries of the occupied self-energy, or virtual if \code{gf_occ} and \code{gf_vir} are swapped}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(chkfile = NULL, key = "agf2", gf = NULL, se = NULL, frozen = NULL, nmom = NULL, mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the Green's function, the self-energy and the orbital data under the key \code{key} (default \code{"agf2"}) in the HDF5 file \code{chkfile} (default: the \code{chkfile} of the object) and returns the object; nothing is written when no file is set.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaagf2(nroots = 5L)}}{Find the (N+1)-electron charged excitations, corresponding to the smallest \code{nroots} poles of the virtual Green's function}
#'   \item{\code{$energy_1body(eri, gf)}}{Calculates the one-body energy according to the RHF form}
#'   \item{\code{$energy_2body(gf, se)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula}
#'   \item{\code{$energy_mp2(mo_energy = NULL, se = NULL)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula for an MP2 self-energy}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fock_loop(eri, gf, se)}}{Self-consistent loop for the density matrix via the HF self- consistent field}
#'   \item{\code{$get_ea(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} electron affinities (virtual pole energies) of the Green's function \code{gf} (e.g. \code{$gf} after \code{$kernel()}) and the list of their coupling vectors over the MOs.}
#'   \item{\code{$get_fock(eri = NULL, gf = NULL, rdm1 = NULL)}}{Computes the physical space Fock matrix in MO basis}
#'   \item{\code{$get_ip(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} ionization potentials (negated occupied pole energies, ascending) of the Green's function \code{gf} (e.g. \code{$gf} after \code{$kernel()}) and the list of their coupling vectors over the MOs.}
#'   \item{\code{$get_jk(eri, rdm1, with_j = TRUE, with_k = TRUE)}}{Get the J/K matrices}
#'   \item{\code{$init_gf(frozen = FALSE)}}{Builds the Hartree-Fock Green's function}
#'   \item{\code{$ipagf2(nroots = 5L)}}{Find the (N-1)-electron charged excitations, corresponding to the largest \code{nroots} poles of the occupied Green's function}
#'   \item{\code{$kernel(eri = NULL, gf = NULL, se = NULL, dump_chk = TRUE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(gf = NULL)}}{Computes the one-body reduced density matrix in MO basis}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$run_diis(se, diis = NULL)}}{Runs the direct inversion of the iterative subspace for the self-energy}
#'   \item{\code{$update(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk_(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level. Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB. Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{conv_tol}}{float. Convergence threshold for AGF2 energy. Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_rdm1}}{float. Convergence threshold for first-order reduced density matrix. Default value is 1e-8. (Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_nelec}}{float. Convergence threshold for the number of electrons. Default value is 1e-6. (Installed default: \code{1e-06}.)}
#'   \item{\code{max_cycle}}{int. Maximum number of AGF2 iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_cycle_outer}}{int. Maximum number of outer Fock loop iterations. Default value is 20. (Installed default: \code{20}.)}
#'   \item{\code{max_cycle_inner}}{int. Maximum number of inner Fock loop iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{weight_tol}}{float. Threshold in spectral weight of auxiliaries to be considered zero. Default 1e-11. (Installed default: \code{1e-11}.)}
#'   \item{\code{diis}}{bool or lib$diis$DIIS. Whether to use DIIS, can also be a lib$diis$DIIS object. Default value is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size. Default value is 8. (Installed default: \code{8}.)}
#'   \item{\code{diis_min_space}}{int. Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{fock_diis_space}}{int. DIIS space size for Fock loop iterations. Default value is 6. (Installed default: \code{6}.)}
#'   \item{\code{fock_diis_min_space}}{int. Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{os_factor}}{float. Opposite-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{ss_factor}}{float. Same-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{damping}}{float. Damping factor for the self-energy. Default value is 0.0. (Installed default: \code{0.0}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the molecule and the AGF2 results (Green's function and self-energy; groups \code{"mol"} and \code{"agf2"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_1b}}{One-body part of the AGF2 total energy (Hartree), so that \code{e_tot = e_1b + e_2b}. It starts as \code{mf$e_tot} and is updated by \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{e_2b}}{(Installed default: \code{0.0}.)}
#'   \item{\code{e_init}}{(Installed default: \code{0.0}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{gf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{se}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.AGF2} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Restricted AGF2 with canonical HF reference
#'
#' Attributes:
#'     verbose : int
#'         Print level. Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB. Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     conv_tol : float
#'         Convergence threshold for AGF2 energy. Default value is 1e-7
#'     conv_tol_rdm1 : float
#'         Convergence threshold for first-order reduced density matrix.
#'         Default value is 1e-8.
#'     conv_tol_nelec : float
#'         Convergence threshold for the number of electrons. Default
#'         value is 1e-6.
#'     max_cycle : int
#'         Maximum number of AGF2 iterations. Default value is 50.
#'     max_cycle_outer : int
#'         Maximum number of outer Fock loop iterations. Default
#'         value is 20.
#'     max_cycle_inner : int
#'         Maximum number of inner Fock loop iterations. Default
#'         value is 50.
#'     weight_tol : float
#'         Threshold in spectral weight of auxiliaries to be considered
#'         zero. Default 1e-11.
#'     diis : bool or lib$diis$DIIS
#'         Whether to use DIIS, can also be a lib$diis$DIIS object. Default
#'         value is TRUE.
#'     diis_space : int
#'         DIIS space size. Default value is 8.
#'     diis_min_space : int
#'         Minimum space of DIIS. Default value is 1.
#'     fock_diis_space : int
#'         DIIS space size for Fock loop iterations. Default value is 6.
#'     fock_diis_min_space : int
#'         Minimum space of DIIS. Default value is 1.
#'     os_factor : float
#'         Opposite-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     ss_factor : float
#'         Same-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     damping : float
#'         Damping factor for the self-energy. Default value is 0.0
#'
#' Saved results
#'
#'     e_corr : float
#'         AGF2 correlation energy
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     e_1b : float
#'         One-body part of e_tot
#'     e_2b : float
#'         Two-body part of e_tot
#'     e_init : float
#'         Initial correlation energy (truncated MP2)
#'     converged : bool
#'         Whether convergence was successful
#'     se : SelfEnergy
#'         Auxiliaries of the self-energy
#'     gf : GreensFunction
#'         Auxiliaries of the Green's function
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$AGF2} for direct access to the Python object.
#' @noMd
#' @export
agf2_AGF2 <- function(mf, nmom = NULL, frozen = NULL, mo_energy = NULL,
                      mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.agf2", "AGF2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Simple container to hold the energies, couplings and chemical potential associated... (\code{pyscf.agf2.AuxiliarySpace})
#'
#' Simple container to hold the energies, couplings and chemical potential associated with an auxiliary space. R interface to the Python object \code{pyscf.agf2.AuxiliarySpace}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.AuxiliarySpace} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{energy}, \code{coupling}, \code{chempot} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$AuxiliarySpace(energy, coupling, chempot)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param energy 1D array. Energies of the poles
#' @param coupling 2D array. Coupling vector of the poles to each physical state
#' @param chempot float. Chemical potential associated with the energies. PySCF default: \code{0.0}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.aux_space.AuxiliarySpace} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.aux_space.AuxiliarySpace} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$compress(...)}}{See subclasses}
#'   \item{\code{$copy()}}{Returns a copy of the current object}
#'   \item{\code{$dot(phys, vec, out = NULL, chempot = 0.0)}}{Returns the dot product of \code{get_array} with a vector}
#'   \item{\code{$eig(phys, out = NULL, chempot = 0.0)}}{Computes the eigenvalues and eigenvectors of the array returned by \code{get_array}}
#'   \item{\code{$get_array(phys, out = NULL, chempot = 0.0)}}{Expresses the auxiliaries as an array, i.e}
#'   \item{\code{$get_occupied()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy less than the chemical potential}
#'   \item{\code{$get_virtual()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy greater than the chemical potential}
#'   \item{\code{$moment(n, squeeze = TRUE)}}{Builds the nth moment of the spectral distribution}
#'   \item{\code{$real_freq_spectrum(...)}}{See subclasses}
#'   \item{\code{$remove_uncoupled(tol)}}{Removes poles with very low spectral weight (uncoupled to the physical space) in-place}
#'   \item{\code{$save(chkfile, key = NULL)}}{Saves the auxiliaries in chkfile}
#'   \item{\code{$sort()}}{Sort in-place via the energies to make slicing easier}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.AuxiliarySpace} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Simple container to hold the energies, couplings and chemical
#'     potential associated with an auxiliary space.
#'
#' Attributes:
#'     energy : 1D array
#'         Energies of the poles
#'     coupling : 2D array
#'         Coupling vector of the poles to each physical state
#'     chempot : float
#'         Chemical potential associated with the energies
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$AuxiliarySpace} for direct access to the Python object.
#' @noMd
#' @export
agf2_AuxiliarySpace <- function(energy, coupling, chempot = 0.0, ...) {
  obj <- .pyscf_call("pyscf.agf2", "AuxiliarySpace", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Defines a Green's function represented as a AuxiliarySpace object (\code{pyscf.agf2.GreensFunction})
#'
#' Defines a Green's function represented as a \code{AuxiliarySpace} object. R interface to the Python object \code{pyscf.agf2.GreensFunction}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.GreensFunction} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{energy}, \code{coupling}, \code{chempot} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$GreensFunction(energy, coupling, chempot)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param energy 1D array. Energies of the poles
#' @param coupling 2D array. Coupling vector of the poles to each physical state
#' @param chempot float. Chemical potential associated with the energies. PySCF default: \code{0.0}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.aux_space.GreensFunction} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.aux_space.GreensFunction} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$compress(...)}}{See subclasses}
#'   \item{\code{$copy()}}{Returns a copy of the current object}
#'   \item{\code{$dot(phys, vec, out = NULL, chempot = 0.0)}}{Returns the dot product of \code{get_array} with a vector}
#'   \item{\code{$eig(phys, out = NULL, chempot = 0.0)}}{Computes the eigenvalues and eigenvectors of the array returned by \code{get_array}}
#'   \item{\code{$get_array(phys, out = NULL, chempot = 0.0)}}{Expresses the auxiliaries as an array, i.e}
#'   \item{\code{$get_occupied()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy less than the chemical potential}
#'   \item{\code{$get_virtual()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy greater than the chemical potential}
#'   \item{\code{$make_rdm1(chempot = NULL, occupancy = 2L)}}{Returns the first-order reduced density matrix associated with the Green's function}
#'   \item{\code{$moment(n, squeeze = TRUE)}}{Builds the nth moment of the spectral distribution}
#'   \item{\code{$real_freq_spectrum(grid, eta = 0.02)}}{Express the auxiliaries as a spectral function on the real frequency axis}
#'   \item{\code{$remove_uncoupled(tol)}}{Removes poles with very low spectral weight (uncoupled to the physical space) in-place}
#'   \item{\code{$save(chkfile, key = NULL)}}{Saves the auxiliaries in chkfile}
#'   \item{\code{$sort()}}{Sort in-place via the energies to make slicing easier}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.GreensFunction} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Defines a Green's function represented as a
#' AuxiliarySpace object.
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$GreensFunction} for direct access to the Python object.
#' @noMd
#' @export
agf2_GreensFunction <- function(energy, coupling, chempot = 0.0, ...) {
  obj <- .pyscf_call("pyscf.agf2", "GreensFunction", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Restricted AGF2 with canonical HF reference (\code{pyscf.agf2.RAGF2})
#'
#' Restricted AGF2 with canonical HF reference R interface to the Python object \code{pyscf.agf2.RAGF2}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.RAGF2} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{nmom}, \code{frozen}, \code{mo_energy}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$RAGF2(mf, nmom, frozen, mo_energy, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param nmom Two-element list \code{list(n_gf, n_se)}: the numbers of moments of the Green's function and of the self-energy conserved when the auxiliary space is compressed (integers; \code{NULL} means no compression at that step). \code{list(NULL, 0L)}, or any value with second element 0 and first element not 0, gives the standard AGF2 method. Other values use a slower general implementation with different results, and cannot be combined with a density-fitted \code{mf} (error). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list(NULL, 0L)}.
#' @param frozen Orbitals excluded from the self-energy: \code{NULL} or 0 for none, an integer n for the first n orbitals, or an integer vector or list of 0-based orbital indices (a single integer is read as a count, so give one index as \code{list(0L)}). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy 1-d array of orbital energies (Hartree) used instead of \code{mf$mo_energy}, e.g. \code{mf$mo_energy + 0.1}. They are the poles of the initial (Hartree-Fock) Green's function and enter the initial MP2 energy \code{e_init}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_coeff Matrix of orbital coefficients (AOs in rows) used instead of \code{mf$mo_coeff}. The two-electron integrals and the initial Fock matrix are transformed into these orbitals; they set the starting point and the initial MP2 energy \code{e_init}, but the converged AGF2 energy does not change when the orbitals are rotated, because the Fock matrix is rebuilt self-consistently. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ 1-d array of occupation numbers (2 or 0) used instead of \code{mf$mo_occ}, e.g. \code{c(2, 2, 0)}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it gives the density of the initial Fock matrix, which the self-consistent iterations then rebuild. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.ragf2.RAGF2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.ragf2.RAGF2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$energy_nuc}, \code{$get_ea}, \code{$get_ip}, \code{$update}, \code{$update_from_chk}, \code{$update_from_chk_} reconstructed from the PySCF source code and tested to work; of \code{$energy_mp2} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Get the electronic repulsion integrals in MO basis}
#'   \item{\code{$build_gf(eri = NULL, gf = NULL, se = NULL)}}{Builds the auxiliaries of the Green's function by solving the Dyson equation}
#'   \item{\code{$build_se(eri = NULL, gf = NULL, os_factor = NULL, ss_factor = NULL, se_prev = NULL)}}{Builds the auxiliaries of the self-energy}
#'   \item{\code{$build_se_part(eri, gf_occ, gf_vir, os_factor = 1.0, ss_factor = 1.0)}}{Builds either the auxiliaries of the occupied self-energy, or virtual if \code{gf_occ} and \code{gf_vir} are swapped}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(chkfile = NULL, key = "agf2", gf = NULL, se = NULL, frozen = NULL, nmom = NULL, mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the Green's function, the self-energy and the orbital data under the key \code{key} (default \code{"agf2"}) in the HDF5 file \code{chkfile} (default: the \code{chkfile} of the object) and returns the object; nothing is written when no file is set.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaagf2(nroots = 5L)}}{Find the (N+1)-electron charged excitations, corresponding to the smallest \code{nroots} poles of the virtual Green's function}
#'   \item{\code{$energy_1body(eri, gf)}}{Calculates the one-body energy according to the RHF form}
#'   \item{\code{$energy_2body(gf, se)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula}
#'   \item{\code{$energy_mp2(mo_energy = NULL, se = NULL)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula for an MP2 self-energy}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fock_loop(eri, gf, se)}}{Self-consistent loop for the density matrix via the HF self- consistent field}
#'   \item{\code{$get_ea(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} electron affinities (virtual pole energies) of the Green's function \code{gf} (e.g. \code{$gf} after \code{$kernel()}) and the list of their coupling vectors over the MOs.}
#'   \item{\code{$get_fock(eri = NULL, gf = NULL, rdm1 = NULL)}}{Computes the physical space Fock matrix in MO basis}
#'   \item{\code{$get_ip(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} ionization potentials (negated occupied pole energies, ascending) of the Green's function \code{gf} (e.g. \code{$gf} after \code{$kernel()}) and the list of their coupling vectors over the MOs.}
#'   \item{\code{$get_jk(eri, rdm1, with_j = TRUE, with_k = TRUE)}}{Get the J/K matrices}
#'   \item{\code{$init_gf(frozen = FALSE)}}{Builds the Hartree-Fock Green's function}
#'   \item{\code{$ipagf2(nroots = 5L)}}{Find the (N-1)-electron charged excitations, corresponding to the largest \code{nroots} poles of the occupied Green's function}
#'   \item{\code{$kernel(eri = NULL, gf = NULL, se = NULL, dump_chk = TRUE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(gf = NULL)}}{Computes the one-body reduced density matrix in MO basis}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$run_diis(se, diis = NULL)}}{Runs the direct inversion of the iterative subspace for the self-energy}
#'   \item{\code{$update(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk_(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level. Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB. Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{conv_tol}}{float. Convergence threshold for AGF2 energy. Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_rdm1}}{float. Convergence threshold for first-order reduced density matrix. Default value is 1e-8. (Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_nelec}}{float. Convergence threshold for the number of electrons. Default value is 1e-6. (Installed default: \code{1e-06}.)}
#'   \item{\code{max_cycle}}{int. Maximum number of AGF2 iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_cycle_outer}}{int. Maximum number of outer Fock loop iterations. Default value is 20. (Installed default: \code{20}.)}
#'   \item{\code{max_cycle_inner}}{int. Maximum number of inner Fock loop iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{weight_tol}}{float. Threshold in spectral weight of auxiliaries to be considered zero. Default 1e-11. (Installed default: \code{1e-11}.)}
#'   \item{\code{diis}}{bool or lib$diis$DIIS. Whether to use DIIS, can also be a lib$diis$DIIS object. Default value is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size. Default value is 8. (Installed default: \code{8}.)}
#'   \item{\code{diis_min_space}}{int. Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{fock_diis_space}}{int. DIIS space size for Fock loop iterations. Default value is 6. (Installed default: \code{6}.)}
#'   \item{\code{fock_diis_min_space}}{int. Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{os_factor}}{float. Opposite-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{ss_factor}}{float. Same-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{damping}}{float. Damping factor for the self-energy. Default value is 0.0. (Installed default: \code{0.0}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the molecule and the AGF2 results (Green's function and self-energy; groups \code{"mol"} and \code{"agf2"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_1b}}{One-body part of the AGF2 total energy (Hartree), so that \code{e_tot = e_1b + e_2b}. It starts as \code{mf$e_tot} and is updated by \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{e_2b}}{(Installed default: \code{0.0}.)}
#'   \item{\code{e_init}}{(Installed default: \code{0.0}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{gf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{se}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.RAGF2} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Restricted AGF2 with canonical HF reference
#'
#' Attributes:
#'     verbose : int
#'         Print level. Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB. Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     conv_tol : float
#'         Convergence threshold for AGF2 energy. Default value is 1e-7
#'     conv_tol_rdm1 : float
#'         Convergence threshold for first-order reduced density matrix.
#'         Default value is 1e-8.
#'     conv_tol_nelec : float
#'         Convergence threshold for the number of electrons. Default
#'         value is 1e-6.
#'     max_cycle : int
#'         Maximum number of AGF2 iterations. Default value is 50.
#'     max_cycle_outer : int
#'         Maximum number of outer Fock loop iterations. Default
#'         value is 20.
#'     max_cycle_inner : int
#'         Maximum number of inner Fock loop iterations. Default
#'         value is 50.
#'     weight_tol : float
#'         Threshold in spectral weight of auxiliaries to be considered
#'         zero. Default 1e-11.
#'     diis : bool or lib$diis$DIIS
#'         Whether to use DIIS, can also be a lib$diis$DIIS object. Default
#'         value is TRUE.
#'     diis_space : int
#'         DIIS space size. Default value is 8.
#'     diis_min_space : int
#'         Minimum space of DIIS. Default value is 1.
#'     fock_diis_space : int
#'         DIIS space size for Fock loop iterations. Default value is 6.
#'     fock_diis_min_space : int
#'         Minimum space of DIIS. Default value is 1.
#'     os_factor : float
#'         Opposite-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     ss_factor : float
#'         Same-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     damping : float
#'         Damping factor for the self-energy. Default value is 0.0
#'
#' Saved results
#'
#'     e_corr : float
#'         AGF2 correlation energy
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     e_1b : float
#'         One-body part of e_tot
#'     e_2b : float
#'         Two-body part of e_tot
#'     e_init : float
#'         Initial correlation energy (truncated MP2)
#'     converged : bool
#'         Whether convergence was successful
#'     se : SelfEnergy
#'         Auxiliaries of the self-energy
#'     gf : GreensFunction
#'         Auxiliaries of the Green's function
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$RAGF2} for direct access to the Python object.
#' @noMd
#' @export
agf2_RAGF2 <- function(mf, nmom = NULL, frozen = NULL, mo_energy = NULL,
                       mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.agf2", "RAGF2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}

#' Defines a self-energy represented as a AuxiliarySpace object (\code{pyscf.agf2.SelfEnergy})
#'
#' Defines a self-energy represented as a \code{AuxiliarySpace} object. R interface to the Python object \code{pyscf.agf2.SelfEnergy}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.SelfEnergy} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{energy}, \code{coupling}, \code{chempot} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$SelfEnergy(energy, coupling, chempot)$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param energy 1D array. Energies of the poles
#' @param coupling 2D array. Coupling vector of the poles to each physical state
#' @param chempot float. Chemical potential associated with the energies. PySCF default: \code{0.0}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.aux_space.SelfEnergy} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.aux_space.SelfEnergy} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' \describe{
#'   \item{\code{$compress(phys = NULL, n = list(NULL, 0L), tol = 1e-12)}}{Compress the auxiliaries via moments of the particle and hole Green's function and self-energy}
#'   \item{\code{$copy()}}{Returns a copy of the current object}
#'   \item{\code{$dot(phys, vec, out = NULL, chempot = 0.0)}}{Returns the dot product of \code{get_array} with a vector}
#'   \item{\code{$eig(phys, out = NULL, chempot = 0.0)}}{Computes the eigenvalues and eigenvectors of the array returned by \code{get_array}}
#'   \item{\code{$get_array(phys, out = NULL, chempot = 0.0)}}{Expresses the auxiliaries as an array, i.e}
#'   \item{\code{$get_greens_function(phys)}}{Returns a \code{GreensFunction} by solving the Dyson equation}
#'   \item{\code{$get_occupied()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy less than the chemical potential}
#'   \item{\code{$get_virtual()}}{Returns a copy of the current AuxiliarySpace object containing only the poles with energy greater than the chemical potential}
#'   \item{\code{$make_rdm1(phys, chempot = NULL, occupancy = 2L)}}{Returns the first-order reduced density matrix associated with the self-energy via the \code{GreensFunction}}
#'   \item{\code{$moment(n, squeeze = TRUE)}}{Builds the nth moment of the spectral distribution}
#'   \item{\code{$real_freq_spectrum(grid, eta = 0.02)}}{See subclasses}
#'   \item{\code{$remove_uncoupled(tol)}}{Removes poles with very low spectral weight (uncoupled to the physical space) in-place}
#'   \item{\code{$save(chkfile, key = NULL)}}{Saves the auxiliaries in chkfile}
#'   \item{\code{$sort()}}{Sort in-place via the energies to make slicing easier}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.SelfEnergy} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Defines a self-energy represented as a AuxiliarySpace
#' object.
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$SelfEnergy} for direct access to the Python object.
#' @noMd
#' @export
agf2_SelfEnergy <- function(energy, coupling, chempot = 0.0, ...) {
  obj <- .pyscf_call("pyscf.agf2", "SelfEnergy", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}

#' Unrestricted AGF2 with canonical HF reference (\code{pyscf.agf2.UAGF2})
#'
#' Unrestricted AGF2 with canonical HF reference R interface to the Python object \code{pyscf.agf2.UAGF2}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.agf2.UAGF2} and of the methods of the returned object (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose], and the method summaries named in the note above the Methods list.
#'
#' Creates the Python object from \code{mf}, \code{nmom}, \code{frozen}, \code{mo_energy}, \code{mo_coeff}, \code{mo_occ} and then sets the attributes given in \code{...}, the same as \code{pyscf_import("agf2")$UAGF2(mf, nmom, frozen, mo_energy, mo_coeff, mo_occ)$set(...)}.
#' Whole numbers given for \code{frozen} are sent as Python \code{int}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mf An SCF object, e.g. from \code{\link{scf_RHF}} (Hartree-Fock) or \code{\link{dft_RKS}} (Kohn-Sham), as the method requires. Correlated methods such as \code{\link{cc_CCSD}} and \code{\link{ci_CISD}} need a Hartree-Fock object (an error for a Kohn-Sham one; convert it with \code{mf$to_hf()}). [Reconstructed based on pyscf source code, tested to work.]
#' @param nmom Two-element list \code{list(n_gf, n_se)}: the numbers of moments of the Green's function and of the self-energy conserved when the auxiliary space is compressed (integers; \code{NULL} means no compression at that step). \code{list(NULL, 0L)}, or any value with second element 0 and first element not 0, gives the standard AGF2 method. Other values use a slower general implementation with different results, and cannot be combined with a density-fitted \code{mf} (error). [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{list(NULL, 0L)}.
#' @param frozen Orbitals excluded from the self-energy: \code{NULL} or 0 for none, an integer n for the first n orbitals, or an integer vector or list of 0-based orbital indices (a single integer is read as a count, so give one index as \code{list(0L)}). The indices apply to alpha and beta orbitals alike; a list of two index lists, e.g. \code{list(list(0L), list())}, sets them separately. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_energy Alpha and beta orbital energies (Hartree) used instead of \code{mf$mo_energy}: a 2-row matrix like \code{mf$mo_energy} of \code{\link{scf_UHF}}. They are the poles of the initial (Hartree-Fock) Green's function and enter the initial MP2 energy \code{e_init}. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_coeff Alpha and beta orbital coefficients used instead of \code{mf$mo_coeff}: a list of two matrices (AOs in rows) or a 3-d array like \code{mf$mo_coeff} of \code{\link{scf_UHF}}. The two-electron integrals and the initial Fock matrix are transformed into these orbitals; they set the starting point and the initial MP2 energy \code{e_init}, but the converged AGF2 energy does not change when the orbitals are rotated, because the Fock matrix is rebuilt self-consistently. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param mo_occ Alpha and beta occupation numbers (1 or 0) used instead of \code{mf$mo_occ}: a 2-row matrix like \code{mf$mo_occ} of \code{\link{scf_UHF}}. The number of positive entries is the number of occupied orbitals (the first columns of \code{mo_coeff}); with \code{mo_coeff} it gives the density of the initial Fock matrix, which the self-consistent iterations then rebuild. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.agf2.uagf2.UAGF2} object.
#' @section Methods:
#' Methods of the returned \code{pyscf.agf2.uagf2.UAGF2} object, called with \code{$} and the Python argument names. Their arguments are converted like those of the wrappers (\code{\link{pyscf_conversion}}):
#' (Methods without a PySCF docstring; summaries of \code{$density_fit}, \code{$dump_chk}, \code{$dump_flags}, \code{$energy_nuc}, \code{$get_ea}, \code{$get_ip}, \code{$update}, \code{$update_from_chk}, \code{$update_from_chk_} reconstructed from the PySCF source code and tested to work; of \code{$energy_mp2} taken from the PySCF help prose of the function the method calls.)
#' \describe{
#'   \item{\code{$ao2mo(mo_coeff = NULL)}}{Get the electronic repulsion integrals in MO basis}
#'   \item{\code{$build_gf(eri = NULL, gf = NULL, se = NULL)}}{Builds the auxiliaries of the Green's functions by solving the Dyson equation for each spin}
#'   \item{\code{$build_se(eri = NULL, gf = NULL, os_factor = NULL, ss_factor = NULL, se_prev = NULL)}}{Builds the auxiliaries of the self-energy}
#'   \item{\code{$build_se_part(eri, gf_occ, gf_vir, os_factor = 1.0, ss_factor = 1.0)}}{Builds either the auxiliaries of the occupied self-energy, or virtual if \code{gf_occ} and \code{gf_vir} are swapped, for a single spin}
#'   \item{\code{$density_fit(auxbasis = NULL, with_df = NULL)}}{Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) built on the same mean-field object, with auxiliary basis \code{auxbasis} or a default one; the original object is not changed.}
#'   \item{\code{$dump_chk(chkfile = NULL, key = "agf2", gf = NULL, se = NULL, frozen = NULL, nmom = NULL, mo_energy = NULL, mo_coeff = NULL, mo_occ = NULL)}}{Saves the Green's function, the self-energy and the orbital data under the key \code{key} (default \code{"agf2"}) in the HDF5 file \code{chkfile} (default: the \code{chkfile} of the object) and returns the object; nothing is written when no file is set.}
#'   \item{\code{$dump_flags(verbose = NULL)}}{Writes the main settings of the object (thresholds, orbital counts, memory limit and similar) to the output log when \code{verbose} is 4 or higher and returns the object.}
#'   \item{\code{$eaagf2(nroots = 5L)}}{Find the (N+1)-electron charged excitations, corresponding to the smallest \code{nroots} poles of the virtual Green's function}
#'   \item{\code{$energy_1body(eri, gf)}}{Calculates the one-body energy according to the UHF form}
#'   \item{\code{$energy_2body(gf, se)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula}
#'   \item{\code{$energy_mp2(mo_energy = NULL, se = NULL)}}{Calculates the two-body energy using analytically integrated Galitskii-Migdal formula for an MP2 self-energy}
#'   \item{\code{$energy_nuc()}}{Returns the nuclear repulsion energy of the molecule in Hartree as a single number.}
#'   \item{\code{$fock_loop(eri, gf, se)}}{Self-consistent loop for the density matrix via the HF self- consistent field}
#'   \item{\code{$get_ea(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} electron affinities of the alpha/beta Green's functions \code{gf} (e.g. \code{$gf} after \code{$kernel()}), their coupling vectors, and their spins (0 alpha, 1 beta).}
#'   \item{\code{$get_fock(eri = NULL, gf = NULL, rdm1 = NULL)}}{Computes the physical space Fock matrix in MO basis}
#'   \item{\code{$get_ip(gf, nroots = 5L)}}{Returns a list of the lowest \code{nroots} ionization potentials (ascending) of the alpha/beta Green's functions \code{gf} (e.g. \code{$gf} after \code{$kernel()}), their coupling vectors, and their spins (0 alpha, 1 beta).}
#'   \item{\code{$get_jk(eri, rdm1, with_j = TRUE, with_k = TRUE)}}{Get the J/K matrices}
#'   \item{\code{$init_gf(frozen = FALSE)}}{Builds the Hartree-Fock Green's function}
#'   \item{\code{$ipagf2(nroots = 5L)}}{Find the (N-1)-electron charged excitations, corresponding to the largest \code{nroots} poles of the occupied Green's function}
#'   \item{\code{$kernel(eri = NULL, gf = NULL, se = NULL, dump_chk = TRUE)}}{Kernel function is the main driver of a method}
#'   \item{\code{$make_rdm1(gf = NULL)}}{Compute the one-body reduced density matrix in MO basis}
#'   \item{\code{$reset(mol = NULL)}}{Clean up intermediates}
#'   \item{\code{$run_diis(se, diis = NULL)}}{Runs the direct inversion of the iterative subspace for the self-energy}
#'   \item{\code{$update(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#'   \item{\code{$update_from_chk_(chkfile = NULL, key = "agf2")}}{Intended to load the AGF2 results saved in \code{chkfile} (default \code{$chkfile}) into the object and return it; in PySCF 2.15.0 it always fails with a TypeError (the checkpoint loader is called with an extra argument).}
#' }
#' @section Attributes:
#' Attributes of the returned object; they can be given in \code{...} or changed later with \code{x$name <- value}. Defaults are those of the installed PySCF.
#' \describe{
#'   \item{\code{verbose}}{int. Print level. Default value equals to \code{Mole$verbose}. (Installed default: \code{0}.)}
#'   \item{\code{max_memory}}{float or int. Allowed memory in MB. Default value equals to \code{Mole$max_memory}. (Installed default: \code{4000}.)}
#'   \item{\code{incore_complete}}{bool. Avoid all I/O. Default is FALSE. (Installed default: \code{FALSE}.)}
#'   \item{\code{conv_tol}}{float. Convergence threshold for AGF2 energy. Default value is 1e-7. (Installed default: \code{1e-07}.)}
#'   \item{\code{conv_tol_rdm1}}{float. Convergence threshold for first-order reduced density matrix. Default value is 1e-8. (Installed default: \code{1e-08}.)}
#'   \item{\code{conv_tol_nelec}}{float. Convergence threshold for the number of electrons. Default value is 1e-6. (Installed default: \code{1e-06}.)}
#'   \item{\code{max_cycle}}{int. Maximum number of AGF2 iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{max_cycle_outer}}{int. Maximum number of outer Fock loop iterations. Default value is 20. (Installed default: \code{20}.)}
#'   \item{\code{max_cycle_inner}}{int. Maximum number of inner Fock loop iterations. Default value is 50. (Installed default: \code{50}.)}
#'   \item{\code{weight_tol}}{float. Threshold in spectral weight of auxiliaries to be considered zero. Default 1e-11. (Installed default: \code{1e-11}.)}
#'   \item{\code{diis}}{bool or lib$diis$DIIS. Whether to use DIIS, can also be a lib$diis$DIIS object. Default value is TRUE. (Installed default: \code{TRUE}.)}
#'   \item{\code{diis_space}}{int. DIIS space size. Default value is 8. (Installed default: \code{8}.)}
#'   \item{\code{diis_min_space}}{int. Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{fock_diis_space}}{int. DIIS space size for Fock loop iterations. Default value is 6. (Installed default: \code{6}.)}
#'   \item{\code{fock_diis_min_space}}{Minimum space of DIIS. Default value is 1. (Installed default: \code{1}.)}
#'   \item{\code{os_factor}}{float. Opposite-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{ss_factor}}{float. Same-spin factor for spin-component-scaled (SCS) calculations. Default 1.0. (Installed default: \code{1.0}.)}
#'   \item{\code{damping}}{float. Damping factor for the self-energy. Default value is 0.0. (Installed default: \code{0.0}.)}
#'   \item{\code{async_io}}{(Installed default: \code{TRUE}.)}
#'   \item{\code{chkfile}}{Name of the HDF5 checkpoint file of this calculation. It starts as the file of the SCF object (\code{mf$chkfile}), so the results go into the same file as the SCF results; \code{NULL} writes nothing. \code{$kernel()} writes the molecule and the AGF2 results (Green's function and self-energy; groups \code{"mol"} and \code{"agf2"}). [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{converged}}{(Installed default: \code{FALSE}.)}
#'   \item{\code{e_1b}}{One-body part of the AGF2 total energy (Hartree), so that \code{e_tot = e_1b + e_2b}. It starts as \code{mf$e_tot} and is updated by \code{$kernel()}. [Reconstructed based on pyscf source code, tested to work.]}
#'   \item{\code{e_2b}}{(Installed default: \code{0.0}.)}
#'   \item{\code{e_init}}{(Installed default: \code{0.0}.)}
#'   \item{\code{frozen}}{(Installed default: \code{NULL}.)}
#'   \item{\code{gf}}{(Installed default: \code{NULL}.)}
#'   \item{\code{se}}{(Installed default: \code{NULL}.)}
#' }
#' @section PySCF documentation:
#' Docstring of \code{pyscf.agf2.UAGF2} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Unrestricted AGF2 with canonical HF reference
#'
#' Attributes:
#'     verbose : int
#'         Print level. Default value equals to Mole$verbose
#'     max_memory : float or int
#'         Allowed memory in MB. Default value equals to Mole$max_memory
#'     incore_complete : bool
#'         Avoid all I/O. Default is FALSE.
#'     conv_tol : float
#'         Convergence threshold for AGF2 energy. Default value is 1e-7
#'     conv_tol_rdm1 : float
#'         Convergence threshold for first-order reduced density matrix.
#'         Default value is 1e-8.
#'     conv_tol_nelec : float
#'         Convergence threshold for the number of electrons. Default
#'         value is 1e-6.
#'     max_cycle : int
#'         Maximum number of AGF2 iterations. Default value is 50.
#'     max_cycle_outer : int
#'         Maximum number of outer Fock loop iterations. Default
#'         value is 20.
#'     max_cycle_inner : int
#'         Maximum number of inner Fock loop iterations. Default
#'         value is 50.
#'     weight_tol : float
#'         Threshold in spectral weight of auxiliaries to be considered
#'         zero. Default 1e-11.
#'     diis : bool or lib$diis$DIIS
#'         Whether to use DIIS, can also be a lib$diis$DIIS object. Default
#'         value is TRUE.
#'     diis_space : int
#'         DIIS space size. Default value is 8.
#'     diis_min_space : int
#'         Minimum space of DIIS. Default value is 1.
#'     fock_diis_space : int
#'         DIIS space size for Fock loop iterations. Default value is 6.
#'     fock_diis_min_space :
#'         Minimum space of DIIS. Default value is 1.
#'     os_factor : float
#'         Opposite-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     ss_factor : float
#'         Same-spin factor for spin-component-scaled (SCS)
#'         calculations. Default 1.0
#'     damping : float
#'         Damping factor for the self-energy. Default value is 0.0
#'
#' Saved results
#'
#'     e_corr : float
#'         AGF2 correlation energy
#'     e_tot : float
#'         Total energy (HF + correlation)
#'     e_1b : float
#'         One-body part of e_tot
#'     e_2b : float
#'         Two-body part of e_tot
#'     e_init : float
#'         Initial correlation energy (truncated MP2)
#'     converged : bool
#'         Whether convergence was successful
#'     se : tuple of SelfEnergy
#'         Auxiliaries of the self-energy for each spin
#'     gf : tuple of GreensFunction
#'         Auxiliaries of the Green's function for each spin
#' }
#' @seealso \code{\link{pyscf.agf2}} for an overview of all \code{agf2} wrappers; \code{pyscf_import("agf2")$UAGF2} for direct access to the Python object.
#' @noMd
#' @export
agf2_UAGF2 <- function(mf, nmom = NULL, frozen = NULL, mo_energy = NULL,
                       mo_coeff = NULL, mo_occ = NULL, ...) {
  obj <- .pyscf_call("pyscf.agf2", "UAGF2", .supplied_args(dots = FALSE),
              int_args = c("frozen"))
  .pyscf_set(obj, list(...))
}
