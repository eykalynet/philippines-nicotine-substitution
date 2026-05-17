# Data Acquisition Guide

This guide documents the raw data sources needed to assess whether the Philippines nicotine substitution project is empirically feasible. It is intentionally operational: where to obtain files, what formats to expect, what identifiers should be preserved, and what comparability problems must be checked before estimation.

## Directory Convention

Place raw files exactly as downloaded or received:

```text
data_raw/gats/
data_raw/gyts/
data_raw/fies/
data_raw/prices/
data_raw/policy/
```

Processed files should be generated only by scripts and saved to:

```text
data_processed/analysis_ready/
```

## GATS Philippines

### Waves

Target waves: 2009, 2015, 2021.

### Exact Sources

- PSA Data Archive GATS collection: https://psada.psa.gov.ph/catalog/GATS/about
- WHO NCD Microdata Repository, GATS 2009: https://extranet.who.int/ncdsmicrodata/index.php/catalog/254
- WHO NCD Microdata Repository, GATS 2015: https://extranet.who.int/ncdsmicrodata/index.php/catalog/study/PHL_2015_GATS_v01
- WHO NCD Microdata Repository, GATS 2021: https://extranet.who.int/ncdsmicrodata/index.php/catalog/956
- CDC/WHO/DOH/PSA 2009-2015-2021 comparison fact sheet: https://stacks.cdc.gov/view/cdc/148488
- 2021 country report PDF mirror: https://drupal.gtssacademy.org/sites/default/files/country_docs/2021-GATS-Country-Report.pdf

### Access

WHO NCD Microdata Repository generally provides direct public-use downloads after accepting terms. PSA Data Archive also lists downloadable documentation and microdata/database access. PSA terms require acknowledgement and prohibit re-identification or redistribution.

### Expected File Formats

Likely formats: `.zip` archives containing one or more public-use data files, often `.sav`, `.dta`, `.csv`, or fixed-format files plus codebooks. The 2021 WHO metadata identifies the public-use data file as `PHL_GATS_2021_Public_use_16NOV2023` with 18,466 cases and 453 variables.

### Sampling Structure

GATS is a nationally representative household survey of adults aged 15+. The PSA overview states 9,701 interviews in 2009 and 11,644 in 2015; GHDx reports 18,466 completed interviews for 2021. GATS uses multistage geographically clustered sampling.

### Geographic Identifiers

The 2021 public-use dictionary includes:

- `PROVINCE`
- `residence` / `U_R`
- `psuid`
- `StratumID`
- `gatsstrata`
- `gatscluster`

For 2009 and 2015, geography must be confirmed from the downloaded public-use files. At minimum expect national representativeness; region/province may be suppressed or recoded.

### Survey Weights and Design Variables

The 2021 public-use dictionary includes `gatsweight`, `gatsstrata`, and `gatscluster`. Preserve all design variables even if early descriptive work uses simple weighted estimates. Confirm equivalent names in 2009/2015 after download.

### Smoking and Vaping Variables

Core GATS smoking variables are consistently organized around:

- `B01`: current tobacco smoking, daily/less than daily/not at all.
- `B02`, `B03`: past daily/past smoking status.
- `B04`, `B05`: age/year started smoking or daily smoking.
- `B06*`, `B08*`: product-specific daily/weekly quantities.
- `B07`: time to first smoke after waking.
- `B09*`: time since stopping.
- `B12`/nearby cessation variables: quit attempts in past 12 months, to confirm by wave.

The 2021 public-use dictionary has substantially richer alternative nicotine measures:

- `EC1`: heard of e-cigarettes/vaping devices.
- `EC2`: current e-cigarette/vape use, daily/less than daily/not at all.
- `EC3`: ever e-cigarette/vape use.
- `EC4`: past daily e-cigarette/vape use.
- `EC5*`: duration/age at first vape.
- `EC6*`: reasons for use.
- `EC8`: flavor.
- `EC9`: device type.
- `EC11`: past-30-day spending on vaping products.
- `HTP1`: heard of heated tobacco.
- `HTP2`: current HTP use.
- `HTP3`: ever HTP use.
- `HTP4`, `HTP5*`: past daily/duration.

