# Multiconfiguration pair-density functional theory (MC-PDFT)
# Generated from PySCF 2.15.0 by the RPySCF wrapper generator. Do not edit by hand.

#' The PySCF module mcpdft: Multiconfiguration pair-density functional theory (MC-PDFT)
#'
#' The Python module \code{pyscf.mcpdft} itself is loaded with \code{pyscf_import("mcpdft")}; any of its attributes is then reached with \code{$} and its Python name. 
#'
#' Every public function and class of \code{pyscf.mcpdft} has an R wrapper named \code{mcpdft_<Python name>} (7 for PySCF 2.15.0), each with its own help page, listed below. The wrappers pass only the arguments you supply, send whole numbers as Python \code{int} where PySCF expects one, and send R matrices as C-contiguous NumPy arrays. Python aliases of one object share a help page. Methods of the returned objects are called with \code{$}; they are listed on the help pages of \code{\link{mcpdft_MultiStateMCPDFTSolver}}; their arguments are converted in the same way (\code{\link{pyscf_conversion}}).
#'
#' @section Methods and solver objects:
#' \describe{
#'   \item{\code{\link{mcpdft_MultiStateMCPDFTSolver}}}{Empty marker (tag) class with no attributes or methods.}
#' }
#'
#' @section Functions:
#' \describe{
#'   \item{\code{\link{mcpdft_CASCIPDFT}}, \code{\link{mcpdft_CASCI}}}{Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on...}
#'   \item{\code{\link{mcpdft_CASSCFPDFT}}, \code{\link{mcpdft_CASSCF}}}{Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on...}
#'   \item{\code{\link{mcpdft_get_mcpdft_child_class}}}{Converts an existing CASCI/CASSCF object into an MC-PDFT object.}
#'   \item{\code{\link{mcpdft_hyb}}}{Convenience function to write "hybrid" xc functional in terms of only one parameter.}
#' }
#'
#' @section Submodules:
#' Load them with \code{pyscf_import()}, e.g. \code{pyscf_import("mcpdft.chkfile")}: \code{chkfile}, \code{mcpdft}, \code{otfnal}, \code{otpd}, \code{pdft_eff}, \code{pdft_feff}, \code{pdft_veff}, \code{tfnal_derivs}.
#'
#' @seealso \code{\link{pyscf_wrapped_modules}} for all wrapped modules, \code{\link{pyscf_modules}}, \code{\link{pyscf_import}}, and the vignette \code{vignette("translating-pyscf", package = "RPySCF")}.
#' @name pyscf.mcpdft
#' @noMd
NULL

#' Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on... (\code{pyscf.mcpdft.CASCIPDFT})
#'
#' Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on a CASCI wave function (same as \code{\link{mcpdft_CASCI}}). The returned object combines \code{\link{mcscf_CASCI}} with the chosen on-top functional; run it with \code{$kernel()} or \code{$run()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcpdft.CASCIPDFT}.
#' The same Python object is also available as \code{CASCI} (R: \code{mcpdft_CASCI}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcpdft.CASCIPDFT}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc_or_mf_or_mol A CASCI/CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}), an SCF object (e.g. from \code{\link{scf_RHF}}) or a PySCF \code{Mole} object (e.g. from \code{\link{gto_M}}). When a CASCI/CASSCF object is given, its SCF object is used and its \code{mo_coeff}, \code{ci}, \code{converged}, \code{verbose} and \code{stdout} are copied to the new object. Periodic (\code{Cell}) systems are not supported. [Reconstructed based on pyscf source code, tested to work.]
#' @param ot On-top pair-density functional: a character string consisting of the prefix \code{"t"} (translated) or \code{"ft"} (fully translated) and a Kohn-Sham functional name, e.g. \code{"tPBE"}, or an on-top functional object. A hybrid Kohn-Sham part can be built with \code{\link{mcpdft_hyb}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ncas Integer. Number of active-space orbitals. [Reconstructed based on pyscf source code, tested to work.]
#' @param nelecas Number of active electrons: an integer total (split into alpha and beta electrons according to \code{mol$spin}) or a length-2 integer vector \code{c(nalpha, nbeta)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ncore Integer. Number of doubly occupied (inactive) core orbitals. If \code{NULL}, it is computed as (number of electrons - number of active electrons) / 2. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcpdft}} for an overview of all \code{mcpdft} wrappers; \code{pyscf_import("mcpdft")$CASCIPDFT} for direct access to the Python object.
#' @noMd
#' @export
mcpdft_CASCIPDFT <- function(mc_or_mf_or_mol, ot, ncas, nelecas, ncore = NULL,
                             ...) {
  .pyscf_call("pyscf.mcpdft", "CASCIPDFT", .supplied_args(),
              int_args = c("ncas", "nelecas", "ncore"))
}

