#!/usr/bin/env Rscript

# Inventory and preliminary import for GATS Philippines public-use files.
# Raw files are read from data_raw/gats/ and are never modified.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/01_import_gats.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)
root <- repo_root(script_file)
ensure_output_dirs(root)

raw_dir <- file.path(root, "data_raw", "gats")
files <- list.files(raw_dir, pattern = "[.]csv$", full.names = TRUE, ignore.case = TRUE)

if (!length(files)) {
  message("No GATS CSV files found in data_raw/gats/.")
  quit(save = "no", status = 0)
}

candidates <- list(
  respondent_id = c("caseid", "fiid", "selectee"),
  age = c("age", "a03"),
  sex = c("a01", "sex"),
  education = c("a04"),
  work_status = c("a05"),
  income_category = c("aa06", "aa6"),
  region = c("region"),
  province = c("province"),
  residence = c("residence"),
  weight = c("gatsweight"),
  strata = c("gatsstrata", "stratumid"),
  psu = c("gatscluster", "psuid"),
  smoking_status = c("b01"),
  current_smoker_intensity_daily = c("b06a"),
  current_smoker_intensity_weekly = c("b08a", "b08"),
  quit_attempt_12m = c("b12"),
  heard_ecigarette = c("ec1"),
  current_ecigarette = c("ec2"),
  ever_ecigarette = c("ec3"),
  ecigarette_spend_30d = c("ec11"),
  heard_htp = c("htp1"),
  current_htp = c("htp2"),
  ever_htp = c("htp3"),
  last_purchase_unit = c("f01a", "f01c"),
  last_purchase_cigarettes = c("f01bcig"),
  last_purchase_packs = c("f01bpack"),
  last_purchase_cartons = c("f01bcart"),
  last_purchase_cost = c("f02"),
  last_purchase_brand = c("f03", "f03a"),
  purchase_source = c("f04", "f04a"),
  price_response_tax = c("ff2", "ff3a", "ff4", "ff5", "ff6"),
  tax_stamp = c("cp01x2", "cp04")
)

dict <- make_dictionary(
  files,
  "GATS",
  file.path(root, "data_processed", "crosswalks", "gats_column_dictionary.csv")
)
crosswalk <- candidate_report(
  files,
  "GATS",
  candidates,
  file.path(root, "data_processed", "crosswalks", "gats_candidate_crosswalk.csv")
)
prelim <- build_preliminary(files, "GATS", candidates, "gats_preliminary", root)

message_done("GATS", prelim, nrow(dict))
