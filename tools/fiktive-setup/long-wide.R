# long-wide.qmd: "bef is a table in R here (fetched with collect())".
library(fastreg)
library(dplyr)
bef <- read_register("bef") %>% collect()
cohort <- readRDS("path/to/full_cohort.rds")
all_dx <- readRDS("path/to/all_dx.rds") # saved by extract-from-lpr.qmd
