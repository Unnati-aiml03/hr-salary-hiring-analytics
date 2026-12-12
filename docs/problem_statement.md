# Problem Statement and KPI Definitions
**Domain:** HR and education | **Title:** Salary and Hiring Trends by Department

HR leadership cannot see how pay and hiring differ across departments, and data issues (duplicate employee IDs, tied salaries, future hire dates) distort the numbers. This project cleans the HR salary dataset, models it in Oracle, and delivers a Power BI dashboard of salary levels, rankings and hiring momentum.

| KPI | Definition |
|---|---|
| Avg salary by department | AVG(salary) over valid, de-duplicated employees |
| Salary rank | RANK and DENSE_RANK of salary within department |
| Headcount | Distinct valid employees per department |
| Monthly hires | Employees grouped by month of hire_date |
| Hiring MoM % | (hires this month - hires last month) / hires last month |
| Salary band share | % of employees per band (<40K, 40-70K, 70-100K, 100K+) |
| Data-quality rate | clean rows / raw rows |

**Success criteria:** department averages and ranks match a manual calculation; monthly hiring trend is shown; all data issues are documented.
