-- 04_views.sql : views consumed by Power BI
CREATE OR REPLACE VIEW v_dept_avg AS
SELECT d.dept_name, COUNT(*) headcount, ROUND(AVG(f.salary),2) avg_salary,
       MIN(f.salary) min_salary, MAX(f.salary) max_salary
FROM fact_employee f JOIN dim_department d USING (dept_key) GROUP BY d.dept_name;

CREATE OR REPLACE VIEW v_salary_rank AS
SELECT d.dept_name, j.job_title, f.employee_id, f.emp_name, f.salary, b.band_name,
       RANK()       OVER (PARTITION BY f.dept_key ORDER BY f.salary DESC) sal_rank,
       DENSE_RANK() OVER (PARTITION BY f.dept_key ORDER BY f.salary DESC) sal_dense_rank
FROM fact_employee f JOIN dim_department d USING (dept_key)
JOIN dim_job j USING (job_key) JOIN dim_salary_band b USING (band_key);

CREATE OR REPLACE VIEW v_hiring_trend AS
SELECT d.dept_name, TRUNC(f.hire_date,'MM') hire_month, COUNT(*) hires,
       COUNT(*) - LAG(COUNT(*)) OVER (PARTITION BY d.dept_name ORDER BY TRUNC(f.hire_date,'MM')) mom_change
FROM fact_employee f JOIN dim_department d USING (dept_key)
GROUP BY d.dept_name, TRUNC(f.hire_date,'MM');

CREATE OR REPLACE VIEW v_salary_band AS
SELECT d.dept_name, b.band_name, b.band_key, COUNT(*) employees
FROM fact_employee f JOIN dim_department d USING (dept_key) JOIN dim_salary_band b USING (band_key)
GROUP BY d.dept_name, b.band_name, b.band_key;
