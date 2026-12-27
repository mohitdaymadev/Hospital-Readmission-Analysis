-- Patients who died or left for hospice cannot be readmitted in the usual way, so they are excluded.
DROP TABLE IF EXISTS fact_encounters;
CREATE TABLE fact_encounters AS
WITH e AS (
  SELECT *, CAST(diag_1 AS REAL) AS dx FROM encounters
  WHERE discharge_disposition_id NOT IN ('11','13','14','19','20','21'))
SELECT CAST(encounter_id AS INTEGER) AS encounter_id, CAST(patient_nbr AS INTEGER) AS patient_id,
  gender, CASE WHEN race='?' THEN 'Unknown' ELSE race END AS race,
  CASE WHEN age IN ('[0-10)','[10-20)','[20-30)') THEN '00-29' WHEN age IN ('[30-40)','[40-50)') THEN '30-49'
       WHEN age IN ('[50-60)','[60-70)') THEN '50-69' ELSE '70+' END AS age_band,
  CASE admission_type_id WHEN '1' THEN 'Emergency' WHEN '2' THEN 'Urgent' WHEN '3' THEN 'Elective' ELSE 'Other or unknown' END AS admission_type,
  CASE WHEN discharge_disposition_id='1' THEN 'Home' WHEN discharge_disposition_id IN ('6','8') THEN 'Home with care'
       WHEN discharge_disposition_id IN ('2','3','4','5','22','23','24') THEN 'Another facility' ELSE 'Other or unknown' END AS discharge_group,
  CASE WHEN diag_1 LIKE '250%' THEN 'Diabetes' WHEN diag_1 LIKE 'V%' OR diag_1 LIKE 'E%' OR diag_1='?' THEN 'Other'
       WHEN dx >= 390 AND dx < 460 OR dx >= 785 AND dx < 786 THEN 'Circulatory'
       WHEN dx >= 460 AND dx < 520 OR dx >= 786 AND dx < 787 THEN 'Respiratory'
       WHEN dx >= 520 AND dx < 580 OR dx >= 787 AND dx < 788 THEN 'Digestive'
       WHEN dx >= 580 AND dx < 630 OR dx >= 788 AND dx < 789 THEN 'Genitourinary'
       WHEN dx >= 800 AND dx < 1000 THEN 'Injury' WHEN dx >= 710 AND dx < 740 THEN 'Musculoskeletal'
       WHEN dx >= 140 AND dx < 240 THEN 'Neoplasms' ELSE 'Other' END AS diagnosis_group,
  CAST(time_in_hospital AS INTEGER) AS stay_days,
  CASE WHEN CAST(time_in_hospital AS INTEGER) <= 2 THEN '1. 1-2 days' WHEN CAST(time_in_hospital AS INTEGER) <= 4 THEN '2. 3-4 days'
       WHEN CAST(time_in_hospital AS INTEGER) <= 7 THEN '3. 5-7 days' ELSE '4. 8-14 days' END AS stay_band,
  CASE WHEN CAST(num_medications AS INTEGER) <= 10 THEN '1. 10 or fewer' WHEN CAST(num_medications AS INTEGER) <= 20 THEN '2. 11-20'
       ELSE '3. 21+' END AS medication_band,
  CASE WHEN number_inpatient='0' THEN '0' WHEN number_inpatient='1' THEN '1' WHEN number_inpatient='2' THEN '2' ELSE '3+' END AS prior_inpatient,
  CASE WHEN number_emergency='0' THEN '0' WHEN number_emergency='1' THEN '1' ELSE '2+' END AS prior_emergency,
  CASE WHEN A1Cresult='None' OR A1Cresult='' THEN 'Not tested' WHEN A1Cresult='Norm' THEN 'Normal' ELSE 'High' END AS a1c_result,
  insulin, CASE change WHEN 'Ch' THEN 'Changed' ELSE 'Unchanged' END AS medication_change,
  CASE WHEN readmitted='<30' THEN 1 ELSE 0 END AS readmit_30
FROM e;

-- One row per patient, for visit-frequency analysis
DROP TABLE IF EXISTS dim_patient;
CREATE TABLE dim_patient AS
SELECT patient_id, COUNT(*) AS encounter_count,
  CASE WHEN COUNT(*) = 1 THEN '1 visit' WHEN COUNT(*) <= 3 THEN '2-3 visits' ELSE '4+ visits' END AS patient_group
FROM fact_encounters GROUP BY patient_id;
