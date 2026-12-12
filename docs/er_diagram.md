# Star Schema (renders on GitHub)
```mermaid
erDiagram
  FACT_EMPLOYEE }o--|| DIM_DEPARTMENT : dept_key
  FACT_EMPLOYEE }o--|| DIM_JOB : job_key
  FACT_EMPLOYEE }o--|| DIM_DATE : hire_date_key
  FACT_EMPLOYEE }o--|| DIM_SALARY_BAND : band_key
  FACT_EMPLOYEE {
    number employee_id PK
    number dept_key FK
    number job_key FK
    number hire_date_key FK
    number band_key FK
    date hire_date
    number salary
  }
  DIM_DEPARTMENT {
    number dept_key PK
    varchar dept_name
  }
  DIM_JOB {
    number job_key PK
    varchar job_title
  }
  DIM_DATE {
    number date_key PK
    date full_date
    number year_num
    number quarter_num
    number month_num
    date month_start
  }
  DIM_SALARY_BAND {
    number band_key PK
    varchar band_name
    number min_salary
    number max_salary
  }
```
Export to `docs/er_diagram.png` (mermaid.live or draw.io) for submission.
