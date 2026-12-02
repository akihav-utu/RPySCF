#' Print PySCF objects
#'
#' Compact summaries of PySCF `Mole` and SCF objects. The underlying Python
#' object is returned unchanged; all of its attributes and methods remain
#' available through `$`.
#'
#' @param x A PySCF object.
#' @param ... Ignored.
#' @return `x`, invisibly.
#' @name pyscf_print
NULL

.py_or <- function(expr, default = NULL) {
  tryCatch(expr, error = function(e) default)
}

#' @rdname pyscf_print
#' @method print pyscf.gto.mole.Mole
#' @export
print.pyscf.gto.mole.Mole <- function(x, ...) {
  built <- isTRUE(.py_or(reticulate::py_to_r(
    reticulate::py_get_attr(x, "_built")), FALSE))
  if (!built) {
    cat("<PySCF Mole> (not built yet; call $build())\n")
    return(invisible(x))
  }
  basis <- .py_or(x$basis)
  basis_label <- if (is.character(basis) && length(basis) == 1L) {
    basis
  } else {
    "per-element (see $basis)"
  }
  cat(sprintf("<PySCF Mole> %d atoms, %d electrons, charge %d, spin (2S) %d\n",
              x$natm, x$nelectron, x$charge, x$spin))
  cat(sprintf("  basis %s: %d AOs (%s)\n", basis_label, x$nao,
              if (isTRUE(x$cart)) "Cartesian" else "spherical"))
  invisible(x)
}

#' @rdname pyscf_print
#' @method print pyscf.scf.hf.SCF
#' @export
print.pyscf.scf.hf.SCF <- function(x, ...) {
  cls <- class(x)[1L]
  cat(sprintf("<PySCF %s>\n", sub("^pyscf\\.", "", cls)))
  if (is.null(x$mo_energy)) {
    cat("  not run yet; call $kernel()\n")
  } else {
    cycles <- .py_or(x$cycles, NA_integer_)
    cat(sprintf("  %s after %s cycles, e_tot = %.10f Eh\n",
                if (isTRUE(x$converged)) "converged" else "NOT converged",
                format(cycles), x$e_tot))
  }
  invisible(x)
}
