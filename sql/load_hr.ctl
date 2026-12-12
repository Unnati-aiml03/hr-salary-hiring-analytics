-- SQL*Loader control file. Run from repo root: sqlldr USERID=hr/pwd CONTROL=sql/load_hr.ctl
-- hr_clean.csv has a header row and an extra-free column order: employee_id,name,department,job_title,salary,hire_date
OPTIONS (SKIP=1)
LOAD DATA
INFILE 'data/hr_clean.csv'
TRUNCATE INTO TABLE stg_hr
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(employee_id, emp_name, department, job_title, salary, hire_date DATE "YYYY-MM-DD")
