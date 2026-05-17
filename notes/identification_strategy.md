# Identification Strategy Memo

Purpose: outline the identification problems and propose the most defensible empirical architecture for a feasible Philippine nicotine demand paper.

## 1. Core Identification Problem

RA 10351 is a national policy shock. There is no clean untreated Philippine control group. A simple before/after comparison of 2009 versus 2015 or 2021 confounds the tax reform with:

- secular smoking trends;
- income growth;
- anti-smoking campaigns and enforcement;
- local smoke-free ordinances;
- changing social norms;
- product-market changes;
- later tax reforms;
- COVID-era behavior and income shocks.

Therefore, the main empirical design cannot rest on `Post2013` alone.

## 2. Lack of Untreated Controls

### Domestic Controls

There is no domestic group unexposed to RA 10351 cigarette taxes. All regions and households faced the national schedule. Usable domestic variation must come from exposure intensity:

- baseline smoking prevalence;
- baseline tobacco budget share;
- pre-reform reliance on cheaper cigarette products;
- income/demographic groups with higher smoking propensity;
- region-level price pass-through or CPI changes.

This is a differential-exposure design, not a randomized or clean DiD design.

### International Controls

A synthetic-control or cross-country GATS design is possible but should be secondary. It requires comparable countries with similar pre-trends and no comparable 2013 tobacco tax shock. It also risks mixing Philippine-specific macro, policy, and survey changes with treatment effects.

## 3. Substitution Measurement

### Cigarettes to Vapes

The main substitution estimand is hard to observe:

```text
Effect of higher cigarette tax-induced prices on vape/HTP uptake or dual use.
```

Problems:

- e-cigarette variables are not consistently measured across adult waves;
- 2021 is the first rich adult vape/HTP wave and is post-COVID;
- youth 2019 has strong e-cigarette measurement but weak pre-period vape measurement;
- vape prices/availability are not observed in GATS/GYTS;
- dual use is only measurable when both cigarette and vape questions exist.

Conclusion: substitution can be described and structurally simulated, but not cleanly causally identified from public GATS/GYTS alone.

### Cigarettes to Cheaper Cigarettes or Illicit Products

Within-cigarette substitution may be more identifiable than vape substitution:

- GATS last purchase unit, brand, and price can show pack/loose purchase changes.
- RA 10351 compressed the two-tier cigarette tax schedule toward a unitary tax.
- FIES tobacco expenditure can move differently from prevalence/intensity.

This is a promising mechanism: cigarette taxes may induce quitting, intensity reduction, brand switching, unit switching, or illicit purchase.

## 4. Price Pass-Through

Legal excise taxes are not retail prices. The price first stage should be documented with:

- PSA CPI tobacco or alcoholic-beverages-and-tobacco series;
- GATS last-purchase unit values;
- BIR/DOF tax schedules;
- if possible, brand-specific retail price data or RPS microdata.

Identification issue:

- CPI variation is not necessarily exogenous local tax pass-through.
- GATS unit values are endogenous to brand, quantity, and purchase location.
- Price changes may reflect inflation, supply chains, and enforcement, not only taxes.

Recommended use:

- Show tax schedule and CPI co-movement as policy first-stage evidence.
- Use prices as descriptive/contextual controls unless a defensible exogenous price source emerges.

## 5. Illicit Trade

Tax increases can shift consumers to untaxed or illicit cigarettes. This threatens interpretation because:

- measured expenditure may fall even if consumption does not;
- unit values may fall because of illicit/discount purchases;
- smoking prevalence may be unchanged while tax-paid sales fall;
- BIR removals and tax collections may diverge from self-reported use.

Mitigation:

- use GATS purchase source and tax stamp/pack variables where available;
- compare survey prevalence to tax-paid removals/revenue trends;
- run sensitivity analyses excluding suspiciously low unit values;
- interpret expenditure reductions separately from health reductions.

## 6. Quality Switching

RA 10351 changed the relative tax burden across price tiers and moved toward unitary taxation. Smokers may respond by:

- switching from premium to cheaper brands;
- buying loose sticks instead of packs;
- reducing purchase size;
- shifting to hand-packed or informal products;
- changing smoking intensity.

This means expenditure and unit-value outcomes are not pure quantity outcomes. Brand and unit variables in GATS should be used to document quality switching.

## 7. COVID Contamination

The 2021 wave is valuable for vape/HTP measurement but problematic for tax evaluation:

- COVID affected income and household budgets;
- mobility restrictions may affect purchases and smoking locations;
- health-risk perceptions changed;
- stress and unemployment may affect nicotine use;
- survey fieldwork and response composition may differ.

Recommended handling:

- treat 2021 as a separate "later nicotine market" wave;
- estimate main RA 10351 post-reform cigarette effects using 2009/2015 where possible;
- include 2021 in extended trends with explicit COVID caveat;
- conduct robustness excluding 2021 for tax-reform effects.

