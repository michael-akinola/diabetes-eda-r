# Analytical decisions

## Unit and denominator

We first compare fractions reporting Yes among positive and negative rows. Multiply their difference by 100 for the percentage-point gap. Round only after subtraction. The sensitivity table compares those displayed gaps with the corresponding gaps after giving each distinct profile equal weight.

The grouping key comprises all 16 non-label fields. Conflicting labels within a key halt validation. The 269 additional rows could include different people with identical responses. Equal profile weighting can overrepresent unusual combinations. Neither weighting identifies the distribution of unique patients.

## Association and adjustment

On 251 profiles, each indicator forms a 2 by 2 table with class. The crude reporting odds ratio is the cross-product ratio. Two-sided Fisher exact tests avoid large-sample cell count approximations. Benjamini-Hochberg adjustment spans all 14 marginal tests. Interpret q below 0.05 as an exploratory flag. Dependence between tests may violate conditions for formal false discovery rate control.

Each separate binomial GLM uses the log odds of a Yes response as a function of positive class, continuous age in years and recorded gender. Exponentiate the class coefficient and its estimate plus or minus 1.96 standard errors to obtain the conditional odds ratio and pointwise 95% Wald interval. Convergence and rank are checked. Intervals assume independent profiles and large-sample approximations. Sparse data can make these intervals unreliable.

Age and gender may affect both class composition and symptom reporting. Comparing conditional and marginal estimates probes sensitivity to adjustment. Odds ratios are non-collapsible, so a change alone cannot demonstrate confounding. No interactions, nonlinear age terms or other indicators enter the regressions. The heatmap uses pooled binary Pearson correlations (phi) to show overlap. Subgroup comparisons are descriptive, with age 50 as a convenient cut point.

## Leakage and scope

The example split shuffles profiles within each class with seed 123 and takes the prefix nearest 67% of rows. Identical profiles never cross the boundary. Without identifiers, repeated patients with changed responses could still cross it. Full-sample exploration has already exposed both partitions. Unclear timing of symptoms relative to diagnosis is another potential source of leakage.

A single hospital questionnaire cannot estimate population prevalence. Selection, recall, referral and possible use of symptoms to determine labels could distort associations. Confirm collection procedures and seek independent data before any predictive research. Individual risk scoring, clinical recommendations and causal inference are outside this analysis.
