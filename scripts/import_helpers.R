options(stringsAsFactors = FALSE)

repo_root <- function(script_file) {
  arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(arg)) script_file <- sub("^--file=", "", arg[[1]])
  root <- normalizePath(file.path(dirname(script_file), ".."), mustWork = FALSE)
  if (!dir.exists(file.path(root, "data_raw"))) root <- normalizePath(getwd(), mustWork = TRUE)
  root
}

ensure_output_dirs <- function(root) {
  dirs <- file.path(root, c("data_processed/analysis_ready", "data_processed/crosswalks"))
  invisible(lapply(dirs, dir.create, recursive = TRUE, showWarnings = FALSE))
}

clean_names <- function(x) {
  out <- tolower(trimws(x))
  out <- gsub("[^a-z0-9]+", "_", out)
  gsub("^_|_$", "", out)
}

infer_year <- function(path) {
  base <- basename(path)
  hit4 <- regmatches(base, regexpr("(19|20)[0-9]{2}", base))
  if (length(hit4) && nzchar(hit4)) return(as.integer(hit4))
  hit2 <- regmatches(base, regexpr("(^|_)(07|11|15|19)(_|[.])", base))
  if (!length(hit2) || !nzchar(hit2)) return(NA_integer_)
  yy <- as.integer(gsub("[^0-9]", "", hit2))
  if (yy <= 30) 2000L + yy else 1900L + yy
}

read_csv_checked <- function(path, nrows = -1, skip = 0) {
  utils::read.csv(
    path,
    nrows = nrows,
    skip = skip,
    check.names = FALSE,
    na.strings = c("", "NA", "N/A", "..")
  )
}

existing_col <- function(dat, candidates) {
  nms <- clean_names(names(dat))
  cand <- clean_names(candidates)
  hit <- cand[cand %in% nms]
  if (!length(hit)) return(NA_character_)
  names(dat)[match(hit[[1]], nms)]
}

pull_existing <- function(dat, candidates, default = NA) {
  hit <- existing_col(dat, candidates)
  if (is.na(hit)) return(rep(default, nrow(dat)))
  dat[[hit]]
}

as_num <- function(x) suppressWarnings(as.numeric(as.character(x)))

detect_domains <- function(variable) {
  v <- clean_names(variable)
  domains <- character()
  if (grepl("weight|wgt|rfact|bweight|finalwgt|pwgt", v)) domains <- c(domains, "weight")
  if (grepl("strat|cluster|psu|rpsu|rep|route|domain", v)) domains <- c(domains, "design")
  if (grepl("region|regn|prov|province|rprov|urb|residence|geo", v)) domains <- c(domains, "geography")
  if (grepl("^b0|^b1|smok|cig|tobacco|tbcco|tbco|t_tobacco|ctobc|ktobc|cigrt|cigar|ottob|current_cig", v)) domains <- c(domains, "smoking_tobacco")
  if (grepl("^ec|^elr|vape|e_cig|ecig|^htp", v)) domains <- c(domains, "vaping_htp")
  if (grepl("tobacco|tbcco|tbco|t_tobacco|ctobc|ktobc|cigrt|cigar|ottob|alcohol", v)) domains <- c(domains, "tobacco_or_alcohol_expenditure")
  if (grepl("price|cost|cpi|f02|phr43", v)) domains <- c(domains, "price")
  if (grepl("age|sex|educ|grade|income|toinc|totex|fsize|pcinc", v)) domains <- c(domains, "demographics_income")
  if (!length(domains)) "other" else paste(unique(domains), collapse = ";")
}

make_dictionary <- function(files, dataset, out_file, skip = 0) {
  rows <- lapply(files, function(path) {
    dat0 <- read_csv_checked(path, nrows = 0, skip = skip)
    sample <- read_csv_checked(path, nrows = 500, skip = skip)
    data.frame(
      dataset = dataset,
      source_file = basename(path),
      source_folder = dirname(path),
      year = infer_year(path),
      variable = names(dat0),
      clean_variable = clean_names(names(dat0)),
      sample_class = vapply(sample, function(x) paste(class(x), collapse = ";"), character(1)),
      domain_flag = vapply(names(dat0), detect_domains, character(1)),
      stringsAsFactors = FALSE
    )
  })
  out <- do.call(rbind, rows)
  utils::write.csv(out, out_file, row.names = FALSE)
  out
}

candidate_report <- function(files, dataset, candidates, out_file, skip = 0) {
  rows <- lapply(files, function(path) {
    dat0 <- read_csv_checked(path, nrows = 0, skip = skip)
    data.frame(
      dataset = dataset,
      source_file = basename(path),
      source_folder = dirname(path),
      year = infer_year(path),
      concept = names(candidates),
      matched_variable = vapply(candidates, function(x) existing_col(dat0, x), character(1)),
      candidate_variables = vapply(candidates, paste, collapse = "; ", character(1)),
      stringsAsFactors = FALSE
    )
  })
  out <- do.call(rbind, rows)
  utils::write.csv(out, out_file, row.names = FALSE)
  out
}

build_preliminary <- function(files, dataset, candidates, out_stem, root, skip = 0) {
  rows <- lapply(files, function(path) {
    dat <- read_csv_checked(path, skip = skip)
    out <- data.frame(
      dataset = dataset,
      year = infer_year(path),
      source_file = basename(path),
      source_folder = dirname(path),
      row_id = seq_len(nrow(dat)),
      stringsAsFactors = FALSE
    )
    for (nm in names(candidates)) out[[nm]] <- pull_existing(dat, candidates[[nm]])
    out
  })
  out <- do.call(rbind, rows)
  out_dir <- file.path(root, "data_processed", "analysis_ready")
  saveRDS(out, file.path(out_dir, paste0(out_stem, ".rds")))
  utils::write.csv(out, file.path(out_dir, paste0(out_stem, ".csv")), row.names = FALSE)
  out
}

message_done <- function(label, rows, dict_rows) {
  message(sprintf("%s: wrote %s preliminary rows and %s dictionary rows.", label, nrow(rows), dict_rows))
}