#' @rdname mcpdft_CASCIPDFT
#' @export
mcpdft_CASCI <- function(mc_or_mf_or_mol, ot, ncas, nelecas, ncore = NULL,
                         ...) {
  .pyscf_call("pyscf.mcpdft", "CASCI", .supplied_args(),
              int_args = c("ncas", "nelecas", "ncore"))
}

#' Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on... (\code{pyscf.mcpdft.CASSCFPDFT})
#'
#' Creates a multiconfiguration pair-density functional theory (MC-PDFT) object based on a CASSCF wave function (same as \code{\link{mcpdft_CASSCF}}). The returned object combines \code{\link{mcscf_CASSCF}} with the chosen on-top functional; run it with \code{$kernel()} or \code{$run()}. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcpdft.CASSCFPDFT}.
#' The same Python object is also available as \code{CASSCF} (R: \code{mcpdft_CASSCF}).
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcpdft.CASSCFPDFT}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{ncas}, \code{nelecas}, \code{ncore}, \code{frozen} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc_or_mf_or_mol A CASCI/CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}), an SCF object (e.g. from \code{\link{scf_RHF}}) or a PySCF \code{Mole} object (e.g. from \code{\link{gto_M}}). When a CASCI/CASSCF object is given, its SCF object is used and its \code{mo_coeff}, \code{ci}, \code{converged}, \code{verbose} and \code{stdout} are copied to the new object. Periodic (\code{Cell}) systems are not supported. [Reconstructed based on pyscf source code, tested to work.]
#' @param ot On-top pair-density functional: a character string consisting of the prefix \code{"t"} (translated) or \code{"ft"} (fully translated) and a Kohn-Sham functional name, e.g. \code{"tPBE"}, or an on-top functional object. A hybrid Kohn-Sham part can be built with \code{\link{mcpdft_hyb}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ncas Integer. Number of active-space orbitals. [Reconstructed based on pyscf source code, tested to work.]
#' @param nelecas Number of active electrons: an integer total (split into alpha and beta electrons according to \code{mol$spin}) or a length-2 integer vector \code{c(nalpha, nbeta)}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ncore Integer. Number of doubly occupied (inactive) core orbitals. If \code{NULL}, it is computed as (number of electrons - number of active electrons) / 2. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param frozen Orbitals excluded from the orbital optimization: an integer n freezes the lowest n orbitals; an integer vector of length > 1 or a list gives the 0-based indices of the frozen orbitals (give a single index i as \code{list(i)}, because a single number is read as n). \code{NULL} freezes nothing. [Reconstructed based on pyscf source code, tested to work.]. PySCF default: \code{NULL}.
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcpdft}} for an overview of all \code{mcpdft} wrappers; \code{pyscf_import("mcpdft")$CASSCFPDFT} for direct access to the Python object.
#' @noMd
#' @export
mcpdft_CASSCFPDFT <- function(mc_or_mf_or_mol, ot, ncas, nelecas, ncore = NULL,
                              frozen = NULL, ...) {
  .pyscf_call("pyscf.mcpdft", "CASSCFPDFT", .supplied_args(),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
}

#' @rdname mcpdft_CASSCFPDFT
#' @export
mcpdft_CASSCF <- function(mc_or_mf_or_mol, ot, ncas, nelecas, ncore = NULL,
                          frozen = NULL, ...) {
  .pyscf_call("pyscf.mcpdft", "CASSCF", .supplied_args(),
              int_args = c("ncas", "nelecas", "ncore", "frozen"))
}

#' Converts an existing CASCI/CASSCF object into an MC-PDFT object (\code{pyscf.mcpdft.get_mcpdft_child_class})
#'
#' Converts an existing CASCI/CASSCF object into an MC-PDFT object: builds a new class derived from the MC-PDFT base class and the class of \code{mc}, creates an instance with the given on-top functional and copies all attributes of \code{mc} into it. Returns the MC-PDFT object. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcpdft.get_mcpdft_child_class}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcpdft.get_mcpdft_child_class}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param mc A CASCI or CASSCF object (e.g. from \code{\link{mcscf_CASSCF}}); its SCF object, \code{ncas} and \code{nelecas} are used to create the MC-PDFT object and all its attributes are copied to it. [Reconstructed based on pyscf source code, tested to work.]
#' @param ot On-top pair-density functional: a character string consisting of the prefix \code{"t"} (translated) or \code{"ft"} (fully translated) and a Kohn-Sham functional name, e.g. \code{"tPBE"}, or an on-top functional object. A hybrid Kohn-Sham part can be built with \code{\link{mcpdft_hyb}}. [Reconstructed based on pyscf source code, tested to work.]
#' @param ... Further arguments passed to the Python function.
#' @return The Python return value, converted to R where possible.
#' @seealso \code{\link{pyscf.mcpdft}} for an overview of all \code{mcpdft} wrappers; \code{pyscf_import("mcpdft")$get_mcpdft_child_class} for direct access to the Python object.
#' @noMd
#' @export
mcpdft_get_mcpdft_child_class <- function(mc, ot, ...) {
  .pyscf_call("pyscf.mcpdft", "get_mcpdft_child_class", .supplied_args())
}

#' Convenience function to write "hybrid" xc functional in terms of only one parameter (\code{pyscf.mcpdft.hyb})
#'
#' Convenience function to write "hybrid" xc functional in terms of only one parameter R interface to the Python object \code{pyscf.mcpdft.hyb}.
#'
#' Source of the documentation: the texts on this page are based on the PySCF 2.15.0 docstrings of \code{pyscf.mcpdft.hyb} (copyright the PySCF developers, Apache License 2.0; original documentation at \url{https://pyscf.org}), with Python names and calls written in R. RPySCF added the notes on calling from R, some page titles, the texts marked [Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose].
#'
#' Arguments are passed to Python by name. Only the arguments you supply are sent, so omitted ones take the PySCF defaults (shown in the usage when they can be written in R; \code{NULL} stands for Python \code{None}).
#' Whole numbers given for \code{hyb_type} are sent as Python \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param xc_code string. As used in dft$libxc. An exception is raised if it is already a hybrid or contains a kinetic-energy functional component.
#' @param hyb float. Parameter(s) defining the "hybridization" which is handled in various ways according to hyb_type
#' @param hyb_type int or string. The type of hybrid functional. Current options are: - 0 or 'translation': Hybrid fnal is 'hyb*HF + (1-hyb)*x_code, hyb*HF + c_code'. Based on the idea that 'exact exchange' of the translated functional corresponds to exchange plus correlation energy of the underlying wave function. Requires len (hyb) == 1. - 1 or 'average': Hybrid fnal is 'hyb*HF + (1-hyb)*x_code, hyb*HF + (1-hyb)*c_code'. Based on the idea that hyb = 1 recovers the wave function energy itself. Requires len (hyb) == 1. - 2 or 'diagram': Hybrid fnal is 'hyb*HF + (1-hyb)*x_code, c_code'. Based on the idea that the exchange energy of the wave function somehow can be meaningfully separated from the correlation energy. Requires len (hyb) == 1. - 3 or 'lambda': as in arXiv:1911.11162v1. Based on existing 'double-hybrid' functionals. Requires len (hyb) == 1. - 4 or 'scaling': Hybrid fnal is 'a*HF + (1-a)*x_code, a*HF + (1-a^b)*c_code' where a = hyb[0] and b = 1 + hyb[1]. Based on the scaling inequalities proven by Levy and Perdew in PRA 32, 2010 (1985): E_c[rho_a] < a*E_c[rho] if a < 1 and E_c[rho_a] > a*E_c[rho] if a > 1; BUT E_c[rho_a] ~/~ a^2 E_c[rho], implying that E_c[rho_a] ~ a^b E_c[rho] with b > 1 unknown. Requires len (hyb) == 2. PySCF default: \code{1L}.
#' @return The Python return value, converted to R where possible.
#' @section PySCF documentation:
#' Docstring of \code{pyscf.mcpdft.hyb} (PySCF 2.15.0), with the Python names and calls in it written in R.
#' \preformatted{
#' Convenience function to write "hybrid" xc functional in terms of
#' only one parameter
#'
#' Args:
#'     xc_code : string
#'         As used in dft$libxc. An exception is raised if it
#'         is already a hybrid or contains a kinetic-energy
#'         functional component.
#'     hyb : float
#'         Parameter(s) defining the "hybridization" which is
#'         handled in various ways according to hyb_type
#'
#' Kwargs:
#'     hyb_type : int or string
#'         The type of hybrid functional. Current options are:
#'         - 0 or 'translation': Hybrid fnal is
#'             'hyb*HF + (1-hyb)*x_code, hyb*HF + c_code'.
#'             Based on the idea that 'exact exchange' of the
#'             translated functional corresponds to exchange plus
#'             correlation energy of the underlying wave function.
#'             Requires len (hyb) == 1.
#'         - 1 or 'average': Hybrid fnal is
#'             'hyb*HF + (1-hyb)*x_code, hyb*HF + (1-hyb)*c_code'.
#'             Based on the idea that hyb = 1 recovers the wave
#'             function energy itself. Requires len (hyb) == 1.
#'         - 2 or 'diagram': Hybrid fnal is
#'             'hyb*HF + (1-hyb)*x_code, c_code'.
#'             Based on the idea that the exchange energy of the
#'             wave function somehow can be meaningfully separated
#'             from the correlation energy. Requires len (hyb) == 1.
#'         - 3 or 'lambda': as in arXiv:1911.11162v1. Based on
#'             existing 'double-hybrid' functionals. Requires
#'             len (hyb) == 1.
#'         - 4 or 'scaling': Hybrid fnal is
#'             'a*HF + (1-a)*x_code, a*HF + (1-a^b)*c_code'
#'             where a = hyb[0] and b = 1 + hyb[1]. Based on the
#'             scaling inequalities proven by Levy and Perdew in
#'             PRA 32, 2010 (1985):
#'             E_c[rho_a] < a*E_c[rho] if a < 1 and
#'             E_c[rho_a] > a*E_c[rho] if a > 1;
#'             BUT
#'             E_c[rho_a] ~/~ a^2 E_c[rho], implying that
#'             E_c[rho_a] ~ a^b E_c[rho] with b > 1 unknown.
#'             Requires len (hyb) == 2.
#' }
#' @seealso \code{\link{pyscf.mcpdft}} for an overview of all \code{mcpdft} wrappers; \code{pyscf_import("mcpdft")$hyb} for direct access to the Python object.
#' @noMd
#' @export
mcpdft_hyb <- function(xc_code, hyb, hyb_type = 1L) {
  .pyscf_call("pyscf.mcpdft", "hyb", .supplied_args(),
              int_args = c("hyb_type"))
}

#' Empty marker (tag) class with no attributes or methods (\code{pyscf.mcpdft.MultiStateMCPDFTSolver})
#'
#' Empty marker (tag) class with no attributes or methods. PySCF uses it to recognise multi-state MC-PDFT objects (MS-PDFT and L-PDFT methods derive from it); it is not used for calculations on its own. [Reconstructed based on pyscf source code, tested to work.] R interface to the Python object \code{pyscf.mcpdft.MultiStateMCPDFTSolver}.
#'
#' Source of the documentation: PySCF 2.15.0 has no docstring for \code{pyscf.mcpdft.MultiStateMCPDFTSolver}; the description and argument texts on this page were written for RPySCF from the PySCF source code and are marked [Reconstructed based on pyscf source code ...]. Method summaries not named in the note above the Methods list are taken from the PySCF docstrings of the methods (copyright the PySCF developers, Apache License 2.0).
#'
#' Creates the Python object and then sets the attributes given in \code{...}, the same as \code{pyscf_import("mcpdft")$MultiStateMCPDFTSolver()$set(...)}.
#' Attributes that hold an \code{int} in PySCF also receive whole numbers as \code{int}.
#' R matrices are sent as C-contiguous NumPy arrays.
#'
#' @param ... Attributes to set on the new object, as with \code{x$set(name = value)}; see section 'Attributes'.
#' @return A \code{pyscf.mcpdft.MultiStateMCPDFTSolver} object.
#' @seealso \code{\link{pyscf.mcpdft}} for an overview of all \code{mcpdft} wrappers; \code{pyscf_import("mcpdft")$MultiStateMCPDFTSolver} for direct access to the Python object.
#' @noMd
#' @export
mcpdft_MultiStateMCPDFTSolver <- function(...) {
  obj <- .pyscf_call("pyscf.mcpdft", "MultiStateMCPDFTSolver", .supplied_args(dots = FALSE))
  .pyscf_set(obj, list(...))
}
