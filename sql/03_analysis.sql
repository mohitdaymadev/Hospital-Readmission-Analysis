-- name: kpi
SELECT COUNT(readmit_30) AS total, SUM(readmit_30) AS events, ROUND(100.0*AVG(readmit_30),2) AS rate_pct FROM fact_encounters;

-- name: prior_inpatient
-- Inpatient visits in prior year
SELECT prior_inpatient AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: prior_emergency
-- Emergency visits in prior year
SELECT prior_emergency AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: age
-- Age group
SELECT age_band AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: diagnosis
-- Primary diagnosis group
SELECT diagnosis_group AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: discharge
-- Discharged to
SELECT discharge_group AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: stay
-- Length of stay
SELECT stay_band AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: medications
-- Medications given
SELECT medication_band AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: a1c
-- HbA1c test result
SELECT a1c_result AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: insulin
-- Insulin
SELECT insulin AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: change
-- Diabetes medication
SELECT medication_change AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: admission
-- Admission type
SELECT admission_type AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: gender
-- Gender
SELECT gender AS label, COUNT(readmit_30) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct
FROM fact_encounters 
GROUP BY 1 HAVING COUNT(readmit_30) > 0 ORDER BY 1;

-- name: frequent_patients
WITH p AS (SELECT patient_id, COUNT(*) AS visits, SUM(readmit_30) AS readmits FROM fact_encounters GROUP BY patient_id),
g AS (SELECT CASE WHEN visits=1 THEN '1 visit' WHEN visits<=3 THEN '2-3 visits' ELSE '4+ visits' END AS patient_group, * FROM p)
SELECT patient_group, COUNT(*) AS patients, SUM(visits) AS encounters, SUM(readmits) AS readmissions,
  ROUND(100.0*SUM(readmits)/SUM(SUM(readmits)) OVER (),1) AS share_of_readmissions
FROM g GROUP BY patient_group ORDER BY patient_group;

-- name: diagnosis_rank
SELECT age_band, diagnosis_group, COUNT(*) AS encounters, ROUND(100.0*AVG(readmit_30),1) AS rate_pct,
  RANK() OVER (PARTITION BY age_band ORDER BY AVG(readmit_30) DESC) AS rank_in_age
FROM fact_encounters GROUP BY age_band, diagnosis_group HAVING COUNT(*) >= 200 ORDER BY age_band, rank_in_age;

-- name: risk_combo
SELECT prior_inpatient, discharge_group, COUNT(*) AS total, SUM(readmit_30) AS events,
  ROUND(100.0*AVG(readmit_30),1) AS rate_pct FROM fact_encounters GROUP BY 1,2 ORDER BY 1,2;
