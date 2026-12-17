/*
SKIN CANCER RISK ANALYSIS | HEALTHCARE DATA ANALYTICS
Christian Uchendu | POD POLARIS
Database: PostgreSQL | Dataset provided by 10Alytics

Tables: patients, lesions
Link: patients.patient_id = lesions.patient_id

Malignant codes: BCC (basal cell carcinoma), SCC (squamous cell
carcinoma), MEL (melanoma).
Other diagnoses: ACK (actinic keratosis, precancerous), NEV (nevus),
SEK (seborrheic keratosis).

21 original analytical questions. The queries are read-only.
A defensive NULL-age branch has been added; comments have been clarified.
This repository contains reported results from the original analysis.
The SQL was not independently executed against the original dataset.
No raw dataset is included; obtain authorised access before running.
*/

-- =========================================================
-- SECTION 1: PATIENT DEMOGRAPHICS
-- =========================================================

-- Q1. Which age group has the highest number of malignant diagnoses?
SELECT
    CASE
        WHEN p.age IS NULL THEN 'Unknown' -- Defensive handling of missing ages.
        WHEN p.age <= 20 THEN '0-20'
        WHEN p.age <= 30 THEN '21-30'
        WHEN p.age <= 40 THEN '31-40'
        WHEN p.age <= 50 THEN '41-50'
        WHEN p.age <= 60 THEN '51-60'
        WHEN p.age <= 70 THEN '61-70'
        ELSE '71+'
    END AS age_group,
    COUNT(*) AS malignant_lesion_diagnoses
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
WHERE l.diagnostic IN ('BCC', 'SCC', 'MEL')
GROUP BY age_group
ORDER BY malignant_lesion_diagnoses DESC;


-- Q2. What is the distribution of diagnoses between male and female patients?
-- Counts lesion diagnosis records, not unique patients.
SELECT
    p.gender,
    COUNT(*) AS total_diagnosis_records
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
GROUP BY p.gender
ORDER BY total_diagnosis_records DESC;


-- Q3. Which body regions have the highest number of patients with malignant diagnoses?
-- Counts each patient once per body region.
SELECT
    l.region,
    COUNT(DISTINCT l.patient_id) AS patients_with_malignant_diagnosis
FROM lesions l
WHERE l.diagnostic IN ('BCC', 'SCC', 'MEL')
GROUP BY l.region
ORDER BY patients_with_malignant_diagnosis DESC;


-- Q4. How many patient records have a positive skin cancer history flag?
SELECT
    COUNT(*) AS patients_with_skin_cancer_history
FROM patients
WHERE skin_cancer_history = TRUE;


-- =========================================================
-- SECTION 2: CLINICAL ANALYSIS
-- =========================================================

-- Q1. Which diagnosis category appears most frequently?
SELECT
    diagnostic,
    COUNT(*) AS total_lesions
FROM lesions
GROUP BY diagnostic
ORDER BY total_lesions DESC;


-- Q2. How many lesions were reported as growing?
SELECT
    COUNT(*) AS total_growing_lesions
FROM lesions
WHERE grew = TRUE;


-- Q3. Which lesion symptoms are most commonly reported?
SELECT
    SUM(CASE WHEN itch = TRUE THEN 1 ELSE 0 END) AS itching,
    SUM(CASE WHEN hurt = TRUE THEN 1 ELSE 0 END) AS painful,
    SUM(CASE WHEN bleed = TRUE THEN 1 ELSE 0 END) AS bleeding,
    SUM(CASE WHEN grew = TRUE THEN 1 ELSE 0 END) AS growing,
    SUM(CASE WHEN changed = TRUE THEN 1 ELSE 0 END) AS changed,
    SUM(CASE WHEN elevation = TRUE THEN 1 ELSE 0 END) AS elevated
FROM lesions;


-- Q4. How many lesions were biopsied?
-- Source column is spelled "biopsed" in the dataset.
SELECT
    COUNT(*) AS total_biopsied_lesions
FROM lesions
WHERE biopsed = TRUE;


-- Q5. Which diagnosis type has the highest average lesion diameter?
-- Uses the mean of diameter_1 and diameter_2 as the lesion size measure.
SELECT
    diagnostic,
    ROUND(AVG((diameter_1 + diameter_2) / 2)::numeric, 2)
        AS average_lesion_diameter
FROM lesions
GROUP BY diagnostic
ORDER BY average_lesion_diameter DESC;


-- =========================================================
-- SECTION 3: ENVIRONMENTAL AND ANATOMICAL ANALYSIS
-- =========================================================

