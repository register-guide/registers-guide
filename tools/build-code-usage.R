#!/usr/bin/env Rscript

# build-code-usage.R - which pages use each register column in their code
#
# Writes assets/code-usage.json. "Find a variable" and the column card on
# "Registers and variables" read it to show "Used in code examples on: ..."
# under a column, so a reader who finds a variable also finds the code that
# uses it.
#
# A page counts for a column when one of its R code blocks names both the
# column and the column's register (as in read_register("lmdb") %>%
# filter(atc ...)). The register has to be in the same block, because many
# column names are in several registers (kom is in both BEF and LMDB), and a
# page that reads kom from BEF should not be listed under LMDB. Left out:
#   - comments, because "# the same person several times" is not the column
#     times. Everything after a # on a line is dropped, so a column name after
#     a # inside a string on the same line is missed as well;
#   - pnr, which is in every register and in almost every block;
#   - columns that fastreg adds when it converts the files (year), which are
#     not DST variables;
#   - blocks marked {.wrong}: they show how NOT to use a column.
# Each link goes to the heading above the first block on the page that uses
# the column, when that heading has an {#id} of its own, and to the top of the
# page when it does not. Quarto makes up an id for a heading without one, but
# that id changes when the heading's wording does, so it is not relied on.
# The match is on the name as written, so a block that reaches a column only
# through starts_with() or after a rename is not found. The line therefore
# lists where the code uses the column by name, not every place it matters.
#
# Not committed (it is in .gitignore). The website build runs this script
# before `quarto render`, like the search index, so the list always matches the
# published pages and a pull request that changes code never needs a rebuild.
# For a local preview, run `just build-code-usage` first.

source(file.path(dirname(sub("--file=", "",
  grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "..", "schema", "R", "load_schema.R"))

ROOT <- file.path(schema_root(), "..")
source(file.path(ROOT, "tools", "code-blocks.R"))
OUT <- Sys.getenv("CODE_USAGE_OUT", unset = file.path(ROOT, "assets"))

json_string <- function(x) {
  x <- gsub("\\\\", "\\\\\\\\", x)
  paste0('"', gsub('"', '\\\\"', x), '"')
}

# The pages, each as its R code blocks (lower case, comments removed) and its
# title. Only the pages in the repository root: that is where the guide is.
pages <- sort(list.files(ROOT, pattern = "\\.qmd$"))
blocks <- list()
anchors <- list()
titles <- character()
for (f in pages) {
  lines <- readLines(file.path(ROOT, f), warn = FALSE, encoding = "UTF-8")
  all_blocks <- extract_blocks(lines)
  b <- Filter(function(x) is_r_block(x$info) && !grepl("wrong", x$info, fixed = TRUE), all_blocks)
  if (!length(b)) next
  blocks[[f]] <- vapply(b, function(x) tolower(paste(sub("#.*$", "", x$code), collapse = "\n")),
                        character(1))

  # The {#id} of the heading above each block, or "" when that heading has no
  # id. A line inside a code block is never a heading: "## step 2" in R code is
  # a comment.
  in_code <- rep(FALSE, length(lines))
  for (x in all_blocks) in_code[x$start:(x$start + length(x$code) + 1)] <- TRUE
  is_heading <- grepl("^#{1,6} ", lines) & !in_code
  heading_id <- ifelse(grepl("\\{#[^ }]+", lines),
                       sub(".*\\{#([^ }]+).*", "\\1", lines), "")
  anchors[[f]] <- vapply(b, function(x) {
    above <- which(is_heading[seq_len(x$start)])
    if (length(above)) heading_id[max(above)] else ""
  }, character(1))
  # The title from the YAML header at the top of the page.
  ends <- which(lines == "---")
  front <- if (length(ends) >= 2 && ends[1] == 1) yaml::yaml.load(paste(lines[2:(ends[2] - 1)], collapse = "\n")) else list()
  titles[f] <- front$title %||% sub("\\.qmd$", "", f)
}

# A whole word only, so atc does not match atc_kode.
word <- function(s) paste0("\\b", s, "\\b")

schema <- load_schema()
used <- character()
listed <- character()
for (id in sort(names(schema$registers))) {
  for (cl in get_register(id, schema)$columns) {
    name <- tolower(cl$name)
    if (name == "pnr" || identical(cl$origin, "tooling")) next
    # Per page, the first block that names both the column and the register.
    first <- vapply(blocks, function(b)
      which(grepl(word(name), b, perl = TRUE) & grepl(word(id), b, perl = TRUE))[1], integer(1))
    found <- names(blocks)[!is.na(first)]
    if (!length(found)) next
    # Alphabetical by title, the order a reader scans a short list in.
    found <- found[order(titles[found])]
    links <- vapply(found, function(f) {
      a <- anchors[[f]][first[[f]]]
      if (nzchar(a)) paste0(f, "#", a) else f
    }, character(1))
    # The key is the register and the column as in the column notes' anchors
    # (var-<register>-<column>), so the column card can find it from the anchor.
    used <- c(used, paste0(json_string(paste0(id, "-", name)), ":[",
                           paste(json_string(links), collapse = ","), "]"))
    listed <- c(listed, found)
  }
}

# The titles go in once per page, not once per column.
listed <- sort(unique(listed))
dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
path <- file.path(OUT, "code-usage.json")
writeLines(c('{"pages": {',
             paste0(json_string(listed), ":", json_string(titles[listed]), collapse = ",\n"),
             '},', '"columns": {', paste0(used, collapse = ",\n"), "}}"), path, useBytes = TRUE)
cat("wrote", normalizePath(path, mustWork = FALSE), "(", length(used), "columns )\n")
