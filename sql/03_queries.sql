-- 03_queries.sql : analysis queries

-- Q1 Average salary per department (compare with data/python_dept_avg.csv and a manual Excel AVERAGE)
SELECT d.dept_name, COUNT(*) headcount, ROUND(AVG(f.salary),2) avg_salary
FROM fact_employee f JOIN dim_department d USING (dept_key)
GROUP BY d.dept_name ORDER BY avg_salary DESC;

-- Q2 RANK vs DENSE_RANK inside each department (ties: 1,1,3 vs 1,1,2)
SELECT d.dept_name, f.employee_id, f.salary,
       RANK()       OVER (PARTITION BY f.dept_key ORDER BY f.salary DESC) sal_rank,
       DENSE_RANK() OVER (PARTITION BY f.dept_key ORDER BY f.salary DESC) sal_dense_rank
FROM fact_employee f JOIN dim_department d USING (dept_key);

-- Q3 Top 3 salary levels per department (DENSE_RANK keeps every tied employee)
SELECT * FROM (
  SELECT d.dept_name, f.employee_id, f.salary,
         DENSE_RANK() OVER (PARTITION BY f.dept_key ORDER BY f.salary DESC) dr
  FROM fact_employee f JOIN dim_department d USING (dept_key))
WHERE dr <= 3 ORDER BY dept_name, dr;

-- Q4 Monthly hiring trend with month-over-month change
SELECT hire_month, hires, hires - LAG(hires) OVER (ORDER BY hire_month) AS mom_change,
       ROUND(100*(hires - LAG(hires) OVER (ORDER BY hire_month))
             / NULLIF(LAG(hires) OVER (ORDER BY hire_month),0),1) AS mom_pct
FROM (SELECT TRUNC(hire_date,'MM') hire_month, COUNT(*) hires FROM fact_employee GROUP BY TRUNC(hire_date,'MM'))
ORDER BY hire_month;

-- Q5 Salary-band distribution by department
SELECT d.dept_name, b.band_name, COUNT(*) employees
FROM fact_employee f JOIN dim_department d USING (dept_key) JOIN dim_salary_band b USING (band_key)
GROUP BY d.dept_name, b.band_name, b.band_key ORDER BY d.dept_name, b.band_key;

-- Q6 Data-quality checks (both should return 0 rows)
SELECT employee_id FROM fact_employee WHERE hire_date > TRUNC(SYSDATE);
SELECT employee_id, COUNT(*) FROM stg_hr GROUP BY employee_id HAVING COUNT(*) > 1;
