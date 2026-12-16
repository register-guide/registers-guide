# regression.qmd: the conditional model reads path/to/cc_analysis.rds, the
# matched case-control dataset saved at the end of Case-control: case (0/1),
# exposure, covariates and match_id. A made-up one from the analysis dataset:
# sets of one case and four controls, written to the file the page reads.
library(dplyr)
set.seed(1)
readRDS("path/to/analysis.rds") %>%
  mutate(match_id = (row_number() - 1) %/% 5 + 1, case = as.integer(row_number() %% 5 == 1)) %>%
  saveRDS("path/to/cc_analysis.rds")
