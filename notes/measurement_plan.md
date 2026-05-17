# Measurement Plan

Updated: 2026-05-18.

This plan moves the project from the raw-data inventory pass to a validated measurement pass. The goal is to verify comparable concepts before any modeling. The validation script should be treated as an audit aid: it creates conservative, tentative harmonized fields and descriptive checks, but final coding still requires confirmation against the official questionnaires, codebooks, and skip-pattern documentation.

## Scope

Use the existing preliminary imports:

- `data_processed/analysis_ready/gats_preliminary.*`
- `data_processed/analysis_ready/gyts_preliminary.*`
- `data_processed/analysis_ready/fies_preliminary_household.*`
- `data_processed/analysis_ready/cpi_long.*`

Use downloaded documentation stored under:

- `data_raw/documentation/gats/GATS 2009 Variables.pdf`
- `data_raw/documentation/gats/GATS 2015 Variables.pdf`
- `data_raw/documentation/gats/GATS 2021 Variables.pdf`
- `data_raw/documentation/gyts/GYTS 2011 Variables.pdf`
- `data_raw/documentation/gyts/GYTS 2015 Variables.pdf`
- `data_raw/documentation/gyts/GYTS 2019 Variables.pdf`
- `data_raw/documentation/gyts/GYTSWPRO2011 Philippines All Schools National Web Codebook 20121029_TAG508.pdf`
- FIES/LFS metadata dictionaries stored beside each raw FIES/LFS wave.

Create validation outputs with:

```sh
Rscript scripts/05_harmonize_measures.R
Rscript scripts/06_extract_data_dictionaries.R
```

Expected outputs:

| Folder | File | Purpose |
|---|---|---|
| `data_processed/crosswalks/` | `measurement_availability.csv` | Dataset, wave, and concept availability using current candidate variables. |
| `data_processed/crosswalks/` | `dictionary_extracted_*_variables.csv` | Variable labels extracted from downloaded GATS/GYTS/FIES documentation. |
| `data_processed/crosswalks/` | `dictionary_extracted_gats_codebook_values.csv` | GATS response-code/value labels extracted from downloaded codebooks. |
| `data_processed/crosswalks/` | `dictionary_extracted_fies_valuesets.csv` | FIES value-set labels extracted from metadata spreadsheets. |
| `data_processed/crosswalks/` | `dictionary_candidate_review.csv` | Candidate variables joined to extracted dictionary labels for manual review. |
| `data_processed/validation/` | `row_counts.csv` | Row counts by dataset, wave, and source file. |
| `data_processed/validation/` | `missingness_by_variable.csv` | Nonmissing, missing, distinct-value, and missing-rate checks for preliminary columns. |
| `data_processed/validation/` | `prevalence_checks.csv` | Tentative unweighted and weighted prevalence checks for tobacco/vape/HTP concepts. |
| `data_processed/validation/` | `continuous_measure_summaries.csv` | Tentative continuous checks for GATS cigarette intensity and purchase cost. |
| `data_processed/validation/` | `fies_key_validation.csv` | Within-file uniqueness checks for the FIES/LFS household/family sequence key. |
| `data_processed/validation/` | `fies_expenditure_summaries.csv` | Household tobacco expenditure, positive expenditure, budget share, and resource summaries. |
| `data_processed/validation/` | `cpi_trend_checks.csv` | Annual CPI checks for tobacco and aggregate alcohol/tobacco commodity rows. |

## Validation Priorities

### GATS

Priority concepts:

- Adult current smoking.
- Adult daily smoking.
- Cigarette intensity.
- Current vaping.
- Current heated tobacco product use.
- Tobacco purchase cost and unit-value ingredients.

Checks before final coding:

- Verify response labels for `B01`, `B06*`, `B08*`, `EC*`, `HTP*`, `F01*`, and `F02`.
- Codebooks added: GATS 2009, 2015, and 2021 codebooks now support response-code validation for core smoking, vaping, HTP, and purchase variables.
- Confirm whether negative values, `7`, `9`, `77`, and `99` represent skip, don't know, refusal, or valid categories by variable and wave.
- Confirm skip universes for purchase-cost variables, especially whether non-purchasers and non-smokers are excluded.
- Confirm weight, strata, and PSU variables by wave before variance estimation.
- Confirm subnational geography comparability: 2009 appears to lack clear region/province, 2015 has region, and 2021 has province.

### GYTS

Priority concepts:

- Youth current cigarette use.
- Youth current vaping.
- Cigarette/vape dual use.
- Quit attempts and quit-help variables.
- Access/refused-sale/source variables.

Main analytic waves are 2011, 2015, and 2019. The 2007 wave is retained for context.

Checks before final coding:

- Verify labels for `CR*`, `ELR*`, and Philippines-specific `PHR*` variables, especially because item numbering differs across waves.
- Confirm whether current-use day variables use `1 = 0 days` and higher categories for positive use in each wave.
- Confirm whether vaping measures are awareness, ever use, or past-30-day use by wave.
- 2015 dictionary check: `PHR58` is shisha awareness, not current vaping. Do not use it as a current e-cigarette measure.
- Confirm age/grade/sex coding and whether any values are special missing codes rather than substantive categories.
- Confirm public-use geography availability; no obvious region/province field is currently available.

### FIES/LFS

Priority concepts:

- Household tobacco expenditure.
- Positive household tobacco expenditure.
- Tobacco budget share.
- Total expenditure or income resources.
- Weights and geography.

Checks before final coding:

- Confirm whether 2009 tobacco total should use `tbcco` directly or a sum of `cigrt`, `cigar`, and `ottob`.
- Confirm wave-specific expenditure reference periods and whether categories are annualized.
- Use `sequence_no` / `SEQUENCE_NO` as the household/family sequence key. FIES/LFS waves are repeated cross-sections; the validation concern is within-file key uniqueness and row structure, not panel duplication across years.
- Confirm design variables before weighted variance estimation.
- Treat FIES as household expenditure data only; it does not measure individual smoking, vaping, or HTP behavior.

### CPI / Prices

Priority concepts:

- Tobacco CPI by geography, month, and year.
- Aggregate alcoholic-beverages/tobacco CPI by geography, month, and year.

Checks before final coding:

- Confirm commodity labels for `Tobacco`, `Tobacco (ND)`, and aggregate alcoholic-beverages/tobacco rows.
- Current check: `Tobacco` and `Tobacco (ND)` are numerically identical in the imported CPI rows. Treat them as one tobacco CPI concept and do not sum them.
- Confirm base-year changes across the 1994-2011 and 2012-2021 files before using CPI as a continuous price series.
- Treat CPI as a price-index input only. These files do not provide direct cigarette prices, vape prices, or excise-tax rates.

## Stop Rule

Do not estimate behavioral, reduced-form, structural, or counterfactual models until the validation tables have been reviewed and the final measurement crosswalk has been updated with confirmed labels, skip universes, geography, and missing-value codes.
