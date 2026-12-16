# immigrants-and-descendants.qmd starts from your cohort: pnr and index_date per
# person (Comparison cohort saves it as path/to/full_cohort.rds).
cohort <- readRDS("path/to/full_cohort.rds")

# "Add a country group" reads DST's own grouping file. It is public (Lande i
# personstatistik, variant "Vestlige/Ikke-vestlige lande, v1:2021"), so the
# test fetches it from DST instead of keeping a copy of DST's file in the repo.
# If setup fails here, DST has probably moved the file: take the new CSV link
# from the Varianter list on the Lande i personstatistik page. opr_land is
# empty in the synthetic BEF, so on fiktive the block runs but joins nothing.
download.file(
  "https://www.dst.dk/klassifikationsbilag/732e5311-f874-4c6a-9d20-5f315df2cbd3csv_da",
  "path/to/lande_psd_vestlige.csv",
  quiet = TRUE
)
