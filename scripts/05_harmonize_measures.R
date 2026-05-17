#!/usr/bin/env Rscript

# Validated measurement pass, phase 1.
# This script creates conservative descriptive validation tables only. It does
# not estimate models and does not declare final harmonized variables.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/05_harmonize_measures.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)

root <- repo_root(script_file)
ensure_output_dirs(root)
validation_dir <- file.path(root, "data_processed", "validation")
dir.create(validation_dir, recursive = TRUE, showWarnings = FALSE)

analysis_dir <- file.path(root, "data_processed", "analysis_ready")
crosswalk_dir <- file.path(root, "data_processed", "crosswalks")

read_processed <- function(stem) {
  rds <- file.path(analysis_dir, paste0(stem, ".rds"))
  csv <- file.path(analysis_dir, paste0(stem, ".csv"))
  if (file.exists(rds)) return(readRDS(rds))
  if (file.exists(csv)) return(utils::read.csv(csv, check.names = FALSE))
  stop("Missing processed input for ", stem, ". Run scripts/01-04 first.", call. = FALSE)
}

is_missing_code <- function(x) {
  z <- trimws(as.character(x))
  is.na(x) | z == "" | z %in% c("-9", "-8", "-7", "7", "9", "77", "88", "99")
}

clean_numeric <- function(x) {
  out <- as_num(x)
  out[is_missing_code(x)] <- NA_real_
  out
}

clean_gats_count <- function(x, extra_missing = c(888, 999)) {
  out <- clean_numeric(x)
  out[out %in% extra_missing] <- NA_real_
  out
}

clean_gats_cost <- function(x) {
  out <- clean_numeric(x)
  out[out %in% c(99999)] <- NA_real_
  out
}

tentative_binary <- function(x, yes_codes, no_codes = character()) {
  z <- trimws(as.character(x))
  out <- rep(NA_real_, length(z))
  out[z %in% as.character(yes_codes)] <- 1
  out[z %in% as.character(no_codes)] <- 0
  out[is_missing_code(x)] <- NA_real_
  out
}

weighted_mean <- function(x, w) {
  ok <- !is.na(x) & !is.na(w) & w > 0
  if (!any(ok)) return(NA_real_)
  sum(x[ok] * w[ok]) / sum(w[ok])
}

weighted_quantile <- function(x, w, prob = 0.5) {
  ok <- !is.na(x) & !is.na(w) & w > 0
  if (!any(ok)) return(NA_real_)
  x <- x[ok]
  w <- w[ok]
  ord <- order(x)
  x <- x[ord]
  w <- w[ord]
  x[which(cumsum(w) / sum(w) >= prob)[[1]]]
}

