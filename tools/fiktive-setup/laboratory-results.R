# laboratory-results.qmd: the page reads laboratorieproevesvar, the table
# Sundhedsdatastyrelsen has delivered since October 2025. fiktive builds the
# earlier lab_dm_forsker, so this writes a copy with the new column names
# (cprnummer, samplevalue, rekvirent_id_type), as a project's delivery of
# laboratorieproevesvar would have them, and points fastreg at that copy.
library(dplyr)
lab_delivery <- file.path(getwd(), "lab-delivery")
arrow::open_dataset(file.path(getOption("fastreg.project_rawdata_dir"), "lab_dm_forsker")) %>%
  rename(cprnummer = patient_cpr, samplevalue = value, rekvirent_id_type = rekvirent_idtype) %>%
  arrow::write_dataset(file.path(lab_delivery, "laboratorieproevesvar"), partitioning = "year")
options(fastreg.project_rawdata_dir = lab_delivery)
