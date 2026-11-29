# 01_prepare_data.R
#
# Prepare the replication data of Debaere (2014) for the regressions.
#
# Input:  data/raw/water.dta
# Output: data/processed/water_reg.rds
#
# Run from the project root (open water-replication.Rproj so that here() works).

library(haven)
library(dplyr)
library(here)

# ---- Parameters -------------------------------------------------------------

PATH_RAW <- here("data", "raw", "water.dta")
PATH_OUT <- here("data", "processed", "water_reg.rds")

# Number of observations in Table 2 of the paper
N_OBS_PAPER <- 11465


# ---- Functions --------------------------------------------------------------

load_raw_data <- function(path) {
  stopifnot(file.exists(path))
  haven::read_dta(path) |> haven::zap_labels()
}

make_interactions <- function(df) {
  # Interaction = log water abundance (country) x water intensity (industry)
  df |>
    mutate(
      isoxio = as.integer(factor(paste(iso, io1997))),
      lnWiXwj = log(renewable_p) * di_win1,
      lnWiXwj_grbl = log(renewable_p) * di_win1_grbl,
      lnWiXwj_dind = log(renewable_p) * di_ind_win1,
      lnWiXwj_dind_grbl = log(renewable_p) * di_ind_win1_grbl,
      lnLAiXlaj = log(arable_1997p) * land_s
    )
}

# ---- Main -------------------------------------------------------------------

raw <- load_raw_data(PATH_RAW)
cat("Raw data:", nrow(raw), "rows,", ncol(raw), "columns\n")

water_reg <- make_interactions(raw)

# Check against the paper: how many rows have no missing values in the
# variables of Table 2, column 2 (direct and indirect, blue)?
vars_col2 <- c("lnxci", "lnWiXwj_dind", "capital_atkap", "skill_athk", "lnLAiXlaj")
n_complete <- sum(complete.cases(water_reg[, vars_col2]))
cat("Complete cases:", n_complete, "| paper:", N_OBS_PAPER, "\n")

dir.create(dirname(PATH_OUT), showWarnings = FALSE, recursive = TRUE)
saveRDS(water_reg, PATH_OUT)