#!/usr/bin/env Rscript

# Extract variable labels and value-set text from downloaded documentation.
# Inputs are raw documentation files under data_raw/ and outputs are lightweight
# CSV crosswalks under data_processed/crosswalks/.

script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_file <- if (length(script_arg)) sub("^--file=", "", script_arg[[1]]) else "scripts/06_extract_data_dictionaries.R"
helper <- file.path(dirname(script_file), "import_helpers.R")
if (!file.exists(helper)) helper <- file.path(getwd(), "scripts", "import_helpers.R")
source(helper)

root <- repo_root(script_file)
ensure_output_dirs(root)
crosswalk_dir <- file.path(root, "data_processed", "crosswalks")

need_package <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    stop("Package '", pkg, "' is required for dictionary extraction.", call. = FALSE)
  }
}

extract_year_from_text <- function(x) {
  out <- regmatches(x, regexpr("(19|20)[0-9]{2}", x))
  ifelse(length(out) && nzchar(out), as.integer(out), NA_integer_)
}

extract_pdf_variables <- function(files, dataset) {
  need_package("pdftools")
  rows <- lapply(files, function(path) {
    txt <- pdftools::pdf_text(path)
    lines <- unlist(strsplit(txt, "\n", fixed = TRUE), use.names = FALSE)
    lines <- gsub("[[:space:]]+", " ", lines)
    lines <- trimws(gsub("\uf107|||©", "", lines))
    lines <- lines[nzchar(lines)]
    hit <- grepl("^[A-Za-z][A-Za-z0-9_]{1,24} [A-Za-z0-9(]", lines)
    cand <- lines[hit]
    var <- sub("^([A-Za-z][A-Za-z0-9_]{1,24}) .*$", "\\1", cand)
    lab <- trimws(sub("^[A-Za-z][A-Za-z0-9_]{1,24} ", "", cand))
    keep <- !tolower(var) %in% c("home", "search", "data", "variables", "cases", "created", "last", "page", "downloads", "metadata")
    data.frame(
      dataset = dataset,
      year = extract_year_from_text(basename(path)),
      documentation_file = basename(path),
      variable = var[keep],
      clean_variable = clean_names(var[keep]),
      label = lab[keep],
      source_type = "pdf_variable_list",
      stringsAsFactors = FALSE
    )
  })
  out <- unique(do.call(rbind, rows))
  out[order(out$dataset, out$year, out$documentation_file, out$variable), ]
}

infer_doc_year <- function(path) {
  base <- basename(path)
  if (grepl("2021", base)) return(2021L)
  if (grepl("2019", base)) return(2019L)
  if (grepl("2015", base)) return(2015L)
  if (grepl("2009|26Apr2011", base)) return(2009L)
  if (grepl("2011|20121029", base)) return(2011L)
  extract_year_from_text(base)
}

extract_gats_codebook_values <- function(files) {
  need_package("pdftools")
  rows <- list()
  for (path in files) {
    txt <- pdftools::pdf_text(path)
    lines <- unlist(strsplit(txt, "\n", fixed = TRUE), use.names = FALSE)
    lines <- gsub("[[:space:]]+", " ", lines)
    lines <- trimws(lines)
    current <- NA_character_
    question <- NA_character_
    for (line in lines) {
      header <- regexec("^(Question:[[:space:]]*)?([A-Za-z][A-Za-z0-9_]{1,20})[[:space:]]+(Type[[:space:]]*=|Type[[:space:]])", line)
      h <- regmatches(line, header)[[1]]
      if (length(h)) {
        current <- h[[3]]
        question <- NA_character_
        next
      }
      if (!is.na(current) && is.na(question) && nzchar(line) &&
          !grepl("^(Value|Summary|Minimum|Maximum|Valid|Blank|Total|Missing|Global Adult|Page|[0-9]+[[:space:]]*\\|)", line)) {
        question <- line
      }
      value_row <- regexec("^(-?[0-9]+|Blank)[[:space:]]+(.+?)[[:space:]]+([0-9,]+|[.])([[:space:]]+[0-9.]+%?)?([[:space:]]+[0-9.]+%?)?$", line)
      v <- regmatches(line, value_row)[[1]]
      if (!is.na(current) && length(v)) {
        rows[[length(rows) + 1]] <- data.frame(
          dataset = "GATS",
          year = infer_doc_year(path),
          documentation_file = basename(path),
          variable = current,
          clean_variable = clean_names(current),
          question = question,
          value_code = v[[2]],
          value_label = trimws(gsub("[.]{2,}.*$", "", v[[3]])),
          count_or_summary_value = gsub(",", "", v[[4]]),
          source_type = "pdf_codebook_value_table",
          stringsAsFactors = FALSE
        )
        next
      }
      summary_row <- regexec("^(-?[0-9]+)[[:space:]]*[(](.+?)[)][[:space:].]*([0-9,]+)$", line)
      s <- regmatches(line, summary_row)[[1]]
      if (!is.na(current) && length(s)) {
        rows[[length(rows) + 1]] <- data.frame(
          dataset = "GATS",
          year = infer_doc_year(path),
          documentation_file = basename(path),
          variable = current,
          clean_variable = clean_names(current),
          question = question,
          value_code = s[[2]],
          value_label = trimws(s[[3]]),
          count_or_summary_value = gsub(",", "", s[[4]]),
          source_type = "pdf_codebook_summary_code",
          stringsAsFactors = FALSE
        )
      }
    }
  }
  if (!length(rows)) return(data.frame())
  unique(do.call(rbind, rows))
}