summarise_binary <- function(dat, dataset, measure, x, w, note) {
  split_key <- interaction(dat$year, dat$source_file, drop = TRUE, lex.order = TRUE)
  rows <- lapply(split(seq_len(nrow(dat)), split_key), function(idx) {
    val <- x[idx]
    wt <- w[idx]
    data.frame(
      dataset = dataset,
      year = dat$year[idx][[1]],
      source_file = dat$source_file[idx][[1]],
      measure = measure,
      n = length(idx),
      nonmissing = sum(!is.na(val)),
      numerator = sum(val == 1, na.rm = TRUE),
      unweighted_prevalence = ifelse(sum(!is.na(val)) > 0, mean(val, na.rm = TRUE), NA_real_),
      weighted_prevalence = weighted_mean(val, wt),
      weight_nonmissing = sum(!is.na(wt) & wt > 0),
      coding_note = note,
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
}

summarise_continuous <- function(dat, dataset, measure, x, w, note) {
  split_key <- interaction(dat$year, dat$source_file, drop = TRUE, lex.order = TRUE)
  rows <- lapply(split(seq_len(nrow(dat)), split_key), function(idx) {
    val <- x[idx]
    wt <- w[idx]
    data.frame(
      dataset = dataset,
      year = dat$year[idx][[1]],
      source_file = dat$source_file[idx][[1]],
      measure = measure,
      n = length(idx),
      nonmissing = sum(!is.na(val)),
      mean_unweighted = ifelse(sum(!is.na(val)) > 0, mean(val, na.rm = TRUE), NA_real_),
      median_unweighted = ifelse(sum(!is.na(val)) > 0, stats::median(val, na.rm = TRUE), NA_real_),
      mean_weighted = weighted_mean(val, wt),
      median_weighted = weighted_quantile(val, wt, 0.5),
      min = ifelse(sum(!is.na(val)) > 0, min(val, na.rm = TRUE), NA_real_),
      max = ifelse(sum(!is.na(val)) > 0, max(val, na.rm = TRUE), NA_real_),
      weight_nonmissing = sum(!is.na(wt) & wt > 0),
      coding_note = note,
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
}

row_counts <- function(dat, dataset) {
  rows <- aggregate(row_id ~ year + source_file, dat, length)
  names(rows)[names(rows) == "row_id"] <- "n_rows"
  rows$dataset <- dataset
  rows <- rows[, c("dataset", "year", "source_file", "n_rows")]
  rows[order(rows$dataset, rows$year, rows$source_file), ]
}

missingness <- function(dat, dataset) {
  vars <- setdiff(names(dat), c("dataset", "source_folder"))
  rows <- lapply(split(seq_len(nrow(dat)), interaction(dat$year, dat$source_file, drop = TRUE)), function(idx) {
    do.call(rbind, lapply(vars, function(v) {
      x <- dat[[v]][idx]
      miss <- is.na(x) | trimws(as.character(x)) == ""
      data.frame(
        dataset = dataset,
        year = dat$year[idx][[1]],
        source_file = dat$source_file[idx][[1]],
        variable = v,
        n = length(idx),
        missing = sum(miss),
        nonmissing = sum(!miss),
        missing_rate = mean(miss),
        distinct_nonmissing = length(unique(as.character(x[!miss]))),
        stringsAsFactors = FALSE
      )
    }))
  })
  do.call(rbind, rows)
}

availability_from_crosswalk <- function(path) {
  if (!file.exists(path)) return(NULL)
  x <- utils::read.csv(path, check.names = FALSE)
  data.frame(
    dataset = x$dataset,
    year = x$year,
    source_file = x$source_file,
    concept = x$concept,
    matched_variable = x$matched_variable,
    available = !is.na(x$matched_variable) & x$matched_variable != "",
    validation_status = ifelse(!is.na(x$matched_variable) & x$matched_variable != "", "candidate_found_needs_label_check", "not_found_in_preliminary_inventory"),
    stringsAsFactors = FALSE
  )
}

gats <- read_processed("gats_preliminary")
gyts <- read_processed("gyts_preliminary")
fies <- read_processed("fies_preliminary_household")
cpi <- read_processed("cpi_long")

gats_w <- clean_numeric(gats$weight)
gats_current_smoking <- tentative_binary(gats$smoking_status, yes_codes = c(1, 2), no_codes = 3)
gats_daily_smoking <- tentative_binary(gats$smoking_status, yes_codes = 1, no_codes = c(2, 3))
gats_current_vaping <- tentative_binary(gats$current_ecigarette, yes_codes = c(1, 2), no_codes = 3)
gats_current_htp <- tentative_binary(gats$current_htp, yes_codes = c(1, 2), no_codes = 3)

gyts_w <- clean_numeric(gyts$weight)
gyts_main <- gyts$year %in% c(2011, 2015, 2019)
gyts_current_cigarette <- tentative_binary(gyts$current_cigarette_days, yes_codes = 2:7, no_codes = 1)
gyts_current_vaping <- tentative_binary(gyts$current_ecigarette_days, yes_codes = 2:7, no_codes = 1)
gyts_dual_use <- ifelse(!is.na(gyts_current_cigarette) & !is.na(gyts_current_vaping), as.numeric(gyts_current_cigarette == 1 & gyts_current_vaping == 1), NA_real_)

prevalence_checks <- rbind(
  summarise_binary(gats, "GATS", "adult_current_smoking_tentative", gats_current_smoking, gats_w, "Tentative: B01 codes 1/2 current, 3 not current; confirm labels and missing codes."),
  summarise_binary(gats, "GATS", "adult_daily_smoking_tentative", gats_daily_smoking, gats_w, "Tentative: B01 code 1 daily, 2/3 not daily; confirm labels."),
  summarise_binary(gats, "GATS", "adult_current_vaping_tentative", gats_current_vaping, gats_w, "Tentative: current e-cigarette codes 1/2 current, 3 not current; unavailable in 2009."),
  summarise_binary(gats, "GATS", "adult_current_htp_tentative", gats_current_htp, gats_w, "Tentative: current HTP codes 1/2 current, 3 not current; currently found only in 2021."),
  summarise_binary(gyts[gyts_main, ], "GYTS", "youth_current_cigarette_tentative", gyts_current_cigarette[gyts_main], gyts_w[gyts_main], "Tentative main waves only: current-use day code 1 as zero days and 2-7 as any use; confirm by wave."),
  summarise_binary(gyts[gyts_main, ], "GYTS", "youth_current_vaping_tentative", gyts_current_vaping[gyts_main], gyts_w[gyts_main], "Tentative main waves only: current vaping day code 1 as zero days and 2-7 as any use; confirm by wave."),
  summarise_binary(gyts[gyts_main, ], "GYTS", "youth_cigarette_vape_dual_use_tentative", gyts_dual_use[gyts_main], gyts_w[gyts_main], "Tentative main waves only: both current cigarette and current vaping flags equal 1.")
)
prevalence_checks$validation_flag <- ""
high_youth_vape <- prevalence_checks$dataset == "GYTS" &
  prevalence_checks$measure == "youth_current_vaping_tentative" &
  !is.na(prevalence_checks$weighted_prevalence) &
  prevalence_checks$weighted_prevalence > 0.5
prevalence_checks$validation_flag[high_youth_vape] <- "implausibly_high_for_youth_vaping_check_variable_label"
prevalence_checks$coding_note[high_youth_vape] <- paste(
  prevalence_checks$coding_note[high_youth_vape],
  "Validation warning: this wave's candidate variable produces implausibly high current-vaping prevalence and should not be used until labels are verified."
)

gats_continuous_summaries <- rbind(
  summarise_continuous(gats, "GATS", "daily_cigarette_intensity_tentative", clean_gats_count(gats$current_smoker_intensity_daily), gats_w, "Codebook-informed continuous check; excludes 888 less-than-daily/weekly and refusal/missing codes where identified."),
  summarise_continuous(gats, "GATS", "weekly_cigarette_intensity_tentative", clean_gats_count(gats$current_smoker_intensity_weekly), gats_w, "Codebook-informed continuous check; excludes 888 less-than-daily/weekly and refusal/missing codes where identified."),
  summarise_continuous(gats, "GATS", "last_purchase_cost_tentative", clean_gats_cost(gats$last_purchase_cost), gats_w, "Codebook-informed purchase-cost check; excludes known don't-know/refused cost codes, keeps valid high peso amounts."),
  summarise_continuous(gats, "GATS", "last_purchase_cigarettes_tentative", clean_gats_count(gats$last_purchase_cigarettes, extra_missing = c(999)), gats_w, "Codebook-informed purchase-quantity ingredient; confirm unit coding and skip universe before unit-value construction."),
  summarise_continuous(gats, "GATS", "last_purchase_packs_tentative", clean_gats_count(gats$last_purchase_packs, extra_missing = c(999)), gats_w, "Codebook-informed purchase-quantity ingredient; confirm unit coding and skip universe before unit-value construction.")
)

fies$tobacco_expenditure_num <- clean_numeric(fies$tobacco_expenditure)
fies$total_expenditure_num <- clean_numeric(fies$total_expenditure)
fies$total_income_num <- clean_numeric(fies$total_income)
fies$weight_num <- clean_numeric(fies$weight)
fies$positive_tobacco_expenditure <- ifelse(!is.na(fies$tobacco_expenditure_num), as.numeric(fies$tobacco_expenditure_num > 0), NA_real_)
fies$tobacco_budget_share <- ifelse(!is.na(fies$tobacco_expenditure_num) & !is.na(fies$total_expenditure_num) & fies$total_expenditure_num > 0, fies$tobacco_expenditure_num / fies$total_expenditure_num, NA_real_)

fies_expenditure_summaries <- do.call(rbind, lapply(split(seq_len(nrow(fies)), interaction(fies$year, fies$source_file, drop = TRUE)), function(idx) {
  data.frame(
    dataset = "FIES/LFS",
    year = fies$year[idx][[1]],
    source_file = fies$source_file[idx][[1]],
    n = length(idx),
    tobacco_nonmissing = sum(!is.na(fies$tobacco_expenditure_num[idx])),
    positive_tobacco_share_unweighted = mean(fies$positive_tobacco_expenditure[idx], na.rm = TRUE),
    positive_tobacco_share_weighted = weighted_mean(fies$positive_tobacco_expenditure[idx], fies$weight_num[idx]),
    tobacco_expenditure_mean_unweighted = mean(fies$tobacco_expenditure_num[idx], na.rm = TRUE),
    tobacco_expenditure_mean_weighted = weighted_mean(fies$tobacco_expenditure_num[idx], fies$weight_num[idx]),
    tobacco_expenditure_median_weighted = weighted_quantile(fies$tobacco_expenditure_num[idx], fies$weight_num[idx], 0.5),
    tobacco_budget_share_mean_unweighted = mean(fies$tobacco_budget_share[idx], na.rm = TRUE),
    tobacco_budget_share_mean_weighted = weighted_mean(fies$tobacco_budget_share[idx], fies$weight_num[idx]),
    total_expenditure_mean_weighted = weighted_mean(fies$total_expenditure_num[idx], fies$weight_num[idx]),
    total_income_mean_weighted = weighted_mean(fies$total_income_num[idx], fies$weight_num[idx]),
    coding_note = "Preliminary household expenditure checks; confirm household uniqueness, reference periods, and tobacco item construction by wave.",
    stringsAsFactors = FALSE
  )
}))

fies_key_validation <- do.call(rbind, lapply(split(seq_len(nrow(fies)), interaction(fies$year, fies$source_file, drop = TRUE)), function(idx) {
  key <- trimws(as.character(fies$household_id[idx]))
  key_missing <- is.na(fies$household_id[idx]) | key == ""
  key_present <- key[!key_missing]
  key_tab <- table(key_present)
  data.frame(
    dataset = "FIES/LFS",
    year = fies$year[idx][[1]],
    source_file = fies$source_file[idx][[1]],
    key_variable = "sequence_no / SEQUENCE_NO",
    n_rows = length(idx),
    key_missing = sum(key_missing),
    unique_keys = length(key_tab),
    duplicated_keys = sum(key_tab > 1),
    max_rows_per_key = ifelse(length(key_tab), max(key_tab), NA_integer_),
    mean_rows_per_key = ifelse(length(key_tab), length(key_present) / length(key_tab), NA_real_),
    file_structure_flag = ifelse(
      length(key_tab) && max(key_tab) > 1,
      "household_key_repeated_within_file_check_member_or_visit_structure",
      "one_row_per_household_key_in_preliminary_file"
    ),
    coding_note = "FIES/LFS waves are repeated cross-sections. This checks within-file uniqueness of the household/family sequence key, not panel linkage across years.",
    stringsAsFactors = FALSE
  )
}))

cpi$commodity_clean <- clean_names(cpi$commodity_description)
cpi$commodity_group <- ifelse(
  grepl("^tobacco|tobacco_nd", cpi$commodity_clean),
  "tobacco_cpi",
  ifelse(grepl("alcoholic_beverages_tobacco", cpi$commodity_clean), "alcohol_tobacco_aggregate_cpi", NA_character_)
)
cpi_focus <- cpi[!is.na(cpi$commodity_group), ]
cpi_trend_checks <- aggregate(
  cpi ~ geography + commodity_description + commodity_group + year,
  cpi_focus,
  function(x) c(n_months = sum(!is.na(x)), annual_mean = mean(x, na.rm = TRUE), min = min(x, na.rm = TRUE), max = max(x, na.rm = TRUE))
)
cpi_trend_checks <- do.call(data.frame, cpi_trend_checks)
names(cpi_trend_checks) <- sub("^cpi[.]", "", names(cpi_trend_checks))
cpi_trend_checks$dataset <- "CPI"
cpi_trend_checks$coding_note <- "CPI trend check only; confirm commodity labels and base-year changes before merging across files."
cpi_trend_checks <- cpi_trend_checks[, c("dataset", "geography", "commodity_group", "commodity_description", "year", "n_months", "annual_mean", "min", "max", "coding_note")]

row_count_table <- rbind(
  row_counts(gats, "GATS"),
  row_counts(gyts, "GYTS"),
  row_counts(fies, "FIES/LFS"),
  data.frame(dataset = "CPI", year = aggregate(cpi ~ year + source_file, cpi, length)$year, source_file = aggregate(cpi ~ year + source_file, cpi, length)$source_file, n_rows = aggregate(cpi ~ year + source_file, cpi, length)$cpi)
)

missingness_table <- rbind(
  missingness(gats, "GATS"),
  missingness(gyts, "GYTS"),
  missingness(fies, "FIES/LFS")
)

measurement_availability <- do.call(rbind, list(
  availability_from_crosswalk(file.path(crosswalk_dir, "gats_candidate_crosswalk.csv")),
  availability_from_crosswalk(file.path(crosswalk_dir, "gyts_candidate_crosswalk.csv")),
  availability_from_crosswalk(file.path(crosswalk_dir, "fies_candidate_crosswalk.csv")),
  availability_from_crosswalk(file.path(crosswalk_dir, "cpi_candidate_crosswalk.csv"))
))

utils::write.csv(measurement_availability, file.path(crosswalk_dir, "measurement_availability.csv"), row.names = FALSE)
utils::write.csv(row_count_table, file.path(validation_dir, "row_counts.csv"), row.names = FALSE)
utils::write.csv(missingness_table, file.path(validation_dir, "missingness_by_variable.csv"), row.names = FALSE)
utils::write.csv(prevalence_checks, file.path(validation_dir, "prevalence_checks.csv"), row.names = FALSE)
utils::write.csv(gats_continuous_summaries, file.path(validation_dir, "continuous_measure_summaries.csv"), row.names = FALSE)
utils::write.csv(fies_key_validation, file.path(validation_dir, "fies_key_validation.csv"), row.names = FALSE)
utils::write.csv(fies_expenditure_summaries, file.path(validation_dir, "fies_expenditure_summaries.csv"), row.names = FALSE)
utils::write.csv(cpi_trend_checks, file.path(validation_dir, "cpi_trend_checks.csv"), row.names = FALSE)

message("Measurement validation pass complete. Wrote descriptive validation tables; no models estimated.")
