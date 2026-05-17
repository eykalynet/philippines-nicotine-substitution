# Taxing Smoke, Chasing Vapor: Research Roadmap

Working title: **Taxing Smoke, Chasing Vapor: Sin Taxes, Nicotine Substitution, and Health Welfare in the Philippines**

Core question: Did the 2012 Philippine Sin Tax Reform reduce harmful nicotine consumption, or did it primarily induce substitution toward alternative nicotine products such as e-cigarettes, heated tobacco, and dual use?

## 1. Contribution

The paper should be positioned as a health/public finance paper about **multi-product sin taxation under evolving product markets**, not only as an evaluation of RA 10351. The Philippine setting is promising because the 2012 reform sharply changed cigarette tax incentives before widespread vape regulation, while later survey waves capture the emergence of ENDS/HTP use and RA 11900 created a new regulatory regime for vaporized nicotine and non-nicotine products.

Candidate contribution:

1. Estimate how a major cigarette tax reform changed cigarette use, tobacco spending, quitting, and initiation.
2. Quantify whether declines in smoking are offset by substitution into vaping, heated tobacco, or dual use.
3. Build a structural model of nicotine product choice that separates own-price effects, cross-product substitution, addiction/state dependence, perceived health risk, and heterogeneous demographics.
4. Simulate counterfactual cigarette/vape tax and regulation designs with welfare weights that distinguish combustible harm, reduced-harm nicotine, youth initiation, and internalities.

The publishable angle is the interaction of a classic developing-country tobacco tax reform with a new nicotine substitute market. The gap is not "did tobacco taxes work?" but "how should sin taxes be designed when the taxed harmful addictive good has imperfect, heterogeneously harmful substitutes?"

## 2. Policy Environment

**RA 10351, enacted December 19, 2012 and implemented from January 1, 2013**, restructured tobacco and alcohol excise taxes. For cigarettes packed by hand, the tax rose from PHP 12 per pack in 2013 to PHP 30 in 2017. For machine-packed cigarettes, RA 10351 set a two-tier schedule in 2013-2016 and moved to a unitary PHP 30 per pack rate in 2017, followed by 4 percent annual increases from 2018. The reform is therefore both a level shock and a simplification that compressed relative tax differences across low- and high-price cigarette products.

Later reforms matter for interpretation. RA 11346 and RA 11467 changed tobacco and novel product excises, including heated tobacco and vapor products. RA 11900, enacted July 25, 2022, regulates vaporized nicotine and non-nicotine products and novel tobacco products, including packaging warnings, advertising limits, product registration, online sales rules, and BIR floor-price authority.

Empirically, the 2013 cigarette tax shock predates the main vape regulatory regime. That timing helps separate the cigarette tax response from later vape-specific policy, but it also means direct substitution into e-cigarettes may be weak in 2015 adult data and stronger in youth/2021 adult data.

## 3. Literature Review

### Top-Journal Anchors

- Becker and Murphy (1988, JPE), "A Theory of Rational Addiction": canonical intertemporal addiction model with adjacent complementarity between past and current consumption.
- Gruber and Koszegi (2001, QJE), "Is Addiction Rational? Theory and Evidence": forward-looking behavior with time-inconsistent preferences and welfare-relevant internalities.
- Adda and Cornaglia (2006, AER), "Taxes, Cigarette Consumption, and Smoking Intensity": taxes can reduce cigarettes smoked while inducing compensatory nicotine extraction, implying consumption counts may overstate health gains.
- Chaloupka and Warner (Handbook of Health Economics/NBER), "The Economics of Smoking": foundational review of price/tax evidence, addiction, youth smoking, and tobacco policy.
- Allcott, Rafkin, Schiraldi, and Sweeney (AEJ: Economic Policy), "Optimal Regulation of E-cigarettes": combines theory, scanner data, tax variation, expert harm beliefs, substitution, and optimal e-cigarette tax counterfactuals.

### Nicotine Substitution and E-Cigarette Demand

