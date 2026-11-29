# 03_figures.R
#
# Figure 1: share of world exports from water-abundant countries, by decile
#           of industry water intensity (replicates Figure 1 of Debaere 2014).
#
# Input:  data/processed/water_reg.rds   (from 01_prepare_data.R)
# Output: output/figures/figure1.pdf
#
# Run from the project root (open water-replication.Rproj so that here() works).

library(dplyr)
library(fixest)
library(ggplot2)
library(here)

# ---- Parameters -------------------------------------------------------------

PATH_DATA <- here("data", "processed", "water_reg.rds")
PATH_FIG1 <- here("output", "figures", "figure1.pdf")
PATH_FIG2 <- here("output", "figures", "figure2.pdf")

# Variables for Figure 1.
ABUNDANCE_VAR <- "renewable_p"
INTENSITY_VAR <- "di_win1_grbl"
N_DECILES <- 10
PAPER_MEDIAN <- 4924      # m3 per capita, from the note under Figure 1
PAPER_N_COUNTRIES <- 134


# ---- Functions: Figure 1 ----------------------------------------------------

load_trade <- function(path) {
  readRDS(path) |>
    select(iso, io1997, xci,
           abundance = all_of(ABUNDANCE_VAR),
           intensity = all_of(INTENSITY_VAR)) |>
    filter(!is.na(xci), !is.na(abundance), !is.na(intensity))
}

assign_groups <- function(df) {
  # Countries: above or below the median water endowment.
  # Industries: deciles of water intensity (one value per industry).
  cutoff <- df |>
    group_by(iso) |>
    summarise(abundance = first(abundance)) |>
    pull(abundance) |>
    median()
  
  deciles <- df |>
    group_by(io1997) |>
    summarise(intensity = first(intensity)) |>
    mutate(decile = ntile(intensity, N_DECILES)) |>
    select(io1997, decile)
  
  list(
    data = df |>
      mutate(abundant = abundance > cutoff) |>
      left_join(deciles, by = "io1997"),
    cutoff = cutoff
  )
}

compute_shares <- function(df) {
  df |>
    group_by(decile) |>
    summarise(share_abundant = sum(xci[abundant]) / sum(xci), .groups = "drop")
}

plot_shares <- function(shares) {
  ggplot(shares, aes(x = decile, y = share_abundant)) +
    geom_line() +
    geom_point() +
    scale_x_continuous(breaks = seq_len(N_DECILES)) +
    labs(
      x = "Decile of industry water intensity (1 = lowest)",
      y = "Share of world exports"
    ) +
    theme_minimal(base_size = 11)
}


# ---- Main: Figure 1 ---------------------------------------------------------

trade <- load_trade(PATH_DATA)
grouped <- assign_groups(trade)

cat("Countries:", n_distinct(grouped$data$iso), "| paper:", PAPER_N_COUNTRIES, "\n")
cat("Median water endowment (m3 per capita):", round(grouped$cutoff * 1000), "| paper:", PAPER_MEDIAN, "\n")

shares <- compute_shares(grouped$data)
print(shares)

dir.create(dirname(PATH_FIG1), showWarnings = FALSE, recursive = TRUE)
ggsave(PATH_FIG1, plot_shares(shares), width = 6, height = 4)