#!/usr/bin/env Rscript

# Inventory and reshape CPI files for policy/price inputs.
# Raw files are read from data_raw/prices/ and are never modified.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/04_build_policy_prices.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)
root <- repo_root(script_file)
ensure_output_dirs(root)

raw_dir <- file.path(root, "data_raw", "prices")
files <- list.files(raw_dir, pattern = "[.]csv$", full.names = TRUE, ignore.case = TRUE)

if (!length(files)) {
  message("No CPI CSV files found in data_raw/prices/.")
  quit(save = "no", status = 0)
}

candidates <- list(
  geography = c("geolocation"),
  commodity = c("commodity_description", "commodity description"),
  tobacco_cpi = c("tobacco", "tobacco_nd"),
  alcohol_tobacco_cpi = c("alcoholic_beverages_tobacco_and_other_vegetable_based_tobacco_products")
)

dict <- make_dictionary(
  files,
  "CPI",
  file.path(root, "data_processed", "crosswalks", "cpi_column_dictionary.csv"),
  skip = 1
)
crosswalk <- candidate_report(
  files,
  "CPI",
  candidates,
  file.path(root, "data_processed", "crosswalks", "cpi_candidate_crosswalk.csv"),
  skip = 1
)

month_lookup <- setNames(sprintf("%02d", seq_along(month.abb)), month.abb)
rows <- lapply(files, function(path) {
  wide <- read_csv_checked(path, skip = 1)
  names(wide) <- gsub("Commodity Description", "commodity_description", names(wide), fixed = TRUE)
  names(wide) <- gsub("Geolocation", "geography", names(wide), fixed = TRUE)
  month_cols <- grep("^(19|20)[0-9]{2} [A-Z][a-z]{2}$", names(wide), value = TRUE)
  parts <- strsplit(month_cols, " ")
  do.call(rbind, lapply(seq_along(month_cols), function(i) {
    col <- month_cols[[i]]
    yr <- as.integer(parts[[i]][[1]])
    mo <- month_lookup[[parts[[i]][[2]]]]
    data.frame(
      dataset = "CPI",
      source_file = basename(path),
      source_folder = dirname(path),
      geography = wide$geography,
      commodity_description = trimws(wide$commodity_description),
      year = yr,
      month = as.integer(mo),
      date = as.Date(sprintf("%s-%s-01", yr, mo)),
      cpi = as_num(wide[[col]]),
      stringsAsFactors = FALSE
    )
  }))
})

cpi_long <- do.call(rbind, rows)
out_dir <- file.path(root, "data_processed", "analysis_ready")
saveRDS(cpi_long, file.path(out_dir, "cpi_long.rds"))
utils::write.csv(cpi_long, file.path(out_dir, "cpi_long.csv"), row.names = FALSE)

message_done("CPI", cpi_long, nrow(dict))
