# Data provenance

The [UCI Early Stage Diabetes Risk Prediction dataset](https://archive.ics.uci.edu/dataset/529/early) contains questionnaire responses collected at Sylhet Diabetes Hospital in Bangladesh. See UCI for attribution, licensing and study context. Contributors include M. M. Faniqul Islam, Rahatara Ferdousi, Sadikur Rahman and Humayra Yasmin Bushra.

The loader reads `diabetes_data_upload.csv` in the repository root or extracts it from the [source archive](https://archive.ics.uci.edu/static/public/529/early+stage+diabetes+risk+prediction+dataset.zip) in temporary storage. CI verifies the unmodified CSV against SHA-256 `7889d9d0beb7dd1ccc58da99f72763f16afb259b5dbbaa086f8195366ff66137`. Local validation checks structure, completeness and profile consistency. Investigate changes upstream before refreshing the checksum or expected counts.

The raw CSV stays out of Git. Do not attempt re-identification or link small groups to individuals. The split index only applies to the original row order. Public outputs summarise the data and omit patient-level responses.