The modern e-cigarette demand literature uses retail scanner data, household panels, and tax variation to estimate own-price and cross-price elasticities between cigarettes and ENDS. A central result is mixed but often economically meaningful substitutability: higher e-cigarette taxes reduce e-cigarette use and may raise cigarette use, while cigarette tax effects on vaping depend on demographics, baseline smoking propensity, and market maturity.

For this paper, the key lesson is that **substitution is an estimand**, not an assumption. The analysis should let the data speak separately for:

- adult smokers using vapes as cessation/substitution tools,
- never-smoking youth using vapes as initiation/gateway products,
- dual users whose health risk may remain close to smokers,
- low-income smokers who reduce quantity but compensate by intensity or cheaper brands.

### Sin Taxes in Developing Countries

The developing-country tobacco tax literature emphasizes higher price responsiveness, informal/illicit markets, regressivity concerns, tax pass-through, and revenue earmarking for health. The Philippines is often cited as a successful reform case because RA 10351 raised revenue for universal health coverage while increasing tobacco tax incidence. But existing work is more policy-evaluation and fiscal-health oriented than structural demand/welfare oriented.

### Philippine Tobacco Policy Literature

The Philippine literature documents the politics and revenue effects of the Sin Tax Reform, trends in smoking prevalence from GATS and other surveillance systems, and fiscal earmarking for health. There is less work that credibly estimates substitution across nicotine products, recovers cross-price elasticities, or evaluates counterfactual tax menus across cigarettes, e-cigarettes, and HTPs.

## 4. Data Inventory

| Dataset | Years | Unit | Geography | Sample size | Key variables | Access | Merge feasibility | Limitations |
|---|---:|---|---|---:|---|---|---|---|
| Global Adult Tobacco Survey, Philippines | 2009, 2015, 2021 | Individual adult 15+ in household | National; likely region/urban-rural in microdata, subject to disclosure | 2015: 11,644 interviews; 2009/2021 to verify from files | Smoking status, daily/non-daily use, product type, quit attempts, dependence, secondhand smoke, tobacco purchase quantity/cost/source, demographics; 2021 includes ENDS-related content | PSA/WHO microdata repositories, terms of use | Merge by survey year x region/urban-rural to CPI/tax exposure; repeated cross sections | Only 3 waves; no individual panel; limited pre-period; e-cigarette comparability across waves likely weak |
| Global Youth Tobacco Survey, Philippines | 2000, 2004, 2007, 2011, 2015, 2019; focus 2011/2015/2019 | Student individual | National; sometimes island group/zone, school/class design variables | 2015: 8,789 eligible students, 5,885 aged 13-15, response 82.7%; 2019 public microdata shows 10,000+ records in variable tables, analytic 13-15 sample around 6,670 in published study | Current/ever cigarettes, other tobacco, e-cigarette awareness/ever/current use, access, money to spend, media exposure, SHS, cessation, attitudes | WHO NCD Microdata Repository; non-commercial/public-health terms | Merge year x geography to prices/taxes if geography available; useful for youth substitution and initiation | School-going youth only; product wording changes; cannot directly identify household cigarette tax exposure |
| Family Income and Expenditure Survey | 2000 onward, every 3 years; key waves 2009, 2012, 2015, 2018, 2021, 2023 if available | Household/family | National and regional; province may be restricted depending on PUF | 2012: about 50,000 households; later waves large national samples | Alcohol/tobacco expenditure category, total consumption, income, demographics, poverty/deciles, location | PSA Data Archive PUF; some waves downloadable/registered | Strong for repeated cross-section household expenditure event studies; merge to CPI/tax by region-year | Usually expenditure not physical quantities; tobacco and alcohol aggregation may limit cigarette-specific inference; zero expenditures mix non-users and non-reporting |
| PSA CPI / price series | Monthly/annual | Product-region-time index | National and regional CPI; item detail depends access | N/A | Tobacco/cigarette CPI, general CPI, possibly elementary indices | PSA OpenSTAT / publications | Region-month/year prices can be merged to survey timing | CPI is index, not product-level transaction price; tax pass-through cannot be estimated without retail price data |
| DOH / WHO / PSA tobacco prevalence reports | Various | Aggregate | National, sometimes demographic | N/A | Published prevalence, quit attempts, product use, policy indicators | Public reports | Benchmark external validity and trend figures | Aggregated; weak for causal inference |
| BIR/DOF excise schedules and revenues | Annual/monthly, depending source | Product-time | National | N/A | Tax rates, removals, excise collections, floor prices, stamps | Laws, BIR/DOF annual reports, revenue regulations | Merge year/month tax rates to price/expenditure data | National tax variation only; identification needs differential exposure |
| Optional: retail scanner/e-commerce scraped prices | 2015 onward if collected | Brand-product-time | Store/platform/city | To build | Cigarette/vape/HTP prices, flavors, nicotine content, product availability | Scrape/field collection; may require ethics/legal review | Enables product-level substitution and pass-through | Not historical unless archived; selection into online markets |

