-- 02_load.sql : run AFTER sqlldr (or SQL Developer import wizard) has filled stg_hr
INSERT INTO dim_salary_band VALUES (1,'<40K',0,39999.99);
INSERT INTO dim_salary_band VALUES (2,'40-70K',40000,69999.99);
INSERT INTO dim_salary_band VALUES (3,'70-100K',70000,99999.99);
INSERT INTO dim_salary_band VALUES (4,'100K+',100000,999999999);

INSERT INTO dim_department (dept_name) SELECT DISTINCT department FROM stg_hr;
INSERT INTO dim_job (job_title)        SELECT DISTINCT job_title  FROM stg_hr;

INSERT INTO dim_date
SELECT TO_NUMBER(TO_CHAR(d,'YYYYMMDD')), d, EXTRACT(YEAR FROM d), TO_NUMBER(TO_CHAR(d,'Q')),
       EXTRACT(MONTH FROM d), TO_CHAR(d,'Mon'), TRUNC(d,'MM')
FROM (SELECT DATE '2015-01-01' + LEVEL - 1 AS d FROM dual CONNECT BY LEVEL <= 4000);

INSERT INTO fact_employee (employee_id, emp_name, dept_key, job_key, hire_date_key, band_key, hire_date, salary)
SELECT s.employee_id, s.emp_name, d.dept_key, j.job_key,
       TO_NUMBER(TO_CHAR(s.hire_date,'YYYYMMDD')), b.band_key, s.hire_date, s.salary
FROM stg_hr s
JOIN dim_department d  ON d.dept_name = s.department
JOIN dim_job j         ON j.job_title = s.job_title
JOIN dim_salary_band b ON s.salary BETWEEN b.min_salary AND b.max_salary;
COMMIT;

-- Reconciliation: must equal clean_rows in data/dq_summary.csv
SELECT COUNT(*) AS fact_rows FROM fact_employee;
