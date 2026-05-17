#!/usr/bin/env Rscript

# Inventory and preliminary import for GYTS Philippines public-use files.
# Raw files are read from data_raw/gyts/ and are never modified.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/02_import_gyts.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)
root <- repo_root(script_file)
ensure_output_dirs(root)

raw_dir <- file.path(root, "data_raw", "gyts")
files <- list.files(raw_dir, pattern = "[.]csv$", full.names = TRUE, ignore.case = TRUE)

if (!length(files)) {
  message("No GYTS CSV files found in data_raw/gyts/.")
  quit(save = "no", status = 0)
}

candidates <- list(
  student_id = c("student_id"),
  weight = c("finalwgt", "final_wgt", "weight"),
  strata = c("stratum", "strata"),
  psu = c("psu"),
  age = c("cr1"),
  sex = c("cr2"),
  grade = c("phr3", "cr3"),
  school_type = c("phr4"),
  spending_money = c("phr5", "phr9"),
  ever_cigarette = c("cr5"),
  age_first_cigarette = c("cr6", "phr6"),
  current_cigarette_days = c("cr7", "cr10"),
  cigarettes_per_day = c("cr8", "phr8"),
  ever_other_tobacco = c("cr9", "or9"),
  current_other_tobacco_days = c("cr10", "cr12"),
  ever_smokeless = c("cr13"),
  current_smokeless_days = c("cr14"),
  heard_ecigarette = c("elr1"),
  ever_ecigarette = c("phr20", "phr57"),
  current_ecigarette_days = c("elr2"),
  ecigarette_reason = c("phr21"),
  want_stop_smoking = c("cr15"),
  quit_attempt_12m = c("cr16", "phr34"),
  received_quit_help = c("cr18", "phr38"),
  source_cigarettes = c("cr26"),
  refused_sale_age = c("cr27"),
  bought_last_time = c("cr28"),
  perceived_pack_cost = c("phr43")
)

dict <- make_dictionary(
  files,
  "GYTS",
  file.path(root, "data_processed", "crosswalks", "gyts_column_dictionary.csv")
)
crosswalk <- candidate_report(
  files,
  "GYTS",
  candidates,
  file.path(root, "data_processed", "crosswalks", "gyts_candidate_crosswalk.csv")
)
prelim <- build_preliminary(files, "GYTS", candidates, "gyts_preliminary", root)

message_done("GYTS", prelim, nrow(dict))
