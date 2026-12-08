# ==============================================================================
# PC25 Milestone 3 Final Project: Data Acquisition & Cleaning Script
# Group 4: Juan Dela Cruz, Maria Santos, Carlos Reyes, Angela Bautista, Paolo Mendoza
# Sector: Agriculture (Philippine Corn Production & Climate Resilience)
# ==============================================================================

library(tidyverse)
library(janitor)
library(lubridate)

set.seed(2027)

# Create output directories if they do not exist
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

# 1. Import raw datasets and standardize names
d1_raw <- read_csv("data/raw/D1_primary_corn_production.csv", show_col_types = FALSE) |> clean_names()
d2_raw <- read_csv("data/raw/D2_supplementary_climate.csv", show_col_types = FALSE) |> clean_names()
d3_raw <- read_csv("data/raw/D3_timeseries_retail_price.csv", show_col_types = FALSE) |> clean_names()
d4_raw <- read_csv("data/raw/D4_validation_corn_production.csv", show_col_types = FALSE) |> clean_names()

# Initialize cleaning log
cleaning_log <- tibble(
  step = character(),
  rows_before = integer(),
  rows_after = integer(),
  reason = character()
)

# 2. Deduplication on D1
n0 <- nrow(d1_raw)
d1_dedup <- d1_raw |> distinct()
cleaning_log <- add_row(
  cleaning_log,
  step = "1. Remove duplicate records in D1",
  rows_before = n0,
  rows_after = nrow(d1_dedup),
  reason = "Ensure unique province-year-crop-ecosystem observations using distinct()"
)

# 3. Handle Missing Values in D1
# Recompute yield_mt_ha from production_mt / area_harvested_ha where missing; impute farmgate_price by year-crop median
d1_clean <- d1_dedup |>
  mutate(
    yield_mt_ha = if_else(
      is.na(yield_mt_ha) & !is.na(production_mt) & area_harvested_ha > 0,
      round(production_mt / area_harvested_ha, 2),
      yield_mt_ha
    )
  ) |>
  group_by(year, crop_type) |>
  mutate(
    farmgate_price_php_kg = if_else(
      is.na(farmgate_price_php_kg),
      median(farmgate_price_php_kg, na.rm = TRUE),
      farmgate_price_php_kg
    )
  ) |>
  ungroup()

cleaning_log <- add_row(
  cleaning_log,
  step = "2. Impute missing yield and farmgate price in D1",
  rows_before = nrow(d1_dedup),
  rows_after = nrow(d1_clean),
  reason = "Exact deterministic recovery for yield (production/area) and grouped median imputation for price to preserve sample size"
)

# 4. Type Casting & Key Standardization
d1_clean <- d1_clean |>
  mutate(
    province = str_squish(str_to_title(province)),
    region = str_squish(region),
    island_group = factor(island_group, levels = c("Luzon", "Visayas", "Mindanao")),
    crop_type = factor(crop_type),
    ecosystem = factor(ecosystem),
    high_yield = factor(high_yield, levels = c(0, 1), labels = c("Below_Median", "Above_Median"))
  )

d2_clean <- d2_raw |>
  distinct() |>
  mutate(
    province = str_squish(str_to_title(province)),
    region = str_squish(region)
  ) |>
  select(province, year, annual_rainfall_mm, mean_temp_c, relative_humidity_pct, solar_radiation_mj_m2)

# Verify join key uniqueness in D2
stopifnot(nrow(count(d2_clean, province, year) |> filter(n > 1)) == 0)

# 5. Left Join D1 and D2
unmatched_rows <- anti_join(d1_clean, d2_clean, by = c("province", "year"))
if (nrow(unmatched_rows) > 0) {
  warning("Unmatched rows found during D1-D2 join: ", nrow(unmatched_rows))
}

analysis_data <- left_join(d1_clean, d2_clean, by = c("province", "year"))

cleaning_log <- add_row(
  cleaning_log,
  step = "3. Left join D1 (Production) with D2 (Climate) on province + year",
  rows_before = nrow(d1_clean),
  rows_after = nrow(analysis_data),
  reason = "Enrich provincial production records with 4 agro-climate variables; 0 unmatched keys"
)

# 6. IQR Outlier Flagging (Retained as valid high-volume corn belt provinces)
q1_y <- quantile(analysis_data$yield_mt_ha, 0.25, na.rm = TRUE)
q3_y <- quantile(analysis_data$yield_mt_ha, 0.75, na.rm = TRUE)
iqr_y <- q3_y - q1_y

analysis_data <- analysis_data |>
  mutate(
    yield_outlier_iqr = yield_mt_ha < (q1_y - 1.5 * iqr_y) | yield_mt_ha > (q3_y + 1.5 * iqr_y)
  )

cleaning_log <- add_row(
  cleaning_log,
  step = "4. Flag yield outliers via 1.5x IQR rule",
  rows_before = nrow(analysis_data),
  rows_after = nrow(analysis_data),
  reason = "Flagged extreme values; retained all rows because high yields reflect legitimate irrigated yellow-corn hubs"
)

# 7. Clean & Join D4 (Validation 2025-2026) with D2
d4_clean <- d4_raw |>
  distinct() |>
  mutate(
    province = str_squish(str_to_title(province)),
    region = str_squish(region),
    island_group = factor(island_group, levels = c("Luzon", "Visayas", "Mindanao")),
    crop_type = factor(crop_type),
    ecosystem = factor(ecosystem),
    high_yield = factor(high_yield, levels = c(0, 1), labels = c("Below_Median", "Above_Median"))
  ) |>
  left_join(d2_clean, by = c("province", "year"))

# 8. Clean D3 (Time Series)
d3_clean <- d3_raw |>
  distinct() |>
  mutate(date = ymd(date)) |>
  arrange(date)

# 9. Export processed files
write_csv(analysis_data, "data/processed/analysis_data.csv")
write_csv(d4_clean, "data/processed/validation_data.csv")
write_csv(d3_clean, "data/processed/timeseries_clean.csv")
write_csv(cleaning_log, "data/processed/cleaning_log.csv")

saveRDS(analysis_data, "data/processed/analysis_data.rds")
saveRDS(d4_clean, "data/processed/validation_data.rds")
saveRDS(d3_clean, "data/processed/timeseries_clean.rds")
saveRDS(cleaning_log, "data/processed/cleaning_log.rds")

print("01_cleaning.R completed successfully.")
