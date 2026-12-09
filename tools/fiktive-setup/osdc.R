# osdc.qmd starts from bef_ddb, the BEF table as the osdc getting-started
# example's BEF step makes it ("Example of end-to-end classification pipeline
# from Parquet"). That step reads the raw names in capitals (PNR, KOEN,
# FOED_DAG), so the synthetic names are put in capitals first.
library(dplyr)
bef_ddb <- duckplyr::read_parquet_duckdb(
  "path/to/parquet-registers/bef",
  options = list(union_by_name = TRUE, hive_partitioning = TRUE)
) %>%
  duckplyr::as_tbl() %>%
  rename_with(toupper) %>%
  mutate(koen = as.integer(KOEN)) %>%
  select(PNR, koen, foed_dato = FOED_DAG)
