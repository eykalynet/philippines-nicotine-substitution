# Empirical Feasibility Memo

Purpose: assess the strongest publishable version of the paper that can be supported by publicly available or realistically accessible Philippine data. This memo is deliberately critical.

## Bottom Line

The project is feasible as a serious empirical paper on **cigarette taxation, smoking outcomes, and household tobacco expenditure after the Philippine Sin Tax Reform**. It is much less feasible as a clean causal paper on **cigarette-to-vape substitution caused by RA 10351**.

The strongest version is likely:

> A mixed reduced-form and structural-calibration paper showing how the 2012 cigarette tax reform changed smoking and tobacco expenditure, then evaluating how the later emergence of vapes/HTPs alters welfare-relevant interpretation and counterfactual tax design.

The weakest version is:

> A claim that RA 10351 causally induced substitution into e-cigarettes/vapes.

That direct substitution claim is hard to identify because vapes were not measured consistently before/after the reform, the reform is national, and adult rich vape/HTP measurement appears mainly in 2021, which is post-COVID and long after the initial tax shock.

## 1. Can Cigarette-Vape Substitution Be Identified?

### Adults

Only partially.

GATS has strong adult cigarette measures in 2009, 2015, and 2021. The 2021 wave has rich e-cigarette and heated tobacco modules, including current use, ever use, reasons, flavors, device type, and vape spending. The 2015 country report confirms at least an e-cigarette awareness/current-use module. The 2009 wave may have optional e-cigarette content, but availability for the Philippines must be verified after download.

This means:

- Adult cigarette outcomes can be compared before and after RA 10351.
- Adult vape/HTP outcomes are much better measured only later.
- A clean substitution elasticity between cigarettes and vapes is not identified from GATS alone.

At best, GATS can support descriptive and model-assisted evidence:

- smoking fell or changed after cigarette taxes;
- e-cigarette/HTP use emerged by 2015/2021;
- dual use exists and can be measured in 2021;
- current/former smokers are more likely to vape than never smokers, if confirmed in microdata.

But this does not prove cigarette taxes caused vaping.

### Youth

GYTS is better for youth vaping prevalence but still weak for causal substitution.

GYTS 2011, 2015, and 2019 can track youth cigarette smoking. The 2019 file clearly includes e-cigarette awareness, ever use, current use, and dual-use construction. The 2015 file likely includes e-cigarette content, but exact variable names and comparability must be confirmed. 2011 likely has weak or no e-cigarette measurement.

This supports:

- youth cigarette smoking trends;
- youth e-cigarette growth by 2019;
- current dual use in 2019;
- heterogeneity by sex, school type, and spending money.

It does not cleanly identify tax-induced substitution because there is no untreated youth control group and little subnational price variation in public GYTS.

## 2. Is Available Geographic Variation Sufficient?

### FIES

FIES is the strongest source for geographic variation.

The 2021 FIES PUF includes region, province, urban/rural, PSU recode, replicate, and final family weight. It separately includes `tobacco` and `alcohol` expenditure variables. Earlier waves appear nationally and regionally representative; province-level inference is weaker in 2009 because provinces were not sampling domains.

Feasible FIES designs:

- region-year panel of tobacco expenditure and budget shares;
- region-by-income-decile exposure design;
- province-year analysis for later waves only if PUF geography supports it;
- merge to PSA CPI tobacco/alcohol-tobacco indices at region-year or province-year level.

### GATS

2021 GATS has province and design identifiers. Earlier GATS public-use geography must be verified. If 2009/2015 only support region or urban/rural, a province-level adult panel is not feasible.

### GYTS

Public 2019 GYTS metadata shows `Stratum` and `PSU`, but no obvious region/province field. GYTS is probably not sufficient for subnational price designs unless restricted metadata expose geography.

## 3. Are Repeated Cross-Sections Enough for Structural Estimation?

Enough for a limited structural demand model; not enough for a credible fully dynamic addiction model.

Repeated cross-sections can support:

- static discrete choice among no nicotine, cigarettes, vapes/HTPs, and dual use in 2021;
- pseudo-panel models by demographic cells;
- random-coefficient or nested-logit-style demand with strong assumptions;
- welfare counterfactuals calibrated with external harm and elasticity parameters.

Repeated cross-sections do not support:

- individual state dependence;
- transitions from smoking to vaping;
- causal gateway or cessation pathways;
- dynamic addiction stock without heavy assumptions;
- credible forward-looking structural estimation in the Becker-Murphy/Gruber-Koszegi style.

