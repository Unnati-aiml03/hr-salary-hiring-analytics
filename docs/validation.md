# Validation: Python vs Power BI vs Oracle vs Manual

| Department | Python avg | Power BI | Oracle `v_dept_avg` | Manual Excel AVERAGE | Match? |
|---|---|---|---|---|---|
| IT/IS | 97,064.64 | 97K (bar chart label) | not run | 97,064.64 | Python = Power BI = Excel |
| Production | 59,953.55 | 59.95K (card, slicer on Production) | not run | 59,953.55 | Python = Power BI = Excel |
| Software Engineering | 94,989.45 | 94.99K (card, slicer on Software Engineering) | not run | 94,989.45 | Python = Power BI = Excel |

## Rank / tie check
- Python (`data/python_salary_ranks.csv`) and Power BI both show RANK and DENSE_RANK differing for Production.
- Tie groups (Production): 57,815 (Bondwell, Betsy; Girifalco, Evelyn) and 63,025 (Sullivan, Timothy; Trang, Mei).
- Example: Barone, Francesco (58,709) has RANK 113 and DENSE_RANK 112; Erilus, Angela (56,847) has RANK 130 and DENSE_RANK 128. The gap grows by one for each tie group above the employee.

## Hiring trend check
`data/python_monthly_hires.csv` should match the Power BI line chart (Hires by Month Start) and the quarterly drill-down chart.