## 5. Reduced-Form Empirical Strategy

### A. Before/After and Repeated Cross-Section Event Study

Baseline individual model using GATS:

```text
Y_irt = alpha + beta_t Post_t + gamma_r + X_irt' theta + epsilon_irt
```

Outcomes: current smoking, daily smoking, cigarettes per day, quit attempt, successful quitting, tobacco spending, purchase source, ENDS/HTP use when available.

This is descriptive unless strengthened by controls or comparison groups. It is still useful for documenting first-stage movement after RA 10351.

### B. Exposure-Based Difference-in-Differences

Use heterogeneity in baseline smoking intensity, income, brand price segment, or region-level pre-reform tobacco expenditure shares:

```text
Y_irt = alpha + beta (Post_t x Exposure_r or Exposure_i) + gamma_r + delta_t + X_irt' theta + epsilon_irt
```

Candidate exposure measures:

- pre-2013 region smoking prevalence from GATS/FIES/NNS,
- pre-2013 household tobacco budget share,
- reliance on low-price cigarettes that experienced larger effective tax increases,
- demographic cells with high baseline smoking propensity: male, lower-income, lower-education, working-age.

Best use: FIES 2009/2012/2015/2018 regional/cell panel for tobacco expenditure and budget shares. GATS has too few waves for rich event-study dynamics but can validate behavioral margins.

### C. Synthetic Control or Comparative Country Design

If harmonized GATS/GYTS data are available for similar Southeast Asian countries without a comparable 2013 tax shock, estimate a Philippines-vs-control-country event study:

```text
Y_ct = alpha_c + delta_t + beta (Philippines_c x Post2013_t) + epsilon_ct
```

This is appealing for top-field credibility but requires careful policy comparability. Use only as a supporting design unless country-level pre-trends are strong.

### D. Youth Vaping Substitution Design

Use GYTS 2011, 2015, 2019:

- cigarette smoking outcomes after RA 10351,
- current/ever e-cigarette use and dual use in 2015/2019,
- heterogeneity by spending money, sex, school type, island group, and baseline smoking susceptibility.

Core contrast: whether youth cells with larger cigarette smoking declines show larger increases in vaping/dual use. This is not a clean causal substitution design by itself, but it is central descriptive evidence for product-market replacement among youth.

### E. Price/Tax Elasticities

Estimate:

```text
ln(Q_irt) or Use_irt = beta_c ln(CigPrice_rt) + beta_v ln(VapePrice_rt) + X_irt' theta + FE + epsilon_irt
```

Because national taxes are common shocks, credible elasticity estimation requires cross-sectional price variation: regional CPI variation, product-level price data, or household reported purchase prices. Household reported cigarette purchase cost in GATS can help recover unit values, but unit values are endogenous to quality choice and quantity packaging.

## 6. Structural Strategy

### Model Choice

Start with a static discrete-choice model, then extend to dynamic/state dependence if data permit.

Choice set:

```text
j in {0: no nicotine, c: cigarettes, v: vape/ENDS/HTP, d: dual use}
```

Indirect utility:

