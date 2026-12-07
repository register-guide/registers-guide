#!/usr/bin/env Rscript

# check-two-part-model.R - does the two-part model on Analysing costs recover a
# known excess cost?
#
# Simulates cohorts from a two-part model with known parameters (logistic for
# any cost, gamma with log link for the cost among those with any) and runs
# excess_cost() from analysing-costs.qmd on them, taken from the page itself so
# the check follows the page. The estimand is the cohort-standardised
# difference in mean cost, exposed minus unexposed.
#
# Reports per scenario: mean estimate and bias against the true value, the SD
# of the estimates over 1000 data sets, and how often the page's bootstrap
# (persons resampled, start values from the whole cohort, percentile interval)
# covered the true value in 200 data sets with 200 bootstrap samples each.
#
# The data come from the same model the page fits, so this shows that the code
# computes what it should, not that the model fits real costs.
#
# Usage:  Rscript tools/check-two-part-model.R    (about 12 minutes)
#
# Result on 7 December 2026 (true excess cost 6758 DKK per person):
#   n = 3000, gamma shape 1.0: bias +0.6%, SD 811, coverage 94%
#   n = 3000, gamma shape 0.5: bias -0.7%, SD 1043, coverage 95%
#   n =  500, gamma shape 0.5: bias -1.7%, SD 2560, coverage 94%

suppressPackageStartupMessages(library(dplyr))

ROOT <- normalizePath(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."))
if (is.na(ROOT) || !dir.exists(ROOT)) ROOT <- getwd()
source(file.path(ROOT, "tools", "code-blocks.R"))

# excess_cost() as the page defines it (the block without its last line,
# excess_cost(df), which needs the reader's data)
blocks <- extract_blocks(readLines(file.path(ROOT, "analysing-costs.qmd")))
code <- NULL
for (b in blocks) {
  if (any(grepl("excess_cost <- function", b$code, fixed = TRUE))) code <- b$code
}
stopifnot(!is.null(code))
eval(parse(text = code[!grepl("^excess_cost\\(df\\)", code)]))

# The true model: coefficients for the logistic part (b1) and the log mean of
# the gamma part (b2). Age is centred at 55.
b1 <- c(int = -0.4, exp = 0.6, age = 0.02, sex = 0.2)
b2 <- c(int = 9.8, exp = 0.35, age = 0.01, sex = -0.1)

simulate <- function(n, shape) {
  d <- data.frame(pnr = seq_len(n), exposure = rbinom(n, 1, 0.3),
                  age = runif(n, 30, 80) - 55, sex = rbinom(n, 1, 0.5))
  p <- plogis(b1["int"] + b1["exp"] * d$exposure + b1["age"] * d$age + b1["sex"] * d$sex)
  mu <- exp(b2["int"] + b2["exp"] * d$exposure + b2["age"] * d$age + b2["sex"] * d$sex)
  any_cost <- rbinom(n, 1, p) == 1
  d$cost <- ifelse(any_cost, rgamma(n, shape = shape, rate = shape / mu), 0) # gamma with mean mu
  d
}

# The true excess cost: the same standardisation as the page, with the true
# coefficients, over a very large cohort. It does not depend on the shape.
true_excess <- function(d) {
  mean_if <- function(e) {
    plogis(b1["int"] + b1["exp"] * e + b1["age"] * d$age + b1["sex"] * d$sex) *
      exp(b2["int"] + b2["exp"] * e + b2["age"] * d$age + b2["sex"] * d$sex)
  }
  mean(mean_if(1)) - mean(mean_if(0))
}
set.seed(2026)
truth <- true_excess(simulate(1e6, 1))

# The bootstrap as on the page, with fewer samples
boot_ci <- function(df, B) {
  start_part2 <- coef(glm(cost ~ exposure + age + sex, data = filter(df, cost > 0),
                          family = Gamma(link = "log")))
  ids <- unique(df$pnr)
  boot <- replicate(B, {
    draw <- data.frame(pnr = sample(ids, replace = TRUE))
    d_b <- inner_join(draw, df, by = "pnr", relationship = "many-to-many")
    excess_cost(d_b, start = start_part2)
  })
  quantile(boot, c(0.025, 0.975))
}

cat(sprintf("True excess cost: %.0f DKK per person\n\n", truth))
scenarios <- list(list(n = 3000, shape = 1), list(n = 3000, shape = 0.5), list(n = 500, shape = 0.5))
for (sc in scenarios) {
  set.seed(1)
  est <- replicate(1000, excess_cost(simulate(sc$n, sc$shape)))
  set.seed(2)
  covered <- replicate(200, {
    ci <- boot_ci(simulate(sc$n, sc$shape), 200)
    ci[1] <= truth && truth <= ci[2]
  })
  cat(sprintf("n = %d, gamma shape %.1f: mean estimate %.0f (bias %+.1f%%), SD %.0f; the 95%% bootstrap interval covered the truth in %.0f%% of 200 data sets\n",
              sc$n, sc$shape, mean(est), 100 * (mean(est) / truth - 1), sd(est), 100 * mean(covered)))
}
