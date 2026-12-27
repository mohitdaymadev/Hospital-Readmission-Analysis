![Hospital Readmission Analysis](images/banner.png)

**Which diabetes patients return within 30 days, and where should follow-up focus?**

[Problem](#business-problem) · [Insights](#key-insights) · [Dashboards](#dashboards) · [SQL](#sql-highlight) · [Actions](#recommendations) · [Run it](#how-to-reproduce)

## Business problem
- Which patient histories go with early readmission?
- Does discharge destination matter?
- How concentrated are readmissions?

## Results at a glance
| Encounters analyzed | Readmissions | 30-day readmission rate |
|---|---|---|
| 99,343 | 11,314 | 11.4% |

## Dataset
Diabetes 130-US Hospitals, 1999-2008 (UCI Machine Learning Repository, CC BY 4.0). Copy used: https://github.com/AkankshaUtreja/Diabetic-Patients-Readmission-Prediction

| Table | Rows | Contents |
|---|---|---|
| `encounters` | 101,766 | Demographics, visit history, diagnosis, treatment, readmission |

Encounters ending in death or hospice discharge are excluded. See the [data dictionary](docs/DATA_DICTIONARY.md).

## Workflow
![Workflow](images/workflow.png)

## Data model
![Data model](images/data_model.png)

## Key insights
![Key insights](images/key_insights.png)

## Where risk combines
![Heatmap](images/risk_heatmap.png)

## Dashboards
> The dashboard images are design previews generated from the project data.

### 1. Readmission Overview
![Readmission Overview](images/dashboard_1.png)

### 2. Visit History
![Visit History](images/dashboard_2.png)

### 3. Hospital Stay and Discharge
![Hospital Stay and Discharge](images/dashboard_3.png)

### 4. Diabetes Care
![Diabetes Care](images/dashboard_4.png)

## SQL highlight
```sql
WITH p AS (SELECT patient_id, COUNT(*) AS visits, SUM(readmit_30) AS readmits FROM fact_encounters GROUP BY patient_id),
g AS (SELECT CASE WHEN visits=1 THEN '1 visit' WHEN visits<=3 THEN '2-3 visits' ELSE '4+ visits' END AS patient_group, * FROM p)
SELECT patient_group, COUNT(*) AS patients, SUM(visits) AS encounters, SUM(readmits) AS readmissions,
  ROUND(100.0*SUM(readmits)/SUM(SUM(readmits)) OVER (),1) AS share_of_readmissions
FROM g GROUP BY patient_group ORDER BY patient_group;
```

## Recommendations
![Action plan](images/action_plan.png)

1. **Flag at discharge:** Mark patients with 2 or more prior inpatient visits.
2. **Follow up fast:** Offer a call or appointment within 7 days to flagged patients.
3. **Smooth transfers:** Review handover notes for transfers to other facilities.
4. **Pilot and measure:** Compare readmissions with and without the programme.

## Excel workbook
`excel/hospital-readmission-analysis.xlsx` holds a summary of rate gaps, factor breakdowns with charts, a risk matrix and a what-if scenario with editable assumptions.

## Limitations
- Data is from 1999-2008 and covers diabetes-related encounters only.
- No admission dates, so visit order is not analyzed.
- Frequent patients naturally account for more readmissions.
- Associations only. This is not clinical guidance.

## How to reproduce
1. In [DB Browser for SQLite](https://sqlitebrowser.org), import every CSV in `data/` as a table with the same name (column names in first line).
2. Run the files in `sql/` in order, writing changes after script 02.
3. Follow [the Power BI guide](powerbi/BUILD_GUIDE.md) and [the Tableau guide](tableau/BUILD_GUIDE.md).

## Repository structure
```
├── data/        source tables
├── sql/         quality checks, data model, analysis
├── excel/       KPI workbook and scenario
├── powerbi/     model tables, DAX, theme, guide
├── tableau/     extract and guide
├── images/      banner, diagrams, previews
└── docs/        data dictionary
```

## Data credit
Strack et al. (2014), Diabetes 130-US Hospitals, UCI Machine Learning Repository, CC BY 4.0.
