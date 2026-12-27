# Data dictionary

## dim_patient

| Column | Type | Example |
|---|---|---|
| patient_id | Number | 135 |
| encounter_count | Number | 2 |
| patient_group | Text / date | 2-3 visits |

## fact_encounters

| Column | Type | Example |
|---|---|---|
| encounter_id | Number | 2278392 |
| patient_id | Number | 8222157 |
| gender | Text / date | Female |
| race | Text / date | Caucasian |
| age_band | Text / date | 00-29 |
| admission_type | Text / date | Other or unknown |
| discharge_group | Text / date | Other or unknown |
| diagnosis_group | Text / date | Diabetes |
| stay_days | Number | 1 |
| stay_band | Text / date | 1. 1-2 days |
| medication_band | Text / date | 1. 10 or fewer |
| prior_inpatient | Text / date | 0 |
| prior_emergency | Number | 0 |
| a1c_result | Text / date | Not tested |
| insulin | Text / date | No |
| medication_change | Text / date | Unchanged |
| readmit_30 | Number | 0 |
