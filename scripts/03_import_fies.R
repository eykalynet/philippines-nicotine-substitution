#!/usr/bin/env Rscript

# Inventory and preliminary import for FIES/LFS Philippines public-use files.
# Raw files are read from data_raw/fies/ and are never modified.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/03_import_fies.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)
root <- repo_root(script_file)
ensure_output_dirs(root)

raw_dir <- file.path(root, "data_raw", "fies")
all_csv <- list.files(raw_dir, pattern = "[.]csv$", full.names = TRUE, recursive = TRUE, ignore.case = TRUE)
household_csv <- all_csv[grepl("merged|household summary|hhld_summary", basename(all_csv), ignore.case = TRUE)]

if (!length(all_csv)) {
  message("No FIES/LFS CSV files found in data_raw/fies/.")
  quit(save = "no", status = 0)
}

candidates <- list(
  household_id = c("sequence_no", "hhid", "household_id"),
  region = c("w_regn", "region", "regn"),
  province = c("w_prov", "rprov", "province", "prov"),
  urban_rural = c("urb", "w_urb2", "urban_rural"),
  psu = c("rpsu", "psu", "w_psu"),
  strata = c("stratum", "rstr", "w_str2", "estrata"),
  replicate = c("rep", "w_rep"),
  weight = c("rfact", "hhowgt", "wfiesind"),
  base_weight = c("bweight"),
  family_size = c("fsize"),
  total_income = c("toinc"),
  per_capita_income = c("pcinc", "natpc"),
  total_expenditure = c("totex", "t_totex"),
  total_disbursement = c("totdis", "t_totdis"),
  tobacco_expenditure = c("tobacco", "t_tobacco", "tbcco", "ctobc"),
  cigarette_expenditure = c("cigrt", "ccgrt"),
  cigar_expenditure = c("cigar", "ccgar"),
  other_tobacco_expenditure = c("ottob", "cotob"),
  alcohol_expenditure = c("alcohol", "t_alcohol", "albev", "calcb"),
  national_income_decile = c("npcinc", "natdc"),
  regional_income_decile = c("rpcinc", "regdc"),
  domain_income_decile = c("ppcinc"),
  head_sex = c("hs001001_sex", "z2011_h_sex", "sex"),
  head_age = c("hs001002_age", "z2021_h_age", "age"),
  head_education = c("hs001004_hgc", "z2041_h_educ", "hgc"),
  head_job = c("hs001005_job", "z2051_h_has_job", "job")
)

dict <- make_dictionary(
  all_csv,
  "FIES/LFS",
  file.path(root, "data_processed", "crosswalks", "fies_column_dictionary.csv")
)
crosswalk <- candidate_report(
  all_csv,
  "FIES/LFS",
  candidates,
  file.path(root, "data_processed", "crosswalks", "fies_candidate_crosswalk.csv")
)

if (!length(household_csv)) {
  message("No household-level FIES/LFS merged or summary CSV files found.")
  quit(save = "no", status = 0)
}

prelim <- build_preliminary(household_csv, "FIES/LFS", candidates, "fies_preliminary_household", root)
message_done("FIES/LFS", prelim, nrow(dict))