## 8. Survey Comparability

### GATS

Strength: standardized adult tobacco surveillance.

Weaknesses:

- optional modules differ across waves;
- 2021 has richer alternative-product measures;
- geography in 2009/2015 must be verified;
- last-purchase economics variables are not full expenditure.

### GYTS

Strength: standardized school youth tobacco surveillance.

Weaknesses:

- school-going youth only;
- e-cigarette measures are strongest in 2019;
- geography appears limited in public files;
- spending-money and price-perception variables are categorical.

### FIES

Strength: large repeated household expenditure surveys with tobacco expenditure and geography.

Weaknesses:

- household, not individual, behavior;
- no smoking/vaping status;
- older-wave tobacco variable consistency must be confirmed;
- expenditure is affected by price, quantity, quality, and reporting.

## 9. Most Defensible Empirical Strategy

### Step 1: Build the Policy and Price First Stage

Create an annual product-level tax schedule:

- cigarette rates under RA 10351;
- later cigarette amendments;
- heated tobacco/vapor product excises under RA 11467 and related regulations;
- RA 11900 regulatory dates and floor-price provisions.

Merge this with:

- national and regional CPI tobacco/alcohol-tobacco indices;
- GATS unit values;
- BIR revenue/removal series if available.

Goal: document that the policy materially changed relative cigarette prices.

### Step 2: Main Reduced-Form Outcomes

Use GATS 2009/2015 for adult smoking:

- current smoking;
- daily smoking;
- cigarettes per day;
- quit attempts;
- last-purchase unit values and purchase units.

Use FIES 2009/2012/2015/2018/2021 for expenditure:

- positive tobacco expenditure;
- tobacco expenditure level;
- tobacco budget share;
- heterogeneity by region and income decile.

Use GYTS 2011/2015/2019 for youth:

- current cigarette smoking;
- ever cigarette use/initiation;
- current e-cigarette use where comparable;
- dual use in waves where measurable.

### Step 3: Identification Through Exposure Heterogeneity

Preferred reduced-form model:

```text
Y_gct = alpha_g + delta_t + beta(Post2013_t x BaselineExposure_gc)
        + X_gct' theta + epsilon_gct
```

Where `g` is region or province if valid, `c` is demographic/income cell, and `t` is year.

Candidate exposure:

- baseline tobacco budget share from FIES 2009/2012;
- baseline smoking prevalence from GATS 2009 by region-demographic cell if geography supports it;
- baseline male/lower-education smoking propensity;
- baseline share of low-price/loose cigarette purchase if GATS supports it.

Interpretation:

- Effects are differential impacts on high-exposure groups after the reform.
- They are not pure average treatment effects of the national law.

### Step 4: Product Portfolio Analysis, Not Causal Vape Substitution

Use 2019 GYTS and 2021 GATS to describe:

- exclusive smoking;
- exclusive vaping;
- exclusive HTP use;
- dual use;
- demographics of dual users;
- former smokers who currently vape, if measured.

Frame this as evidence on whether the later nicotine market complicates welfare evaluation, not as direct proof of RA 10351-induced substitution.

### Step 5: Structural Module as Transparent Counterfactual Accounting

Use a static discrete-choice or calibrated welfare model:

```text
choice in {no nicotine, cigarettes, vape/HTP, dual use}
```

Inputs:

- reduced-form cigarette response estimates;
- observed 2021 nicotine portfolio shares;
- external or literature-based substitution elasticities;
- relative-harm assumptions;
- tax schedules and price proxies.

Counterfactuals should be presented with sensitivity ranges, not point-estimate certainty.

## 10. Claims the Paper Can Defend

Strong:

- RA 10351 created a large national cigarette tax shock.
- Adult and youth cigarette outcomes changed over the reform period.
- Household tobacco expenditure/budget shares changed differently across exposed groups.
- Vaping/HTP/dual use became empirically relevant by later waves.
- Welfare conclusions depend strongly on whether alternative nicotine products substitute for or complement cigarettes.

Weak unless new data are added:

- RA 10351 caused Filipinos to switch from cigarettes to vapes.
- Philippine data identify cigarette-vape cross-price elasticities.
- RA 11900 effects can be causally estimated.
- Dynamic addiction parameters are structurally identified.

## 11. Data That Would Upgrade Identification

The paper would become substantially stronger with:

- product-level cigarette and vape retail prices by region/month;
- tax-paid cigarette removals by brand/price segment;
- vape store entry or e-commerce availability by locality;
- local ordinance timing for vape/smoke-free restrictions;
- panel data tracking individual smoking-to-vaping transitions;
- item-level FIES tobacco categories that distinguish cigarettes from vape/HTP products.

Without these, the paper should stay disciplined: strong reduced-form evidence on cigarettes and expenditures, careful descriptive evidence on nicotine portfolios, and transparent structural counterfactuals.
