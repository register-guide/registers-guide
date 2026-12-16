# extract-from-lpr.qmd assumes a cohort (pnr and index_date per person, built
# on build-study-population.qmd). file-formats.qmd saved one to
# path/to/full_cohort.rds.
cohort <- readRDS("path/to/full_cohort.rds")