The 2015 country report confirms an e-cigarette module with `EC1` and current use. The 2009 repository notes optional modules may include e-cigarettes, but Philippine 2009 availability must be verified from the file.

### Tobacco Expenditure Variables

GATS has cigarette purchase questions rather than full household expenditure:

- `F01A`: unit purchased last time.
- `F01B*`: quantity purchased last time.
- `F01D*`: cigarettes per pack/carton/other unit.
- `F02`: total money paid for last purchase.
- `F03`: brand.
- `F04`: purchase location.
- `F05`-`F07`: filtered/light/menthol characteristics.
- 2021 also includes tax/price response items `FF2`-`FF6`.

These are useful for unit values and tax-response descriptives, but not ideal for total spending unless carefully converted.

### Naming Consistency and Comparability Issues

- GATS core tobacco variables are relatively stable, but optional e-cigarette/HTP modules differ sharply across waves.
- 2021 includes COVID-related cessation (`BB1`) and richer alternative product modules, creating a post-pandemic comparability issue.
- Purchase variables identify last purchase, not regular expenditure.
- Product-specific intensity must distinguish daily and non-daily smokers: daily counts use `B06*`; weekly counts use `B08*`.
- Province availability appears strong in 2021, but must be verified for 2009/2015 before committing to region/province-level designs.

## GYTS Philippines

### Waves

Target waves: 2011, 2015, 2019.

### Exact Sources

- WHO NCD Microdata Repository GYTS collection: https://extranet.who.int/ncdsmicrodata/index.php/catalog/GYTS
- WHO catalog entry for GYTS 2011 appears under `PHL_2011_GYTS_v01`.
- WHO NCD Microdata Repository, GYTS 2015: https://extranet.who.int/ncdsmicrodata/index.php/catalog/study/PHL_2015_GYTS_v01
- WHO NCD Microdata Repository, GYTS 2019: https://extranet.who.int/ncdsmicrodata/index.php/catalog/937
- GYTS 2011 fact sheet: https://cdn.who.int/media/docs/default-source/ncds/ncd-surveillance/data-reporting/philippines/philippines-national-gyts-2011-factsheet-%28ages-13-15%29_tag508.pdf
- GYTS 2015 country report: https://cdn.who.int/media/docs/default-source/ncds/ncd-surveillance/data-reporting/philippines/philippines_2015_finalgyts_countryreport.pdf
- GYTS 2019 fact sheet: https://www.who.int/publications/m/item/2019-gyts-fact-sheet-philippines

### Access

WHO NCD Microdata Repository provides public-use microdata subject to terms. The 2015 metadata states use is for non-commercial, not-for-profit public health purposes, requires acknowledgement, and asks users to share planned publications with WHO prior to publication.

### Expected File Formats

Likely `.zip` archive with public-use data in `.sav`, `.dta`, `.csv`, or delimited format plus codebook. The 2019 dictionary lists `PHILIPPINES_DATA_19`, 10,602 cases and 70 variables.

### Sampling Structure

GYTS is a nationally representative school-based survey of students in grades associated with ages 13-15. It uses a two-stage sample design: schools selected proportional to enrollment size, then classes selected randomly. All students in selected classes are eligible.

The 2015 metadata reports 8,789 eligible students completed the survey, 5,885 aged 13-15, with an overall response rate of 82.7%.

### Geographic Identifiers

The public 2019 dictionary includes `Stratum` and `PSU`, but no obvious region/province field. Published studies use broad covariates such as island group in some analyses, so a geography variable may exist in some restricted or recoded forms, but this must be verified in each raw file.

### Survey Weights and Design Variables

2019:

- `FinalWgt`
- `Stratum`
- `PSU`

2015:

- `finalwgt` is documented in the WHO variable pages.
- Confirm stratum/PSU names in the file.

2011:

- Confirm final weight, stratum, and PSU names after download.

### Smoking and Vaping Variables

The 2019 variable dictionary includes:

