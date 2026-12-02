# Export all RPySCF help pages as a folder of linked HTML files, which can be
# browsed outside R (links between pages point to sibling files).
#
# Usage, from the package root, after installing the package:
#   Rscript tools/export_reference_html.R <output-dir> [<library-dir>]

args <- commandArgs(trailingOnly = TRUE)
out_dir <- if (length(args) >= 1) args[[1]] else "RPySCF-reference"
lib <- if (length(args) >= 2) args[[2]] else NULL
if (!is.null(lib)) .libPaths(c(lib, .libPaths()))

db <- tools::Rd_db("RPySCF", lib.loc = lib)
files <- sub("[.]Rd$", "", names(db))
alias_of <- function(rd) {
  tags <- vapply(rd, function(x) attr(x, "Rd_tag"), "")
  unlist(lapply(rd[tags == "\\alias"], as.character))
}
aliases <- lapply(db, alias_of)
links <- unlist(unname(Map(function(a, f) stats::setNames(rep(paste0(f, ".html"), length(a)), a),
                           aliases, files)))
# links to other packages (e.g. reticulate, stats) use R's own link table
links <- c(links, tools::findHTMLlinks(level = 1:2)[setdiff(names(tools::findHTMLlinks(level = 1:2)), names(links))])

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
for (i in seq_along(db)) {
  out <- file.path(out_dir, paste0(files[i], ".html"))
  tools::Rd2HTML(db[[i]], out = out, package = "RPySCF", Links = links)
  h <- readLines(out, warn = FALSE)
  h <- gsub("../../RPySCF/help/", "", h, fixed = TRUE)
  h <- gsub("../../RPySCF/html/", "", h, fixed = TRUE)
  writeLines(h, out)
}

first <- c("gto", "scf", "pyscf_conversion", "pyscf_modules", "pyscf_import",
           "pyscf_available", "pyscf_print", "RPySCF-package")
titles <- vapply(db, function(rd) {
  tags <- vapply(rd, function(x) attr(x, "Rd_tag"), "")
  paste(unlist(rd[tags == "\\title"]), collapse = "")
}, "")
item <- function(f) sprintf('<li><a href="%s.html">%s</a> &mdash; %s</li>', f, f,
                            titles[paste0(f, ".Rd")])
rest <- setdiff(sort(files), first)
idx <- c("<!DOCTYPE html><html><head><meta charset=\"utf-8\">",
         "<title>RPySCF reference</title></head><body>",
         "<h1>RPySCF reference</h1>", "<h2>Start here</h2><ul>",
         vapply(intersect(first, files), item, ""), "</ul>",
         "<h2>All help pages</h2><ul>", vapply(rest, item, ""), "</ul></body></html>")
writeLines(idx, file.path(out_dir, "index.html"))
writeLines(idx, file.path(out_dir, "00Index.html"))   # target of each page's footer link
file.copy(file.path(R.home("doc"), "html", "R.css"), out_dir, overwrite = TRUE)

# report: number of pages, links in the gto overview, broken local links
broken <- 0L
for (f in list.files(out_dir, "[.]html$", full.names = TRUE)) {
  h <- readLines(f, warn = FALSE)
  href <- unlist(regmatches(h, gregexpr('href="[^"#]+', h)))
  href <- sub('^href="', "", href)
  href <- href[!grepl("^(https?:|mailto:|[.][.]/)", href)]
  broken <- broken + sum(!file.exists(file.path(out_dir, href)))
}
g <- readLines(file.path(out_dir, "gto.html"), warn = FALSE)
cat("pages:", length(files), "| links in gto.html:",
    length(unlist(regmatches(g, gregexpr("<a href=", g)))),
    "| broken local links:", broken, "\n")
