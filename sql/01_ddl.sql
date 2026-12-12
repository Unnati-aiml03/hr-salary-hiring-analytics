-- 01_ddl.sql : Oracle star schema
CREATE TABLE stg_hr (
  employee_id NUMBER, emp_name VARCHAR2(100), department VARCHAR2(60),
  job_title VARCHAR2(100), salary NUMBER(10,2), hire_date DATE);

CREATE TABLE dim_department (
  dept_key  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  dept_name VARCHAR2(60) NOT NULL UNIQUE);

CREATE TABLE dim_job (
  job_key   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  job_title VARCHAR2(100) NOT NULL UNIQUE);

CREATE TABLE dim_date (
  date_key NUMBER(8) PRIMARY KEY, full_date DATE NOT NULL, year_num NUMBER(4),
  quarter_num NUMBER(1), month_num NUMBER(2), month_name VARCHAR2(12), month_start DATE);

CREATE TABLE dim_salary_band (
  band_key NUMBER PRIMARY KEY, band_name VARCHAR2(20), min_salary NUMBER, max_salary NUMBER);

CREATE TABLE fact_employee (
  employee_id   NUMBER PRIMARY KEY,
  emp_name      VARCHAR2(100),
  dept_key      NUMBER NOT NULL REFERENCES dim_department(dept_key),
  job_key       NUMBER NOT NULL REFERENCES dim_job(job_key),
  hire_date_key NUMBER(8) NOT NULL REFERENCES dim_date(date_key),
  band_key      NUMBER NOT NULL REFERENCES dim_salary_band(band_key),
  hire_date     DATE NOT NULL,
  salary        NUMBER(10,2) NOT NULL CHECK (salary > 0));

-- CHECK constraints cannot call SYSDATE, so block future hire dates with a trigger
CREATE OR REPLACE TRIGGER trg_no_future_hire
BEFORE INSERT OR UPDATE ON fact_employee FOR EACH ROW
BEGIN
  IF :NEW.hire_date > TRUNC(SYSDATE) THEN
    RAISE_APPLICATION_ERROR(-20001, 'hire_date cannot be in the future');
  END IF;
END;
/
