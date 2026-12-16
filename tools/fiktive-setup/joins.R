# joins.qmd reads the cohort and the extracts itself.
library(dplyr)

# joins.qmd reads path/to/extract_nmi.rds, which nmi.qmd saves. nmi.qmd can run
# after joins.qmd, so make the file first if it is not there.
# Only up to that save: further down, nmi.qmd reads the file joins.qmd makes.
if (!file.exists("path/to/extract_nmi.rds")) {
  run_page_first("nmi.qmd", up_to = "path/to/extract_nmi.rds")
}
# The same for the medication and comorbidity extracts, which medication.qmd
# and comorbidity.qmd save and which come after joins.qmd in the run.
if (!file.exists("path/to/extract_medication.rds")) {
  run_page_first("medication.qmd", up_to = "path/to/extract_medication.rds")
}
if (!file.exists("path/to/extract_charlson.rds")) {
  run_page_first("comorbidity.qmd", up_to = "path/to/extract_charlson.rds")
}
# The same for the laboratory baseline file, which laboratory-results.qmd saves.
if (!file.exists("path/to/extract_laboratory_baseline.rds")) {
  run_page_first("laboratory-results.qmd", up_to = "path/to/extract_laboratory_baseline.rds")
}
