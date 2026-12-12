# Power BI Build Guide -> save as `powerbi/hr_dashboard.pbix`
(.pbix files can only be created in Power BI Desktop; follow these steps.)

1. **Get Data -> Oracle Database**: import FACT_EMPLOYEE, DIM_DEPARTMENT, DIM_JOB, DIM_DATE, DIM_SALARY_BAND and views V_SALARY_RANK, V_HIRING_TREND. (No Oracle? Import `data/hr_clean.csv` instead.)
2. **Model:** relationships on dept_key, job_key, hire_date_key -> date_key, band_key (many-to-one, single direction). Mark DIM_DATE as the date table.
3. **Sort:** month_name by month_num; band_name by band_key.

## DAX measures
```
Headcount     = DISTINCTCOUNT(FACT_EMPLOYEE[EMPLOYEE_ID])
Avg Salary    = AVERAGE(FACT_EMPLOYEE[SALARY])
Hires         = COUNTROWS(FACT_EMPLOYEE)
Hires PM      = CALCULATE([Hires], DATEADD(DIM_DATE[FULL_DATE], -1, MONTH))
Hires MoM %   = DIVIDE([Hires] - [Hires PM], [Hires PM])
Dept Avg Rank = RANKX(ALL(DIM_DEPARTMENT[DEPT_NAME]), [Avg Salary], , DESC, DENSE)
```
## Page layout
- Cards: Headcount, Avg Salary, DQ rate (import `data/dq_summary.csv`)
- Clustered bar: Avg Salary by Department
- Line chart: Hires by DIM_DATE[MONTH_START], department as legend
- Column chart: Employees by Salary Band
- Matrix: Department > Job > Employee with salary, RANK and DENSE_RANK from V_SALARY_RANK
## Slicers
Department, Year, Job Title, Salary Band
## Drill-down
Hierarchies Department > Job Title > Employee and Year > Quarter > Month; enable drill mode on bar and line charts; add a drill-through page per department.
