# joins.qmd reads the cohort and the extracts itself.
library(dplyr)

# joins.qmd reads path/to/extract_nmi.rds, which nmi.qmd saves. nmi.qmd can run
# after joins.qmd, so make the file first if it is not there.
# Only up to that save: further down, nmi.qmd reads the file joins.qmd makes.
if (!file.exists("path/to/extract_nmi.rds")) {
  run_page_first("nmi.qmd", up_to = "path/to/extract_nmi.rds")
}