- `CR1`: age.
- `CR2`: sex.
- `PHR3`: grade/form.
- `PHR4`: private/public school.
- `PHR5`: average spending money per week.
- `CR5`: ever tried smoking.
- `CR6`: age first cigarette.
- `CR7`: smoked cigarettes past 30 days.
- `CR8`: cigarettes per day.
- `CR9`: tried other tobacco.
- `CR10`: used other tobacco past month.
- `CR13`: tried smokeless tobacco.
- `CR14`: smokeless tobacco past month.
- `ELR1`: heard of electronic cigarettes.
- `PHR20`: ever tried electronic cigarettes/vape.
- `ELR2`: used e-cigarettes in past 30 days.
- `CR15`-`CR18`: cessation and quitting variables.

The 2015 questionnaire includes optional country questions and e-cigarette content, but exact names must be verified. The 2011 public variable view includes smoking and cessation items such as `PHR33` and `PHR34`; e-cigarette items may be absent or non-comparable.

### Tobacco Expenditure Variables

GYTS does not provide household tobacco expenditure. It provides youth access and price perception:

- `CR26`: obtain cigarettes past 30 days.
- `CR27`: refused sale due to age.
- `CR28`: bought cigarettes last time.
- `PHR43`: perceived cost of a cigarette pack.
- `PHR5`: pocket/spending money.

### Naming Consistency and Comparability Issues

- Core smoking variables are relatively comparable; e-cigarette measures are much less comparable, especially before 2015.
- GYTS covers school-going youth only; it excludes out-of-school adolescents.
- 2019 is the first strong youth vaping wave for the Philippines; pre-reform substitution into vapes cannot be cleanly measured.
- No strong public subnational geography is visible in 2019 metadata, which limits geographic-price designs.

## FIES Philippines

### Waves

Target waves: 2009, 2012, 2015, 2018, 2021.

### Exact Sources

- PSA Data Archive FIES collection: https://psada.psa.gov.ph/catalog/FIES/about
- FIES 2009: https://psada.psa.gov.ph/catalog/39
- FIES 2012: https://psada.psa.gov.ph/catalog/38
- FIES 2021 Volume 1: https://psada.psa.gov.ph/catalog/317
- PSA FIES main statistics page: https://psa.gov.ph/statistics/income-expenditure/fies

For 2015 and 2018, use the PSA Data Archive FIES collection landing page and select the relevant wave; if the PUF is not directly downloadable, use the PSA data request form linked from the help center.

### Access

PSA Data Archive provides PUF metadata and, for many waves, downloadable microdata after terms. Some versions may require a request through PSA.

### Expected File Formats

PSA PUFs may be `.zip` archives containing `.csv`, `.dta`, `.sav`, `.dbf`, fixed-width, or database files plus codebooks. The 2021 PUF dictionary lists a single file `FIES_2021_V3.0` with 165,029 cases and 101 variables.

### Sampling Structure

FIES is a nationwide household/family survey. The 2009 metadata reports a national sample of about 51,000 households designed for national and regional estimates. The 2012 metadata reports about 50,000 households. The 2021 metadata reports a much larger design, approximately 174,000 sample households, using the 2013 Master Sample with two-stage cluster sampling.

### Geographic Identifiers

2021:

- `w_regn`: region.
- `w_prov`: province.
- `urb`: urban/rural.
- `rprov`: province recode.
- `rpsu`: PSU recode.

2009 and 2012:

- Regional identifiers are expected.
- Province may not be a sampling domain in 2009; verify exact PUF geography before province-level merging.

### Survey Weights and Design Variables

2021:

- `bweight`: base weight.
- `rfact`: final family weight.
- `rfact_pop`: population adjustment.
- `rpsu`: PSU recode.
- `rep`: replicate.

Earlier waves:

- Weight names differ; inspect codebook and use script candidate matching.

### Tobacco Expenditure Variables

2021 PUF variables include:

- `alcohol`: alcoholic beverages.
- `tobacco`: tobacco.
- `totex`: total expenditure.
- `toinc`: total income.
- `npcinc`, `rpcinc`, `ppcinc`: per-capita income deciles.

This is a major feasibility strength: tobacco expenditure appears separately from alcohol in the 2021 PUF. Confirm whether 2009/2012/2015/2018 contain separate `tobacco` variables or whether older classifications aggregate alcohol and tobacco.

