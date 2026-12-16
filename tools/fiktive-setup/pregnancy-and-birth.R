# pregnancy-and-birth.qmd starts from tables the reader already has:
#   births_2019 "your mfr_nyfoedte table" (fiktive has no mfr_nyfoedte)
#   ref         "one row per sex and completed week, from the chart you chose"
library(fastreg)
library(dplyr)
mfr <- read_register("mfr") %>% select(cpr_moder, koen_barn) %>% collect()

# A made-up birth-weight chart (grams): any sex coding works, as long as ref
# uses the same one as births, so the sexes are taken from the register itself.
ref <- expand.grid(koen_barn = unique(mfr$koen_barn), ga_weeks = 22:44,
                   stringsAsFactors = FALSE) %>%
  mutate(sga_cut = 100 * ga_weeks - 1300, lga_cut = 100 * ga_weeks - 300)

# A made-up mfr_nyfoedte with the two fields the page recodes, -1 for
# "not stated" in some rows so na_if() has something to do.
births_2019 <- tibble(
  vaegt_barn = c(3450, -1, 2980, 4010, -1),
  paritet    = c(1, 2, -1, 1, 3)
)
