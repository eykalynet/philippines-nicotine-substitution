# Scripts

Suggested pipeline:

1. `00_setup.R`
2. `01_import_gats.R`
3. `02_import_gyts.R`
4. `03_import_fies.R`
5. `04_build_policy_prices.R`
6. `05_harmonize_measures.R`
7. `06_extract_data_dictionaries.R`
8. `10_descriptive_trends.R`
9. `20_reduced_form.R`
10. `30_structural_estimation.R`
11. `40_counterfactuals.R`

`05_harmonize_measures.R` is a validation step only. It writes descriptive
availability, missingness, prevalence, expenditure, and CPI trend checks before
any modeling scripts are run.

`06_extract_data_dictionaries.R` extracts labels from downloaded GATS/GYTS PDF
variable lists and FIES/LFS metadata spreadsheets, then joins those labels back
to candidate crosswalks for manual measurement review.
