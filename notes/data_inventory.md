# Data Inventory

Updated: 2026-05-17.

Raw files were copied from `/Users/esalvador/Downloads` into `data_raw/`. Raw file contents were not modified.

## GATS

Destination: `data_raw/gats/`

| Filename | Year | Unit | Source folder | Notes |
|---|---:|---|---|---|
| `PHILIPPINES_2009.csv` | 2009 | Adult respondent, age 15+ | `data_raw/gats/` | Has `caseid`, `gatsstrata`, `gatscluster`, `gatsweight`, `residence`, `age`, smoking and purchase modules. No obvious e-cigarette module. |
| `PHILIPPINES_2015.csv` | 2015 | Adult respondent, age 15+ | `data_raw/gats/` | Has `CASEID`, `region`, `residence`, GATS design variables, smoking module, e-cigarette variables `EC1`-`EC3`, purchase and price-response variables. |
| `PHL_GATS_2021_Public_use_16NOV2023.csv` | 2021 | Adult respondent, age 15+ | `data_raw/gats/` | Has `caseid`, `PROVINCE`, `StratumID`, GATS design variables, richer e-cigarette module `EC*`, HTP module `HTP*`, purchase and tax-stamp variables. |

Likely key variables: `B01` smoking status, `B06*`/`B08*` intensity, `B12` quit attempt, `F01*`/`F02` purchase quantity and cost, `EC*` vaping, `HTP*` heated tobacco.

Geography and weights: `region` appears in 2015; `PROVINCE` appears in 2021; all waves include `residence`, `gatsweight`, `gatsstrata`, and `gatscluster` or `psuid`.

Unclear fields: value labels and skip-pattern details need the official dictionaries/codebooks before final harmonization.

## GYTS

Destination: `data_raw/gyts/`

| Filename | Year | Unit | Source folder | Analytic role |
|---|---:|---|---|---|
| `PHILIPPINES_07.csv` | 2007 | School-going student | `data_raw/gyts/` | Keep for context; not a main analytic wave. |
| `PHILIPPINES_11.csv` | 2011 | School-going student | `data_raw/gyts/` | Main analytic wave. |
| `PHILIPPINES_15.csv` | 2015 | School-going student | `data_raw/gyts/` | Main analytic wave. |
| `PHILIPPINES_DATA_19.csv` | 2019 | School-going student | `data_raw/gyts/` | Main analytic wave; includes clear e-cigarette variables. |

Likely key variables: `CR1` age, `CR2` sex, `FinalWgt`, `Stratum`, `PSU`, cigarette variables around `CR5`-`CR18`, access variables around `CR26`-`CR28`, e-cigarette variables `ELR1`, `ELR2`, and `PHR20`/related 2019 items.

Geography and weights: public files include design variables and weights, but no obvious region/province field.

Unclear fields: 2007/2011 variable numbering differs from 2015/2019, so labels are needed before final comparable prevalence construction.

## FIES/LFS

Destination: `data_raw/fies/`

| Folder | Year | Unit | Key files | Notes |
|---|---:|---|---|---|
| `PHL-PSA-FIES-LFS-2009-PUF` | 2009 | Household/family plus LFS member fields in merged file | `FIES-LFS PUF 2009 Merged.csv`, metadata xlsx | Contains detailed tobacco items including `tbcco`, `cigrt`, `cigar`, `ottob`; has region/design/weight fields. |
| `PHL-PSA-FIES-LFS-2012-PUF` | 2012 | Household/family plus LFS member fields in merged file | `FIES-LFS PUF 2012 Merged.csv`, metadata xlsx | Contains `t_tobacco`, `t_alcohol`, `t_totex`, `toinc`, `rfact`, region/design fields. |
| `PHL-PSA-FIES-LFS-2015-PUF` | 2015 | Household/family plus LFS member fields in merged file | `FIES-LFS PUF 2015 Merged.csv`, metadata xlsx | Contains `tobacco`, `alcohol`, `totex`, `toinc`, `rfact`, `urb`, `rpsu`, and income decile fields. |
| `PHL-PSA-FIES-LFS-2018-PUF` | 2018 | Household summary and household members | household summary CSV, household members CSV, `.dat`, `.dcf`, metadata xlsx | Household summary contains `TOBACCO`, `ALCOHOL`, `TOTEX`, `TOINC`, region/province/design/weight variables. |
| `PHL-PSA-FIES-LFS-2021-PUF` | 2021 | Household summary and household members | household summary CSV, household members CSV, `.dat`, `.dcf`, metadata xlsx | Household summary contains `TOBACCO`, `ALCOHOL`, `TOTEX`, `TOINC`, region/province/design/weight variables. |

2015 status: downloaded and copied into `data_raw/fies/PHL-PSA-FIES-LFS-2015-PUF/` on 2026-05-18.

Smoking/vaping/expenditure: FIES has household tobacco expenditure but no individual smoking or vaping measures. No clear vape/HTP expenditure variable was identified in the inspected headers.

## CPI / Prices

Destination: `data_raw/prices/`

| Filename | Period | Unit | Source folder | Notes |
|---|---|---|---|---|
| `0012M4ACPI4.csv` | 1994-2011 file title; visible monthly columns begin at 2007 | Geography by commodity group by month | `data_raw/prices/` | Contains `Geolocation`, `Commodity Description`, monthly CPI columns. |
| `2M4ACPI1.csv` | 2012-2021 | Geography by commodity group by month | `data_raw/prices/` | Contains tobacco, alcohol, and aggregate alcoholic-beverages/tobacco CPI rows by geography. |

Likely key variables: geography, commodity description, monthly CPI columns, especially `Tobacco`, `Tobacco (ND)`, and aggregate alcoholic beverages/tobacco rows.

## Generated Outputs

Run:

```sh
Rscript scripts/01_import_gats.R
Rscript scripts/02_import_gyts.R
Rscript scripts/03_import_fies.R
Rscript scripts/04_build_policy_prices.R
```

Expected outputs:

| Folder | Files |
|---|---|
| `data_processed/analysis_ready/` | `gats_preliminary.*`, `gyts_preliminary.*`, `fies_preliminary_household.*`, `cpi_long.*` |
| `data_processed/crosswalks/` | dataset-specific `*_column_dictionary.csv` and `*_candidate_crosswalk.csv` |