extract_fies_dictionary <- function(files) {
  need_package("readxl")
  rows <- list()
  values <- list()
  for (path in files) {
    sheets <- readxl::excel_sheets(path)
    dict_sheet <- sheets[grepl("dict|dictionary|names", sheets, ignore.case = TRUE)][[1]]
    value_sheet <- sheets[grepl("value", sheets, ignore.case = TRUE)][[1]]

    dict <- as.data.frame(readxl::read_excel(path, sheet = dict_sheet, col_names = TRUE, .name_repair = "minimal"), stringsAsFactors = FALSE)
    if (ncol(dict) >= 6) {
      var <- trimws(as.character(dict[[5]]))
      lab <- trimws(as.character(dict[[6]]))
      keep <- nzchar(var) & !is.na(var) & nzchar(lab) & !is.na(lab)
      rows[[length(rows) + 1]] <- data.frame(
        dataset = "FIES/LFS",
        year = extract_year_from_text(basename(path)),
        documentation_file = basename(path),
        variable = var[keep],
        clean_variable = clean_names(var[keep]),
        label = lab[keep],
        source_type = "xlsx_dictionary",
        stringsAsFactors = FALSE
      )
    }

    vals <- as.data.frame(readxl::read_excel(path, sheet = value_sheet, col_names = TRUE, .name_repair = "minimal"), stringsAsFactors = FALSE)
    if (ncol(vals) >= 4) {
      value_label <- trimws(as.character(vals[[3]]))
      value_code <- trimws(as.character(vals[[4]]))
      keep <- nzchar(value_label) & !is.na(value_label) & nzchar(value_code) & !is.na(value_code)
      values[[length(values) + 1]] <- data.frame(
        dataset = "FIES/LFS",
        year = extract_year_from_text(basename(path)),
        documentation_file = basename(path),
        valueset_name = names(vals)[[1]],
        value_code = value_code[keep],
        value_label = value_label[keep],
        source_type = "xlsx_valueset",
        stringsAsFactors = FALSE
      )
    }
  }
  list(
    variables = unique(do.call(rbind, rows)),
    values = unique(do.call(rbind, values))
  )
}

review_candidates <- function(candidate_file, dictionary, dataset) {
  if (!file.exists(candidate_file) || !nrow(dictionary)) return(NULL)
  cand <- utils::read.csv(candidate_file, check.names = FALSE)
  cand <- cand[cand$dataset == dataset, ]
  cand$matched_clean_variable <- clean_names(cand$matched_variable)
  dict_key <- dictionary[, c("year", "clean_variable", "label", "documentation_file")]
  names(dict_key)[names(dict_key) == "clean_variable"] <- "matched_clean_variable"
  out <- merge(cand, dict_key, by = c("year", "matched_clean_variable"), all.x = TRUE)
  out$dictionary_status <- ifelse(
    is.na(out$matched_variable) | out$matched_variable == "",
    "no_candidate_variable",
    ifelse(is.na(out$label) | out$label == "", "candidate_not_found_in_dictionary_extract", "candidate_label_extracted")
  )
  out[, c("dataset", "year", "source_file", "concept", "matched_variable", "label", "documentation_file", "dictionary_status")]
}

doc_dir <- file.path(root, "data_raw", "documentation")
gats_files <- list.files(file.path(doc_dir, "gats"), pattern = "[.]pdf$", full.names = TRUE, ignore.case = TRUE)
gats_codebook_files <- gats_files[grepl("codebook|pub_26Apr2011", basename(gats_files), ignore.case = TRUE)]
gyts_files <- list.files(file.path(doc_dir, "gyts"), pattern = "[.]pdf$", full.names = TRUE, ignore.case = TRUE)
fies_files <- list.files(file.path(root, "data_raw", "fies"), pattern = "metadata.*[.]xlsx$", full.names = TRUE, recursive = TRUE, ignore.case = TRUE)

gats_vars <- extract_pdf_variables(gats_files, "GATS")
gats_values <- extract_gats_codebook_values(gats_codebook_files)
gyts_vars <- extract_pdf_variables(gyts_files, "GYTS")
fies_extract <- extract_fies_dictionary(fies_files)
fies_vars <- fies_extract$variables
fies_values <- fies_extract$values

utils::write.csv(gats_vars, file.path(crosswalk_dir, "dictionary_extracted_gats_variables.csv"), row.names = FALSE)
utils::write.csv(gats_values, file.path(crosswalk_dir, "dictionary_extracted_gats_codebook_values.csv"), row.names = FALSE)
utils::write.csv(gyts_vars, file.path(crosswalk_dir, "dictionary_extracted_gyts_variables.csv"), row.names = FALSE)
utils::write.csv(fies_vars, file.path(crosswalk_dir, "dictionary_extracted_fies_variables.csv"), row.names = FALSE)
utils::write.csv(fies_values, file.path(crosswalk_dir, "dictionary_extracted_fies_valuesets.csv"), row.names = FALSE)

candidate_review <- do.call(rbind, list(
  review_candidates(file.path(crosswalk_dir, "gats_candidate_crosswalk.csv"), gats_vars, "GATS"),
  review_candidates(file.path(crosswalk_dir, "gyts_candidate_crosswalk.csv"), gyts_vars, "GYTS"),
  review_candidates(file.path(crosswalk_dir, "fies_candidate_crosswalk.csv"), fies_vars, "FIES/LFS")
))
utils::write.csv(candidate_review, file.path(crosswalk_dir, "dictionary_candidate_review.csv"), row.names = FALSE)

message("Dictionary extraction complete. Wrote extracted labels and candidate review tables.")
