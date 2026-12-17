# Reported aggregate results

This document records the outputs shared by the analyst for the 21 original questions. These are aggregate figures only, not patient-level data or newly executed SQL results. The original source dataset was not available for independent verification. Refer to [the SQL script](../sql/analysis.sql) for query definitions.

## 1. Patient demographics

### Q1 — Malignant diagnosis records by age group

| Age group | Malignant diagnosis records |
|---|---:|
| 21–30 | 2 |
| 31–40 | 17 |
| 41–50 | 33 |
| 51–60 | 100 |
| 61–70 | 81 |
| 71+ | 113 |
| Total | 346 |

The displayed groups are the groups returned in the reported output. Counts must not be interpreted as age-specific risk.

### Q2 — All lesion diagnosis records by gender

| Gender | Diagnosis records |
|---|---:|
| Male | 726 |
| Female | 362 |
| Total | 1,088 |

### Q3 — Distinct patients with a malignant diagnosis by body region

| Region | Distinct patients |
|---|---:|
| Face | 102 |
| Chest | 52 |
| Nose | 47 |
| Back | 38 |
| Forearm | 25 |
| Arm | 23 |
| Neck | 20 |
| Ear | 17 |
| Thigh | 9 |
| Hand | 7 |
| Lip | 4 |
| Abdomen | 2 |

A patient may be counted in more than one region if the source contains multiple lesions per person.

### Q4 — Positive skin cancer history flag

224 of 1,088 patient records (20.59%). The precise source definition of the history flag is unconfirmed.

## 2. Clinical analysis

### Q1 — Diagnosis distribution

| Diagnosis | Lesion records |
|---|---:|
| ACK | 461 |
| BCC | 273 |
| NEV | 144 |
| SEK | 137 |
| SCC | 56 |
| MEL | 17 |
| Total | 1,088 |

### Q2 — Lesion growth

510 recorded growing lesions.

### Q3 — Reported lesion characteristics

| Characteristic | Count |
|---|---:|
| Itching | 670 |
| Pain | 151 |
| Bleeding | 222 |
| Growth | 510 |
| Change | 99 |
| Elevation | 611 |

Characteristics can overlap and should not be summed as unique lesions.

### Q4 — Biopsy indicator

458 of 1,088 lesions (42.10%) had a positive biopsy indicator.

### Q5 — Average of the two recorded diameter measurements

| Diagnosis | Mean recorded diameter |
|---|---:|
| MEL | 14.09 |
| SCC | 10.46 |
| BCC | 9.97 |
| ACK | 2.62 |
| SEK | 0.80 |
| NEV | 0.67 |

Measurement units are unconfirmed. The mean averages the two recorded diameters for a lesion and then averages across its diagnosis category as in the supplied query. Size alone does not establish malignancy.

## 3. Environmental and anatomical analysis

### Q1 — All lesion records by anatomical region

| Region | Lesion records |
|---|---:|
| Face | 278 |
| Forearm | 219 |
| Chest | 124 |
| Back | 105 |
| Arm | 92 |
| Nose | 68 |
| Hand | 55 |
| Neck | 37 |
| Thigh | 35 |
| Ear | 32 |
| Abdomen | 20 |
| Scalp | 11 |
| Lip | 7 |
| Foot | 5 |
| Total | 1,088 |

### Q2 and Q3 — Infrastructure access

| Indicator | Count |
|---|---:|
| Without piped water | 782 |
| Without sewage system access | 815 |

### Q4 — Biopsied lesion records by region

| Region | Biopsied lesions |
|---|---:|
| Face | 124 |
| Chest | 63 |
| Nose | 54 |
| Back | 45 |
| Forearm | 44 |
| Arm | 37 |
| Neck | 24 |
| Ear | 20 |
| Thigh | 17 |
| Hand | 16 |
| Lip | 6 |
| Abdomen | 5 |
| Foot | 3 |
| Reported total | 458 |

Only regions returned in the reported query output are listed.

### Q5a and Q5b — Observed proportion with malignant diagnoses by infrastructure access

| Infrastructure | Status | Malignant patients | Total patients | Observed proportion |
|---|---|---:|---:|---:|
| Sewage | Without | 175 | 815 | 21.47% |
| Sewage | With | 171 | 273 | 62.64% |
| Piped water | Without | 151 | 782 | 19.31% |
| Piped water | With | 195 | 306 | 63.73% |

The observed differences do not establish causation or demonstrate the effect of infrastructure access on cancer.

## 4. Lifestyle analysis

### Q1 and Q2 — Recorded behaviours

| Indicator | Count |
|---|---:|
| Smokers | 62 |
| Alcohol consumers | 138 |

### Q3 — Diagnosis records among smokers

| Diagnosis | Count |
|---|---:|
| BCC | 30 |
| SCC | 15 |
| ACK | 13 |
| MEL | 2 |
| SEK | 1 |
| NEV | 1 |
| Total | 62 |

### Q4 — Overlap of smoking and alcohol consumption

28 of 62 smokers (45.16%) also reported alcohol consumption.

### Q5 — Mutually exclusive lifestyle groups

| Smoking | Alcohol consumption | Patients | Malignant patients | Observed proportion |
|---|---|---:|---:|---:|
| Yes | Yes | 28 | 23 | 82.14% |
| Yes | No | 34 | 24 | 70.59% |
| No | Yes | 110 | 75 | 68.18% |
| No | No | 916 | 224 | 24.45% |

Each patient is assigned to one group. Group sizes differ considerably, and the percentages are descriptive, unadjusted associations.

### Q6 — Overlapping lifestyle groups

| Group | Total patients | Malignant patients | Observed proportion |
|---|---:|---:|---:|
| Smokers | 62 | 47 | 75.81% |
| Alcohol consumers | 138 | 98 | 71.01% |
| Both smoking and alcohol consumption | 28 | 23 | 82.14% |

The dual-exposure group is included in both the smokers and alcohol consumers groups. These rows are not independent and must not be added together.

---

Dataset provided by 10Alytics. Analysis: Christian Uchendu / POD POLARIS.
