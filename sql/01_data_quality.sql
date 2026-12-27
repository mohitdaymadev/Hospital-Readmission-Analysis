SELECT COUNT(*) AS encounters, COUNT(DISTINCT encounter_id) AS unique_encounters, COUNT(DISTINCT patient_nbr) AS patients FROM encounters;
SELECT readmitted, COUNT(*) AS encounters FROM encounters GROUP BY readmitted;
SELECT SUM(medical_specialty='?') AS unknown_specialty, SUM(race='?') AS unknown_race FROM encounters;
SELECT COUNT(*) AS expired_or_hospice FROM encounters WHERE discharge_disposition_id IN ('11','13','14','19','20','21');
