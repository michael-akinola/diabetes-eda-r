# Early-stage diabetes | Which symptom gaps survive repeated records?

[![Check R analysis](https://github.com/michael-akinola/diabetes-eda-r/actions/workflows/check.yml/badge.svg)](https://github.com/michael-akinola/diabetes-eda-r/actions/workflows/check.yml)

**Polyuria and polydipsia show the largest differences between recorded classes under both weighting schemes.** The [UCI hospital sample](https://archive.ics.uci.edu/dataset/529/early) contains 520 rows but only 251 distinct profiles. Before using these associations in another study, establish how repeat observations and class labels were recorded.

[Report source](reports/diabetes_eda.qmd) · [Methods](docs/methodology.md) · [Data dictionary](docs/data_dictionary.md) · [Source and integrity](data/README.md) · [R notebook](analysis.ipynb)

## What changes when each profile counts once?

Of 520 questionnaire records, 320 were positive and 200 negative. Among distinct profiles, the counts were 173 and 78. A profile matches on age, recorded gender and all 14 indicators. There are no patient IDs to distinguish repeated submissions from people with the same answers.

| Indicator | Positive rows reporting Yes | Negative rows reporting Yes | Row gap | Profile gap |
| --- | ---: | ---: | ---: | ---: |
| Polyuria | 75.9% | 7.5% | +68.4 pp | +67.0 pp |
| Polydipsia | 70.3% | 4.0% | +66.3 pp | +64.2 pp |
| Weakness | 68.1% | 43.5% | +24.6 pp | +15.6 pp |
| Genital thrush | 25.9% | 16.5% | +9.4 pp | +18.3 pp |

Gaps subtract the negative-class percentage from the positive-class percentage before rounding. Weighting changes the weakness gap by nine percentage points. Reporting both estimates makes this sensitivity visible.

![Class percentages for all 14 indicators, ordered by absolute gap](figures/prevalence.png)

## What survives adjustment?

Among distinct profiles, the odds of reporting polyuria were about 42 times higher in the positive class after adjustment for age and gender. The wide 95% interval (15.5 to 113.6) shows how imprecise the magnitude is. The regressions describe reporting odds. They do not estimate a person's probability of diabetes.

![Forest plot of reporting odds ratios and pointwise 95% intervals](figures/forest.png)

Ten of 14 **marginal** Fisher tests met a 5% Benjamini-Hochberg threshold. These tests answer a separate question from the adjusted estimates above. Both analyses assume independent profiles, which the available fields cannot establish.

## Where is the evidence thin?

Only 11 negative profiles were recorded as female, and none reported either leading symptom. One changed response would move that subgroup percentage by 9.1 points. Avoid subgroup rankings. The single hospital in Sylhet, Bangladesh, also limits how far these observations travel.

[Age distributions](figures/age.png) · [Subgroup gaps](figures/groups.png) · [Indicator correlations](figures/heatmap.png)

**Next research decision.** Audit recruitment, repeat visits and whether questionnaire responses informed the class label. Seek an independent sample with adequate subgroup coverage. This exploratory project makes no clinical decisions and trains no classifier.

## Reproduce the analysis

Download the **diabetes-eda** artifact from a [successful Actions run](https://github.com/michael-akinola/diabetes-eda-r/actions/workflows/check.yml) for the self-contained HTML report, six CSV tables, PDF figures and R session details.

From the repository root, base R alone runs the analysis and smoke tests. The loader downloads UCI data unless the original CSV is present locally.

```sh
Rscript tests.R
Rscript run.R
```

For the full checks and report, use R 4.5.1 and Quarto 1.7.32. Run the following in an R console from the repository root. The setup restores the renv lock into a local library. On Linux, source installations may require a compiler and libxml2 development headers.

```r
source("setup.R")
source("lint.R")
source("check.R")
Sys.setenv(R_LIBS_USER = normalizePath(".library"))
system2("quarto", c("render", "reports/diabetes_eda.qmd", "--execute-dir", shQuote(getwd())))
```

Open `reports/diabetes_eda.html`. The scripts under `R/` share one loader, `analysis.R`. The optional notebook uses IRkernel. The [original coursework](archive/Diabetes_Data_EDA_in_R.ipynb) preserves the historical packages and legacy URL.

## Credits

Michael A. Akinola, with contributions from Afeez A. Oladokun. The notebook credits Dr. Masum Bhuiyanâ€™s STAT 5290 Predictive Analytics course (Spring 2021) for code and notes. The dataset was contributed to UCI by M. M. Faniqul Islam, Rahatara Ferdousi, Sadikur Rahman and Humayra Yasmin Bushra.
