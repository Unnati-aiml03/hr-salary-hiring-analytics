# Salary and Hiring Trends by Department
Author: Unnati Kumari, Roll No. 2500321530214


**Domain:** HR and education | **Stack:** Python (pandas), Oracle SQL, Power BI


**Data:** "Human Resources Data Set" by Dr. Rich, Kaggle (HRDataset_v14)

## Problem
HR cannot compare pay and hiring across departments because data issues (duplicate IDs, tied salaries, future hire dates) distort the numbers. See `docs/problem_statement.md`.

## Architecture
`hr_salary_raw.csv` -> Python cleaning -> `hr_clean.csv` + `rejected_rows.csv` -> Power BI dashboard. Oracle star schema and views are provided in `sql/` (see Status).

## Run order
1. `pip install pandas numpy tabulate`
2. Put the Kaggle file at `data/hr_salary_raw.csv`
3. (Optional) `python python/add_test_issues.py` to add 3 test rows
4. `python python/clean_hr_data.py`
5. Oracle (optional): `sql/01_ddl.sql`, load `data/hr_clean.csv` into `stg_hr`, then `02_load.sql`, `04_views.sql`, `03_queries.sql`
6. Open `powerbi/hr_dashboard.pbix`

## Data issues handled
Duplicate IDs (first kept, rest quarantined), future hire dates (quarantined), invalid salary (removed), salary ties (kept; RANK and DENSE_RANK), messy department text (normalised).

**Test rows:** the original Kaggle file had no such issues, so 3 test rows were added with `python/add_test_issues.py` (1 duplicate ID, 1 future hire date, 1 zero salary). The untouched original is `data/hr_salary_original_kaggle.csv`. `python/generate_sample_data.py` was used for early testing only.

## Results
314 raw rows, 311 clean rows, 99.04% data-quality rate. Key findings: `docs/insights.md`. Validation: `docs/validation.md`. Screenshots: `docs/screenshots/`. Star schema: `docs/er_diagram.png`.

## Status
- Python cleaning, data-quality report, Power BI dashboard (slicers, drill-down, salary bands, rank table): done and checked against Python results.
- Oracle SQL scripts (DDL, load, queries, views): written but not executed, so no Oracle result screenshots are included.
- Demo video: see `video/demo_link.md`.