-- Q1. Which body region has the highest number of diagnosed cases?
SELECT
    region,
    COUNT(*) AS total_diagnosis_records
FROM lesions
GROUP BY region
ORDER BY total_diagnosis_records DESC;


-- Q2. How many patients lack access to piped water?
SELECT
    COUNT(*) AS patients_without_piped_water
FROM patients
WHERE has_piped_water = FALSE;


-- Q3. How many patients do not have access to a sewage system?
SELECT
    COUNT(*) AS patients_without_sewage_system
FROM patients
WHERE has_sewage_system = FALSE;


-- Q4. Which body regions have the highest number of biopsied lesions?
SELECT
    region,
    COUNT(*) AS total_biopsied_lesions
FROM lesions
WHERE biopsed = TRUE
GROUP BY region
ORDER BY total_biopsied_lesions DESC;


-- Q5a. Compare observed malignant diagnosis proportions by sewage-system access.
-- A patient is counted once in each access group.
SELECT
    p.has_sewage_system,
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END) AS patients_with_malignant_diagnosis,
    COUNT(DISTINCT p.patient_id) AS total_patients,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    ) AS malignant_diagnosis_percentage
FROM patients p
LEFT JOIN lesions l ON p.patient_id = l.patient_id
GROUP BY p.has_sewage_system
ORDER BY p.has_sewage_system;


-- Q5b. Compare observed malignant diagnosis proportions by piped-water access.
SELECT
    p.has_piped_water,
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END) AS patients_with_malignant_diagnosis,
    COUNT(DISTINCT p.patient_id) AS total_patients,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    ) AS malignant_diagnosis_percentage
FROM patients p
LEFT JOIN lesions l ON p.patient_id = l.patient_id
GROUP BY p.has_piped_water
ORDER BY p.has_piped_water;


-- =========================================================
-- SECTION 4: LIFESTYLE ANALYSIS
-- =========================================================

-- Q1. How many patients are smokers?
SELECT
    COUNT(*) AS total_smokers
FROM patients
WHERE smoke = TRUE;


-- Q2. How many patients consume alcohol?
SELECT
    COUNT(*) AS total_alcohol_consumers
FROM patients
WHERE drink = TRUE;


-- Q3. Which diagnosis types are most common among smokers?
SELECT
    l.diagnostic,
    COUNT(*) AS total_diagnoses_among_smokers
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
WHERE p.smoke = TRUE
GROUP BY l.diagnostic
ORDER BY total_diagnoses_among_smokers DESC;


-- Q4. What percentage of smokers also consume alcohol?
SELECT
    COUNT(*) AS total_smokers,
    SUM(CASE WHEN drink = TRUE THEN 1 ELSE 0 END)
        AS smokers_who_drink,
    ROUND(
        100.0 * SUM(CASE WHEN drink = TRUE THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS percentage_of_smokers_who_drink
FROM patients
WHERE smoke = TRUE;


-- Q5. Compare malignant diagnosis percentages across smoking/drinking groups.
SELECT
    p.smoke,
    p.drink,
    COUNT(DISTINCT p.patient_id) AS total_patients,
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END) AS malignant_patients,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    ) AS malignant_percentage
FROM patients p
LEFT JOIN lesions l ON p.patient_id = l.patient_id
GROUP BY p.smoke, p.drink
ORDER BY malignant_percentage DESC;


-- Q6. Compare malignant diagnosis percentages for smokers, alcohol consumers,
-- and patients who both smoke and consume alcohol.
-- Note: these groups overlap; this is a descriptive comparison.
SELECT
    'Smokers' AS lifestyle_group,
    COUNT(DISTINCT p.patient_id) AS total_patients,
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END) AS malignant_patients,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    ) AS malignant_percentage
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
WHERE p.smoke = TRUE

UNION ALL

SELECT
    'Alcohol Consumers',
    COUNT(DISTINCT p.patient_id),
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END),
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    )
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
WHERE p.drink = TRUE

UNION ALL

SELECT
    'Smokers & Alcohol Consumers',
    COUNT(DISTINCT p.patient_id),
    COUNT(DISTINCT CASE
        WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN p.patient_id
    END),
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN l.diagnostic IN ('BCC', 'SCC', 'MEL')
            THEN p.patient_id
        END)
        / NULLIF(COUNT(DISTINCT p.patient_id), 0),
        2
    )
FROM patients p
JOIN lesions l ON p.patient_id = l.patient_id
WHERE p.smoke = TRUE
  AND p.drink = TRUE;
