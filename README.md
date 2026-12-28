# Early-stage diabetes data exploration in R

How often did records in each class report the same symptoms? In the [UCI dataset](https://archive.ics.uci.edu/dataset/529/early+stage+diabetes+risk+prediction+dataset), 320 of 520 records were labelled positive (61.5%). Ages ranged from 16 to 90, with a median of 47.5.

[Walk through the analysis](analysis.ipynb) · [View the original coursework and saved plots](Diabetes_Data_EDA_in_R.ipynb)

## Which symptoms differed most?

| Symptom | Positive (320) | Negative (200) | Gap in percentage points | Gap counting each profile once |
| --- | ---: | ---: | ---: | ---: |
| Polyuria | 75.9% | 7.5% | +68.4 | +67.0 |
| Polydipsia | 70.3% | 4.0% | +66.3 | +64.2 |
| Sudden weight loss | 58.8% | 14.5% | +44.2 | +39.7 |
| Partial paresis | 60.0% | 16.0% | +44.0 | +38.7 |

Each percentage uses the records in its class as the denominator. Gaps use unrounded rates. Polyuria was recorded in 243 positive and 15 negative rows. Itching showed little difference (48.1% versus 49.5%).

Only **251 distinct profiles** appear across the 16 predictors. Each profile has a consistent class label. Patient identifiers are unavailable, so the reason for repetition is unknown. Counting each profile once changes the weighting, but the same four symptoms retain the largest absolute gaps. These comparisons describe this sample and cannot establish causes or individual risk.

## Reproduce the results

From the repository root with R 4.x installed, run

```sh
Rscript tests.R
Rscript run.R
```

Both scripts use base R and standard R libraries. Each downloads the UCI archive over HTTPS if absent locally. For offline use, extract `diabetes_data_upload.csv` into the repository root. The checks expect the original 520-row schema, class counts and symptom values.

The run writes a chart (`results/symptoms.pdf`), rates for all 14 symptoms (`symptoms.csv` and `distinct.csv` in the same directory), and `results/split.csv` with one-based row numbers in source order. Rerunning replaces these outputs.

For interactive use, install Jupyter, then run `install.packages("IRkernel")` and `IRkernel::installspec(user = TRUE)` in R. Open `analysis.ipynb` with the R kernel. The historical notebook retains its original packages and legacy data URL.

## Using the split

Within each class, the script shuffles whole profiles with seed 123 and chooses the cumulative row count closest to 67% along that ordering. Training contains 215 positive and 134 negative records. Testing contains 105 positive and 66 negative records. No identical predictor profile crosses the split.

This is a demonstration split. The descriptive analysis examines all rows. For predictive work, use independent evaluation data and perform feature selection within training folds. No classifier was trained.

## Credits

Michael A. Akinola, with contributions from Afeez A. Oladokun. The notebook credits Dr. Masum Bhuiyanâ€™s STAT 5290 Predictive Analytics course (Spring 2021) for code and notes. The dataset was contributed to UCI by M. M. Faniqul Islam, Rahatara Ferdousi, Sadikur Rahman and Humayra Yasmin Bushra.
