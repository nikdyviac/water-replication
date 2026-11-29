# 02_main_table.R
#
# Table 2, column 2 of Debaere (2014): standardized regression of log exports
# on four factor interactions with country and industry fixed effects.
#
# Input:  data/processed/water_reg.rds
# Output: output/tables/table2_col2.tex

library(dplyr)
library(fixest)
library(here)

# ---- Parameters -------------------------------------------------------------

PATH_DATA <- here("data", "processed", "water_reg.rds")
PATH_TABLE <- here("output", "tables", "table2_col2.tex")

Y_VAR <- "lnxci"
X_VARS <- c("lnWiXwj_dind", "capital_atkap", "skill_athk", "lnLAiXlaj")

paper_values <- data.frame(
  term = paste0("z_", X_VARS),
  coef_paper = c(0.051, 0.11, 0.24, 0.19),
  se_paper = c(0.024, 0.062, 0.041, 0.142)
)

# Degrees-of-freedom correction for the standard errors (see Worksheet A.3)
SSC <- fixest::ssc(fixef.K = "full")


# ---- Functions --------------------------------------------------------------

load_sample <- function(path, vars) {
  readRDS(path) |>
    filter(if_all(all_of(vars), ~ !is.na(.x)))
}

standardize <- function(df, vars) {
  df |>
    mutate(across(all_of(vars), \(x) as.numeric(scale(x)), .names = "z_{.col}"))
}

estimate_model <- function(df) {
  rhs <- paste0("z_", X_VARS, collapse = " + ")
  fml <- as.formula(paste0("z_", Y_VAR, " ~ ", rhs, " | iso + io1997"))
  feols(fml, data = df, fixef.rm = "none", vcov = ~ iso + io1997, ssc = SSC)
}


# ---- Main -------------------------------------------------------------------

all_vars <- c(Y_VAR, X_VARS)
trade <- load_sample(PATH_DATA, all_vars) |> standardize(all_vars)

cat("Observations:", nrow(trade), "| countries:", n_distinct(trade$iso),
    "| industries:", n_distinct(trade$io1997), "\n")

model <- estimate_model(trade)

comparison <- data.frame(
  term = names(coef(model)),
  coef = unname(coef(model)),
  se = unname(se(model))
) |>
  left_join(paper_values, by = "term")
print(comparison, digits = 3)

dir.create(dirname(PATH_TABLE), showWarnings = FALSE, recursive = TRUE)
LABELS <- c(
  z_lnxci = "Log exports",
  z_lnWiXwj_dind = "Water interaction",
  z_capital_atkap = "Capital interaction",
  z_skill_athk = "Skilled labor interaction",
  z_lnLAiXlaj = "Land interaction"
)
etable(model, dict = LABELS, tex = TRUE, file = PATH_TABLE, replace = TRUE)