```text
u_ijt = alpha_i p_jrt + tau_i Tax_jt + beta_i HealthRisk_ijt
        + rho_i AddictionState_ij,t-1 + lambda_i SocialAcceptability_jrt
        + X_i' gamma_j + xi_jrt + epsilon_ijt
```

Key features:

- random coefficients on price by income/age/smoking history,
- product-specific perceived harm and social acceptability,
- dual-use utility with complementarity/substitution term,
- addiction stock/state dependence for prior smoker or daily smoker status.

### Identification

Price sensitivity comes from:

- RA 10351 tax schedule and pass-through into cigarette prices,
- regional CPI/product price variation,
- household-reported purchase prices where available,
- later vape/HTP excise changes under RA 11467/related regulations.

Cross-price substitution comes from:

- changes in vape/HTP adoption when cigarette prices rise,
- demographic-cell variation in baseline smoking intensity,
- relative product availability and regulation after 2015.

Addiction/state dependence is difficult with repeated cross sections. Options:

- proxy addiction stock with age of initiation, daily smoking, time to first cigarette, cigarettes per day, and quit history,
- estimate a dynamic pseudo-panel at demographic-cell level,
- present a static model as the main specification and use dynamic addiction only in sensitivity/counterfactual simulation.

### Welfare

Compute consumer surplus changes plus externality/internality corrections:

```text
Delta W = Delta CS + Delta TaxRevenue - Delta ExternalHealthCost - Delta Internalities
```

Distinguish:

- cigarette morbidity/mortality external costs,
- secondhand smoke externalities,
- vape/HTP relative-risk parameter,
- youth initiation penalty,
- smoker cessation benefit if vaping substitutes away from cigarettes,
- dual-use penalty if vaping does not meaningfully reduce combustible exposure.

Counterfactuals:

1. Equalized cigarette-vape taxation.
2. Lower vape tax with youth access restrictions.
3. Flavor ban for youth-appealing descriptors.
4. Higher cigarette taxes with no vape regulation.
5. Higher cigarette taxes plus vape product registration/floor prices.
6. Cigarette tax simplification without tax-level increase, to isolate within-cigarette brand switching.

## 7. Identification Threats

- **No untreated national control** for RA 10351: national reform coincides with other macro and health policy changes.
- **Limited pre-period in GATS/GYTS**: 2009/2011 are not enough for strong pre-trend tests.
- **ENDS market timing**: e-cigarettes may not have been widespread enough in 2015 adult data to measure immediate substitution.
- **Measurement changes**: survey wording for e-cigarettes/HTPs and product examples may differ by wave.
- **Illicit trade and tax avoidance**: observed spending may fall because of illicit substitution, not quitting.
- **Quality/brand switching**: unit values may reflect cheaper brands or pack sizes rather than lower consumption.
- **Compensatory smoking intensity**: fewer cigarettes per day may not imply proportional harm reduction.
- **COVID-19 in 2021**: pandemic disruptions complicate interpretation of the 2021 GATS/FIES wave.
- **Selective school attendance in GYTS**: school-based youth data miss out-of-school adolescents.
- **Regulatory endogeneity**: RA 11900 and earlier vape/HTP rules respond to market growth and public-health concern.

## 8. Robustness Checks

- Use multiple outcomes: prevalence, daily use, intensity, expenditure, quit attempts, purchase source.
- Separate extensive and intensive margins.
- Estimate by sex, age, income/education, urban/rural, and region.
- Compare GATS prevalence trends to WHO/DOH/PSA aggregate reports.
- Use FIES tobacco budget shares with total expenditure controls and household fixed demographic cells.
- Deflate expenditures by all-items CPI and tobacco CPI.
- Exclude 2021 or model COVID-period separately.
- Test placebo outcomes not directly targeted by cigarette taxes.
- Sensitivity to illicit market assumptions.
- Sensitivity to vape relative-risk parameters and internality weights.
- Use survey design weights and design-correct standard errors.
- Pre-register primary outcome hierarchy before full estimation.