The structural component should therefore be framed as **model-assisted welfare analysis** or **static demand/counterfactual simulation**, not as a fully identified dynamic addiction model.

## 4. Outcome Strength Ranking

### Strongest

1. **Smoking prevalence**: strongest in GATS and GYTS; comparable across waves.
2. **Daily smoking and intensity**: strong in GATS; youth intensity is categorical in GYTS.
3. **Household tobacco expenditure**: strong in FIES if tobacco remains separately identified across waves.
4. **Youth initiation/ever smoking**: strong in GYTS.

### Medium

5. **Cessation and quit attempts**: available in GATS/GYTS, but interpretation is complicated by recall and COVID in 2021.
6. **Unit values / last-purchase prices**: available in GATS, useful but endogenous to quality, brand, and purchase unit.

### Weakest

7. **Adult vape substitution**: weak before 2021; likely descriptive rather than causal.
8. **Heated tobacco use**: mostly 2021 adult measurement; too late and too sparse for causal reform evaluation.
9. **Dual use over time**: strong only where both cigarette and vape measures exist; likely 2019 youth and 2021 adult, not full panel.

## 5. Realistically Credible Designs

### Design 1: FIES Region-Year Expenditure Event Study

Outcome: tobacco expenditure, tobacco budget share, positive tobacco expenditure.

Design:

```text
Y_rdt = alpha_r + delta_t + beta(Post2013_t x BaselineExposure_rd) + X_rdt' gamma + epsilon_rdt
```

Exposure could be baseline region-income-decile tobacco budget share or baseline smoking prevalence from GATS if geography aligns.

Credibility: moderate. It uses differential exposure rather than a pure national before/after.

Main weakness: exposure is endogenous to preferences and demographics; expenditure is not quantity.

### Design 2: GATS Repeated Cross-Section Smoking Outcomes

Outcome: current smoking, daily smoking, intensity, quit attempts, unit values.

Design:

```text
Y_irt = alpha + delta_t + gamma_region + X_irt' theta + beta Post2013_t + epsilon_irt
```

Credibility: descriptive to moderate. Strong for documenting national changes, weaker for causal claims.

### Design 3: Demographic-Cell Difference-in-Differences

Use high-baseline-smoking cells as exposed cells:

- men vs women,
- lower education vs higher education,
- lower income vs higher income,
- young adults vs older adults,
- high baseline smoking regions vs low baseline smoking regions.

Credibility: moderate if pre-trends can be checked with FIES and possibly GYTS; weak if only GATS.

### Design 4: Youth GYTS Smoking and Vaping Surveillance

Use GYTS to document youth cigarette and vaping trends by sex, school type, and spending money.

Credibility: good as surveillance/descriptive evidence; weak as causal substitution.

### Design 5: Structural Static Demand / Welfare Simulation

Estimate or calibrate a discrete-choice model using 2021 cross-sectional product choices, GATS/FIES price proxies, and external harm parameters.

Credibility: depends on transparency. Best framed as counterfactual accounting under stated assumptions.

## 6. Over-Ambitious Parts of the Original Agenda

The following should be downgraded or reframed:

- **Recovering fully credible cigarette-vape cross-price elasticities from Philippine public data**: likely not feasible without product-level prices or a panel with vape measures over time.
- **Dynamic structural addiction estimation**: not feasible with only repeated cross-sections.
- **Causal estimates of RA 11900 effects**: not feasible with GATS/GYTS waves ending around 2021/2019 and RA 11900 enacted in 2022.
- **Flavor ban counterfactuals estimated from Philippine behavior**: possible only as simulation/calibration, not empirically identified.
- **Heated tobacco substitution after RA 10351**: likely too late and too sparsely measured.
- **Clean youth gateway versus harm-reduction distinction**: not identified without panel data tracking transitions.

## 7. Strongest Publishable Version

The strongest feasible paper would combine:

1. A credible reduced-form analysis of smoking and tobacco expenditure responses to RA 10351 using GATS/FIES/GYTS.
2. A careful decomposition of margins: prevalence, intensity, household budget share, purchase unit value, quit attempts.
3. A later-wave nicotine portfolio analysis using 2019 GYTS and 2021 GATS to measure vape/HTP/dual-use prevalence.
4. A transparent static structural/welfare module asking: how would optimal taxation differ under alternative assumptions about substitution and relative harms?

The paper should avoid claiming that substitution caused the smoking decline unless additional data provide exogenous vape price or availability variation.
