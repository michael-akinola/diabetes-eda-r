# Exploring early-stage diabetes risk data in R

How are the class labels distributed, and which recorded symptoms are associated with those labels? This project explores 520 records from the [UCI Early Stage Diabetes Risk Prediction dataset](https://archive.ics.uci.edu/dataset/529/early+stage+diabetes+risk+prediction+dataset) before preparing a train/test split.

[Open the R notebook and view saved results](Diabetes_Data_EDA_in_R.ipynb)

## Class distribution

| Recorded class | Records | Share |
| --- | ---: | ---: |
| Positive | 320 | 61.5% |
| Negative | 200 | 38.5% |

Always predicting the majority class would yield 61.5% accuracy on the full sample. This gives context for future model evaluation. The class proportions describe this dataset only.

## Notebook guide

| Section | What to look for |
| --- | --- |
| 2. Dataset | Inspect the 16 predictors and the class label, including data types and sample rows. |
| 3.1. Exploratory analysis | Check missing values, compare categorical frequencies and examine the age distribution. |
| 3.2. Variable screening | Review the encoding steps and chi-square tests of association between categorical predictors and class. |
| 3.3. Data partition | Assign rows to training and test sets with probabilities of 67% and 33% using seed 123. |

The notebook ends at data partitioning. It does not train or validate a classifier. For future predictive work, repeat variable selection using training data alone to keep the test set independent.

## Run locally

With R and Jupyter installed, run these commands in an R console.

```r
install.packages(c("IRkernel", "funModeling", "naniar", "nortest", "dplyr"))
IRkernel::installspec(user = TRUE)
```

Open the notebook in Jupyter or VS Code, select the R kernel and run the cells in order.

The import cell reads a legacy UCI URL. If it fails, download and extract the dataset from UCI, place `diabetes_data_upload.csv` in the notebook working directory and use the following line in a local copy of the import cell.

```r
diabetes_data <- read.csv("diabetes_data_upload.csv")
```

Package versions are unpinned. The counts above come from the saved notebook output.

## Credits

Michael A. Akinola, with contributions from Afeez A. Oladokun. The notebook credits Dr. Masum Bhuiyan’s STAT 5290 Predictive Analytics course (Spring 2021) for code and notes. The dataset was contributed to UCI by M. M. Faniqul Islam, Rahatara Ferdousi, Sadikur Rahman and Humayra Yasmin Bushra.
