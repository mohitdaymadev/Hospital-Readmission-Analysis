# Power BI report build guide

1. Get data > Text/CSV and load every file in `data/`. Apply `theme.json` (View > Themes > Browse).
2. Create the relationships below (one to many, single direction).
   - `dim_patient` to `fact_encounters` on patient_id
3. Create each measure in `measures.dax`. Format % measures as percentages.
4. Build four pages to match `../images/dashboard_1.png` to `dashboard_4.png`.

## Page 1: Readmission Overview

Cards: Encounters, Readmissions, 30-day readmission rate, Patients in source

| Visual | Type | Field |
|---|---|---|
| Encounters by age | Donut | age_band |
| Readmission by age | Clustered column | age_band |
| Readmission by primary diagnosis | Clustered bar | diagnosis_group |
| Readmission by admission type | Clustered column | admission_type |

## Page 2: Visit History

Cards: 3+ prior inpatient, No prior inpatient, 2+ prior emergency, Share from 4+ encounter patients

| Visual | Type | Field |
|---|---|---|
| By prior inpatient visits | Clustered column | prior_inpatient |
| By prior emergency visits | Clustered column | prior_emergency |
| Share of readmissions by patient group | Clustered bar | patient_id (group by encounter count, see sql/03_analysis.sql) |
| Prior visits x discharge (rate %) | Matrix | the two bands in the title |

## Page 3: Hospital Stay and Discharge

Cards: Transferred, Sent home, 8-14 day stay, 1-2 day stay

| Visual | Type | Field |
|---|---|---|
| By discharge destination | Clustered bar | discharge_group |
| By length of stay | Clustered column | stay_band |
| By medications given | Clustered column | medication_band |
| Encounters by length of stay | Clustered column | stay_band |

## Page 4: Diabetes Care

Cards: No HbA1c recorded, HbA1c high, Insulin reduced, Medication changed

| Visual | Type | Field |
|---|---|---|
| By HbA1c result | Clustered column | a1c_result |
| By insulin | Clustered column | insulin |
| By medication change | Clustered column | medication_change |
| HbA1c testing | Donut | a1c_result |

Where a field is written as a SQL expression, create it as a column first. Save as `hospital-readmission-analysis.pbix`.
