# Checks driven by inst/pyscf_wrappers.csv, the list of generated wrappers.
# They detect differences between the generated R code and the installed
# PySCF.

manifest <- function() {
  f <- system.file("pyscf_wrappers.csv", package = "RPySCF")
  utils::read.csv(f, stringsAsFactors = FALSE, na.strings = character())
}

test_that("every generated wrapper is an exported R function", {
  m <- manifest()
  expect_gt(nrow(m), 150L)
  expect_false(anyDuplicated(m$r_name) > 0)
  ns <- getNamespaceExports("RPySCF")
  expect_true(all(m$r_name %in% ns))
  for (nm in m$r_name) {
    expect_true(is.function(getExportedValue("RPySCF", nm)), label = nm)
  }
})

test_that("each module overview page links every wrapper of its module", {
  db <- tools::Rd_db("RPySCF")
  m <- manifest()
  modules <- unique(m$file)                    # spec file = overview page
  expect_gt(length(modules), 25L)
  index <- paste(as.character(db[["pyscf_wrapped_modules.Rd"]]), collapse = "")
  for (mod in modules) {
    topic <- if (mod %in% c("gto", "scf")) mod else paste0("pyscf.", mod)
    expect_true(grepl(paste0("\\link{", topic, "}"), index, fixed = TRUE),
                label = paste("index links", topic))
    rd <- db[[paste0(topic, ".Rd")]]
    expect_false(is.null(rd), label = paste0(mod, ".Rd"))
    txt <- paste(as.character(rd), collapse = "")
    wrappers <- m$r_name[m$file == mod]
    linked <- vapply(wrappers, function(w) grepl(paste0("\\link{", w, "}"), txt,
                                                fixed = TRUE), logical(1))
    expect_true(all(linked), label = paste(mod, "links:",
                                           paste(wrappers[!linked], collapse = ", ")))
  }
})

test_that("help pages and vignettes contain no machine-specific paths", {
  # absolute home/temp paths of any platform
  pattern <- "(/Users/|/home/|/private/|/tmp/|/var/folders/|[A-Za-z]:\\\\Users\\\\|Rtmp[A-Za-z0-9]{4,})"
  db <- tools::Rd_db("RPySCF")
  rd_txt <- vapply(db, function(rd) paste(as.character(rd), collapse = ""), "")
  expect_identical(names(rd_txt)[grepl(pattern, rd_txt)], character())
  doc <- system.file("doc", package = "RPySCF")
  files <- list.files(doc, pattern = "\\.(html|R|Rmd|qmd)$", full.names = TRUE)
  hits <- vapply(files, function(f) any(grepl(pattern, readLines(f, warn = FALSE))),
                 logical(1))
  expect_identical(basename(files)[hits], character())
})

test_that("R formals match the Python argument names", {
  m <- manifest()
  r_arg <- function(a) {
    if (!length(a)) return(character())
    ok <- grepl("^[A-Za-z][A-Za-z0-9._]*$", a) &
      !a %in% c("if", "else", "repeat", "while", "function", "for", "next",
                "break", "TRUE", "FALSE", "NULL", "Inf", "NaN", "NA", "in")
    ifelse(ok, a, paste0(sub("^_+", "", a), "_"))
  }
  for (i in seq_len(nrow(m))) {
    py_args <- if (nzchar(m$py_args[i])) strsplit(m$py_args[i], ";")[[1]] else character()
    fml <- setdiff(names(formals(getExportedValue("RPySCF", m$r_name[i]))), "...")
    expect_identical(fml, r_arg(py_args), label = m$r_name[i])
  }
})

test_that("wrapped Python objects and arguments exist in the installed PySCF", {
  skip_if_no_pyscf()
  m <- manifest()
  helper <- reticulate::py_run_string(paste(
    "def missing_args(path, sig_path, args):",
    "    import importlib, inspect",
    "    def _resolve(path):",
    "        parts = path.split('.')",
    "        for i in range(len(parts), 0, -1):",
    "            try:",
    "                obj = importlib.import_module('.'.join(parts[:i]))",
    "            except ImportError:",
    "                continue",
    "            for p in parts[i:]:",
    "                obj = getattr(obj, p)",
    "            return obj",
    "    _resolve(path)",
    "    try:",
    "        params = inspect.signature(_resolve(sig_path)).parameters",
    "    except (TypeError, ValueError):",
    "        return []",
    "    return [a for a in args if a not in params]",
    sep = "\n"), local = TRUE)
  for (i in seq_len(nrow(m))) {
    py_args <- if (nzchar(m$py_args[i])) strsplit(m$py_args[i], ";")[[1]] else character()
    if (m$kind[i] == "constructor" && identical(py_args, "mol")) py_args <- character()
    miss <- helper$missing_args(m$python[i], m$signature_from[i], as.list(py_args))
    expect_length(miss, 0L)
  }
})