### Vaping/HTP Variables

FIES is not a nicotine behavior survey. Do not expect vaping or heated-tobacco use measures. If vape liquids/devices are classified as tobacco, miscellaneous, or durable goods in later waves, that classification must be confirmed from questionnaire item codes; otherwise FIES should be used for combustible/tobacco expenditure only.

### Naming Consistency and Comparability Issues

- 2012 adopted the 2009 PCOICOP classification.
- 2021 uses a compact PUF with clear `alcohol` and `tobacco` variables; older waves may have different item-level or summary variable names.
- 2009 province was not treated as a sampling domain, limiting province-level inference.
- FIES measures household expenditure, not individual smoking. Zero tobacco expenditure combines true non-use, no purchase during reference period, and potential underreporting.

## PSA CPI / Tobacco Price Data

### Exact Sources

- PSA OpenSTAT CPI 2012-based database: https://openstat.psa.gov.ph/PXWeb/pxweb/en/DB/DB__2M__PI__CPI__2012/
- PSA OpenSTAT home: https://openstat.psa.gov.ph/
- PSA CPI and Inflation Rate page: https://psa.gov.ph/price-indices/cpi-ir
- PSA Retail Price Survey collection: https://psada.psa.gov.ph/catalog/RPS/about
- Survey of Retail Prices for Monthly CPI 2009: https://psada.psa.gov.ph/catalog/196

### Expected File Formats

OpenSTAT tables can generally be exported to `.csv`, `.xlsx`, or API JSON/PX formats. The CPI table provides geolocation, commodity description, year, and period. RPS microdata/documentation may be downloaded as `.zip` from PSADA.

### Relevant Series

OpenSTAT CPI 2012-based table includes:

- geolocation: national, NCR, regions, provinces, selected cities;
- commodity descriptions including all items, alcoholic beverages and tobacco, and tobacco-related subclasses if available;
- year 2012-2021;
- monthly periods plus annual average.

For 2022 onward, use 2018-based CPI series and bridge/rebase carefully. For 2009-2011, use the prior CPI base series or RPS microdata if available.

### Merge Feasibility

Best merge level depends on survey geography:

- FIES: region-year or province-year if geography is retained and statistically supported.
- GATS: province-year possible in 2021; earlier waves need verification.
- GYTS: likely national-year only unless geography is present in raw files.

### Comparability Issues

- CPI is an index, not a transaction price.
- Major group "Alcoholic beverages and tobacco" is not cigarette-specific.
- Tobacco CPI may not isolate cigarettes, e-cigarettes, or HTPs.
- Base-year changes require rebasing before pooling across 2009-2021.
- Regional CPI can capture local price trends but not necessarily tax pass-through.

## Legal and Policy Tax Schedules

### Exact Sources

- RA 10351, Supreme Court E-Library: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/51245
- RA 11467, Lawphil: https://lawphil.net/statutes/repacts/ra2020/ra_11467_2020.html
- RA 11900, Supreme Court E-Library: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/95621
- BIR revenue regulations and floor-price rules should be collected from BIR official issuances, especially regulations implementing RA 11900 and excises on vapor/HTP products.

### Required Policy Data File

Create `data_raw/policy/tax_schedule_manual.csv` with one row per product-year-rate:

```text
product,subproduct,year,effective_date,tax_type,rate_php,rate_unit,law,notes
```

Minimum products:

- cigarettes packed by hand;
- cigarettes packed by machine, low-price tier;
- cigarettes packed by machine, high-price tier;
- unitary cigarette rate from 2017 onward;
- heated tobacco products;
- vapor products, nicotine salts/freebase if differentiated;
- floor-price rules if available.

### Policy Comparability Issues

- RA 10351 has national variation only; it is not by itself a clean quasi-experiment.
- The two-tier cigarette tax schedule creates potential brand/quality switching.
- RA 11467 and RA 11900 postdate widespread vape growth and may be endogenous responses to market changes.
- Legal schedule is not the same as retail price: pass-through, compliance, illicit trade, and local retail conditions matter.
