# Skin Cancer Risk Analysis

**Healthcare Data Analytics | PostgreSQL | Christian Uchendu (POD POLARIS)**

## Overview

This project explores patterns in skin cancer diagnoses using 1,088 patient records and 1,088 linked lesion records supplied by 10Alytics. The analysis examines demographic, clinical, anatomical, environmental and lifestyle characteristics through 21 SQL research questions. Its purpose is to identify descriptive patterns relevant to prevention, early detection and patient support.

<p align="center"><img src="reports/diagnosis-overview.png" width="560" alt="Diagnosis distribution: 346 malignant and 742 other diagnoses among 1,088 lesion records"></p>

**[View the full 10-slide analysis (PDF)](reports/skin-cancer-analysis.pdf)**

## Key findings

| Area | Reported finding |
|---|---|
| Diagnoses | 346 of 1,088 lesion records were malignant (31.8%). BCC accounted for 273 of the 346 malignant diagnoses (78.9%). |
| Demographics | 294 of 346 malignant diagnosis records were associated with patients aged 51+ (85.0%); the 71+ age group recorded the highest count (113). |
| Clinical | Actinic keratosis was the most frequently recorded diagnosis (461). Itching was reported for 670 lesions and 458 lesions had a recorded biopsy. |
| Anatomy | Face and forearm accounted for 497 of 1,088 lesion records (45.7%). |
| Environment | Observed malignant proportions were higher among patients with recorded piped water or sewage access. These unadjusted associations do not establish causation. |
| Lifestyle | 23 of 28 patients reporting both smoking and alcohol consumption had a malignant diagnosis (82.14%), versus 224 of 916 reporting neither (24.45%). |

## Data and methodology

The patient and lesion tables are linked through `patient_id`. Diagnosis codes BCC, SCC and MEL define the malignant group. The analysis distinguishes lesion counts from distinct patient counts and uses the relevant group denominator for percentage comparisons.

- **PostgreSQL:** joins, conditional aggregation, grouping, distinct counts, ranking, percentage calculations and `UNION ALL`.
- **Analysis:** age and diagnosis distributions, symptom counts, lesion location and biopsy patterns, infrastructure comparisons and lifestyle groups.
- **Visualisation:** bar and doughnut charts prepared in PowerPoint for a concise healthcare analytics presentation.

## Healthcare implications

The analysis supports discussion of sun protection, awareness of suspicious lesions, timely clinical assessment, appropriate follow-up and equitable access to dermatology services. The findings may help frame priorities but are not a clinical risk calculator or evidence of direct causes.

## Repository contents

| File | Purpose |
|---|---|
| [sql/analysis.sql](sql/analysis.sql) | 21 original analytical queries organised into four sections. |
| [results/aggregate-results.md](results/aggregate-results.md) | Reported aggregate outputs and group denominators. |
| [docs/data-dictionary.md](docs/data-dictionary.md) | Tables, fields and interpretation notes for the query script. |
| [reports/skin-cancer-analysis.pdf](reports/skin-cancer-analysis.pdf) | Final portfolio presentation. |
| [reports/diagnosis-overview.png](reports/diagnosis-overview.png) | Preview of the diagnosis distribution. |

## Running the SQL

1. Use an authorised copy of the dataset in PostgreSQL. The original data files are not distributed here.
2. Load the patient and lesion tables as `patients` and `lesions`, with compatible fields and linked patient identifiers.
3. Open `sql/analysis.sql` in pgAdmin or another PostgreSQL client and execute the queries individually, or run the script with `psql`:

```sh
psql -d your_database -v ON_ERROR_STOP=1 -f sql/analysis.sql
```

Replace `your_database` with your own authorised database name. See the [data dictionary](docs/data-dictionary.md). The repository deliberately does not provide speculative table-creation or import commands because the original data types and files have not been independently verified.

## Limitations and reproducibility

- Findings describe the analysed records and may not generalise to the wider population.
- Counts by age or region are not age-specific or region-specific risk estimates.
- Lifestyle and infrastructure comparisons are descriptive and unadjusted. Group sizes differ substantially, and confounding may influence apparent associations.
- The exact definition of the skin cancer history flag and lesion diameter units were not independently confirmed.
- The aggregate outputs were transcribed from the reported analysis, not independently rerun against the source data. A defensive missing-age branch was added to the SQL; the reported results remain those of the original analysis.

## Attribution and responsible data use

Dataset provided by **10Alytics**. Original upstream dataset source and redistribution terms have not been confirmed. No patient-level data, patient identifiers, raw records or credentials are included.

Analysis and visualisation: **Christian Uchendu**, POD POLARIS.

The supplied data and project materials should only be shared or redistributed with appropriate authorisation. No licence is asserted for the original dataset.
