# Tableau Public build guide

Connect to `tableau_extract.csv`.

Calculated field **30-day readmission rate**: `SUM([readmit_30]) / COUNT([readmit_30])`

## Dashboard 1: Overview

- Bar sheet: `prior_inpatient` against 30-day readmission rate. Title it "Inpatient visits in prior year".
- Bar sheet: `prior_emergency` against 30-day readmission rate. Title it "Emergency visits in prior year".
- Bar sheet: `age_band` against 30-day readmission rate. Title it "Age group".
- KPI sheet: record count, event count and the rate.

## Dashboard 2: Risk drivers

- Highlight table: the two factors in `images/risk_heatmap.png`, colored by 30-day readmission rate.
- Bar sheet: Primary diagnosis group.
- Bar sheet: Discharged to.
- Bar sheet: Length of stay.

Add filter actions between sheets, then File > Save to Tableau Public and put the link in the main README.