## 9. Open Research Gaps

1. Philippine evidence on cross-product substitution between cigarettes and vapes/HTPs is thin.
2. Existing sin tax work focuses heavily on revenue, prevalence, and earmarking, less on structural welfare.
3. Youth vaping evidence is often descriptive; linking it to cigarette tax incentives and substitution mechanisms is a contribution.
4. Dual use is under-modeled despite being central to health welfare.
5. Developing-country models rarely integrate informal markets, household budgets, and new nicotine products.

## 10. Repository Structure

```text
data_raw/
  README.md
  gats/
  gyts/
  fies/
  prices/
  policy/

data_processed/
  README.md
  analysis_ready/
  crosswalks/

scripts/
  00_setup.R
  01_import_gats.R
  02_import_gyts.R
  03_import_fies.R
  04_build_policy_prices.R
  10_descriptive_trends.R
  20_reduced_form.R
  30_structural_estimation.R
  40_counterfactuals.R

output/
  tables/
  figures/
  model/

paper/
  manuscript.qmd
  references.bib

slides/
  nicotine_substitution_deck.qmd

notes/
  research_roadmap.md
  data_inventory.md
  literature_review.md
```

## 11. Near-Term Work Plan

1. Download or request GATS 2009/2015/2021 and GYTS 2011/2015/2019 microdata.
2. Build a policy/tax schedule dataset from RA 10351, RA 11346, RA 11467, RA 11900, and BIR revenue regulations.
3. Download FIES PUF waves 2009, 2012, 2015, 2018, 2021 and confirm tobacco expenditure granularity.
4. Construct a variable crosswalk for smoking, vaping, quitting, expenditure, geography, weights, and demographics.
5. Produce first descriptive figures:
   - adult smoking prevalence and intensity by wave,
   - youth cigarette/vape/dual-use trends,
   - tobacco budget shares by income decile,
   - cigarette tax and tobacco CPI series.
6. Decide the main identification design after inspecting geographic identifiers and price variation.
7. Estimate reduced-form models before committing to the structural model.
8. Prototype the static discrete-choice model with calibrated harm parameters, then replace calibrated elasticities with estimated ones where possible.

## 12. Source Anchors

- Supreme Court E-Library, RA 10351 text and cigarette excise schedules: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/51245
- Supreme Court E-Library, RA 11900 text: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/95621
- Lawphil, RA 11467 text for heated tobacco and vapor product excises: https://lawphil.net/statutes/repacts/ra2020/ra_11467_2020.html
- PSA Data Archive, GATS overview: https://psada.psa.gov.ph/catalog/GATS/about
- WHO NCD Microdata Repository, GATS 2015 metadata: https://extranet.who.int/ncdsmicrodata/index.php/catalog/study/PHL_2015_GATS_v01
- CDC/WHO/DOH/PSA, GATS Philippines 2009/2015/2021 comparison fact sheet: https://stacks.cdc.gov/view/cdc/148488
- WHO NCD Microdata Repository, GYTS 2015 metadata: https://extranet.who.int/ncdsmicrodata/index.php/catalog/study/PHL_2015_GYTS_v01
- WHO NCD Microdata Repository, GYTS 2019 variables: https://extranet.who.int/ncdsmicrodata/index.php/catalog/937
- PSA Data Archive, FIES 2012 metadata: https://psada.psa.gov.ph/catalog/38
- PSA Data Archive, FIES 2021 metadata/questionnaire: https://psada.psa.gov.ph/catalog/317
- AEA, Adda and Cornaglia (2006): https://www.aeaweb.org/articles?id=10.1257/aer.96.4.1013
- Oxford Academic, Gruber and Koszegi (2001): https://academic.oup.com/qje/article/116/4/1261/1903215
- RePEc, Becker and Murphy (1988): https://ideas.repec.org/a/ucp/jpolec/v96y1988i4p675-700.html
- AEA, Allcott et al., "Optimal Regulation of E-cigarettes": https://www.aeaweb.org/articles?id=10.1257/pol.20200805
