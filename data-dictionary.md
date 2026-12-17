# Data dictionary

The query script uses two related tables supplied for the analysis. This is a query-level field guide, not a certified original schema or data dictionary. Data types below describe the expected logical types; the actual database column types and source definitions have not been independently verified.

## patients

| Field | Expected logical type | Meaning in this analysis |
|---|---|---|
| patient_id | Identifier | Link to lesion records; assumed to identify a patient. |
| age | Numeric | Recorded age in years, grouped into age bands. |
| gender | Category | Recorded gender. |
| skin_cancer_history | Boolean | Positive or negative recorded history flag; exact personal/family history definition unconfirmed. |
| smoke | Boolean | Recorded smoking indicator. |
| drink | Boolean | Recorded alcohol consumption indicator. |
| has_piped_water | Boolean | Recorded household piped-water access. |
| has_sewage_system | Boolean | Recorded sewage-system access. |

## lesions

| Field | Expected logical type | Meaning in this analysis |
|---|---|---|
| patient_id | Identifier | Links each lesion record to the patient table. |
| diagnostic | Category | Recorded lesion diagnosis code (see below). |
| region | Category | Recorded anatomical location of the lesion. |
| diameter_1 | Numeric | First recorded diameter; units unconfirmed. |
| diameter_2 | Numeric | Second recorded diameter; units unconfirmed. |
| itch | Boolean | Recorded itching. |
| hurt | Boolean | Recorded pain. |
| bleed | Boolean | Recorded bleeding. |
| grew | Boolean | Recorded growth. |
| changed | Boolean | Recorded change. |
| elevation | Boolean | Recorded elevation. |
| biopsed | Boolean | Recorded biopsy indicator; preserves source spelling. |

## Diagnosis categories

| Code | Diagnosis | Classification used |
|---|---|---|
| ACK | Actinic keratosis | Precancerous |
| BCC | Basal cell carcinoma | Malignant |
| NEV | Nevus | Benign |
| SEK | Seborrheic keratosis | Benign |
| SCC | Squamous cell carcinoma | Malignant |
| MEL | Melanoma | Malignant |

## Interpretation

A lesion-record count is not necessarily equivalent to a distinct-patient count. Use the query's denominator, and check joins and missing values before applying it to a new extract. The original analysis reported 1,088 patient records and 1,088 lesion records.

For grouped characteristics, a TRUE flag denotes a recorded positive status. A missing flag is not evidence of a negative response. Q1 has an explicit missing-age branch to prevent missing ages from being assigned to the oldest band. Q5 and Q6 lifestyle groups have different definitions: Q5 is mutually exclusive, whereas Q6 includes overlapping groups.
