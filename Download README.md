# Hospital Readmission Analysis | SQL & Power BI

## Project Overview
This data analytics project investigates **hospital readmission patterns among patients with diabetes**. Using SQL for exploratory data analysis (EDA) and Power BI for KPI reporting and dashboard design, the project examines how readmission outcomes vary across patient demographics, hospital utilization, length of stay, and medication patterns.

**Goal:** Describe patterns associated with readmission within 30 days and communicate findings in an accessible dashboard. This is descriptive analysis, **not a predictive model or clinical decision tool**.

## Dataset
- **101,766** hospital encounters (rows)
- **71,518** unique patients (`patient_nbr`)
- **49** original columns
- **Target field:** `readmitted`, with `'<30'` (within 30 days), `'>30'` (after 30 days), and `'NO'` (not readmitted)
- Unit of analysis: **encounter** unless explicitly marked as patient-level

The same patient can have multiple encounters. These rows are retained rather than deleted as duplicates.

## Tools & Skills
- **SQL Server / SSMS:** querying, aggregation, conditional logic, KPI calculations, EDA
- **Power Query / CSV preparation:** null handling, data types, quality profiling, derived categories
- **Power BI / DAX:** measures, charts, slicers, dashboard reporting

## Workflow
1. **Understand and profile data:** inspect fields, missing values, distinct counts, and outcome distribution.
2. **Prepare data:** convert literal `?` and empty markers to missing values; retain meaningful `None` test-result categories; standardize numeric fields and derive analysis bands.
3. **Calculate KPIs:** encounter and patient totals, readmission rates, mean length of stay, average medications and repeat-patient measures.
4. **Perform EDA:** compare rates across age, gender, stay duration, prior inpatient/emergency/outpatient use, medication usage, and admission/discharge codes.
5. **Design Power BI reporting:** build four report pages with slicers, data quality notes, and clearly labeled denominators.

## Key KPI Results
These are **unfiltered, whole-dataset** figures from the original CSV. Filtering in Power BI can change measures.

| Metric | Result |
|---|---:|
| Total hospital encounters | 101,766 |
| Unique patients | 71,518 |
| Encounters readmitted within 30 days | 11,357 |
| 30-day readmission rate (encounter-level) | 11.16% |
| Readmission after 30 days | 34.93% |
| No readmission | 53.91% |
| Any readmission | 46.09% |
| Repeat-patient share | 23.45% |
| Patients with at least one `<30` encounter | 8,834 |
| Patient-level 30-day readmission rate | 12.35% |

**Denominators matter:** encounter-level 30-day readmission rate = encounters marked `<30` / all encounters. Patient-level rate = unique patients with at least one `<30` encounter / unique patients. These metrics answer different questions.

## EDA Questions
- How does 30-day readmission vary by **age** and **gender**?
- How does readmission vary by **hospital length-of-stay band**?
- Are **prior inpatient, outpatient, or emergency visits** associated with different rates?
- How do rates vary with **medication counts and medication changes**?
- How do **admission, discharge, and primary diagnosis codes** compare?

Rates should be interpreted alongside group encounter counts. These are **associations, not evidence of causation**.

## Power BI Dashboard Plan
The planned four-page report is:

1. **Hospital Overview:** KPI cards, outcome distribution, age/gender comparisons.
2. **Patients & Admissions:** demographics, admission type/source, discharge disposition.
3. **Clinical & Utilization:** length of stay, past visits, medications, and diagnosis codes.
4. **Data Quality & Definitions:** missing-data summary, metric definitions, and encounter-versus-patient comparisons.

Suggested slicers: age group, gender, admission type. The dashboard layout is a **design plan**; add a finished `.pbix` and screenshots to this repository when available.

## Files
Suggested repository organization (adjust paths to match your actual upload):

```text
hospital-readmission-analysis/
├── README.md
├── data/
│   ├── diabetes_powerbi_cleaned_encounters.csv
│   ├── diabetes_powerbi_kpis.csv
│   ├── diabetes_powerbi_eda_summary.csv
│   └── diabetes_powerbi_data_quality.csv
├── sql/                 # Add your SSMS KPI and EDA queries
└── dashboard/           # Add your PBIX and dashboard screenshots
```

**Prepared Power BI exports**
- `diabetes_powerbi_cleaned_encounters.csv`: encounter-level dataset with additional readmission flags and grouping columns.
- `diabetes_powerbi_kpis.csv`: overall KPI snapshot and definitions.
- `diabetes_powerbi_eda_summary.csv`: precomputed grouped counts and rates for quick analysis.
- `diabetes_powerbi_data_quality.csv`: original-field missingness and distinct-value summary.

**Power BI tip:** Use the cleaned encounter table for slicer-responsive DAX measures. KPI and EDA summary CSVs are static exports and will not recalculate when an unrelated slicer changes. Exported rate values are on a **0–100 scale**, so do not format them directly with Power BI's Percentage setting (which expects fractions).

## Data Quality & Limitations
- `weight` has approximately **96.9%** literal missing markers, `medical_specialty` **49.1%**, and `payer_code` **39.6%**.
- Admission/source/discharge IDs are source codes; labels require a verified lookup.
- Diagnoses are raw codes unless mapped to documented categories.
- Repeated `patient_nbr` values represent distinct encounters and should not automatically be removed.
- Results describe the available dataset only; they do not establish clinical causes or predict individual risk.

## Future Work
- Complete and publish the Power BI `.pbix` dashboard and screenshots.
- Add SQL scripts used for KPI calculations and EDA.
- Document verified clinical code mappings and record final dashboard findings.

## Project Focus
**Data Analyst contribution:** data profiling, SQL-based EDA, metric definition, Power BI measure design, and interpreting readmission patterns for a general audience.
