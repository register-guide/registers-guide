# joins.qmd reads the cohort and the extracts itself. Only the multi-key and
# BEF examples use tables the page does not make: bef and akm, which the reader
# has open from the extract pages.
library(fastreg)
library(dplyr)
bef <- read_register("bef") %>% rename_with(tolower)
akm <- read_register("akm") %>% rename_with(tolower)

# joins.qmd reads path/to/extract_nmi.rds, which nmi.qmd saves. nmi.qmd can run
# after joins.qmd, so make the file first if it is not there.
# Only up to that save: further down, nmi.qmd reads the file joins.qmd makes.
if (!file.exists("path/to/extract_nmi.rds")) {
  run_page_first("nmi.qmd", up_to = "path/to/extract_nmi.rds")
}
