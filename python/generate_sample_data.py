"""Generate data/hr_salary_raw.csv with deliberate issues (duplicates, ties, future dates, bad salaries)."""
import numpy as np, pandas as pd
rng = np.random.default_rng(42)
depts = {"Engineering": (70000, 130000), "Sales": (40000, 90000), "HR": (40000, 75000),
         "Finance": (50000, 100000), "Marketing": (42000, 85000), "Education Services": (38000, 70000)}
jobs = ["Analyst", "Associate", "Manager", "Specialist", "Lead"]
rows = []
for i in range(1, 401):
    d = rng.choice(list(depts))
    lo, hi = depts[d]
    sal = int(round(rng.integers(lo, hi), -3))          # rounding to 1000 creates natural salary ties
    hire = pd.Timestamp("2021-01-01") + pd.Timedelta(days=int(rng.integers(0, 365 * 5 + 300)))
    rows.append([1000 + i, f"Employee {i}", d, rng.choice(jobs), sal, hire.strftime("%Y-%m-%d")])
df = pd.DataFrame(rows, columns=["employee_id", "name", "department", "job_title", "salary", "hire_date"])
df = pd.concat([df, df.sample(12, random_state=1)])                      # duplicate employee IDs
df = df.reset_index(drop=True)
df.loc[df.sample(8, random_state=2).index, "hire_date"] = "2031-06-15"   # future hire dates
df.loc[df.sample(3, random_state=3).index, "salary"] = -1                # invalid salary
df.loc[df.sample(5, random_state=4).index, "department"] = " engineering "  # messy text
df.to_csv("data/hr_salary_raw.csv", index=False)
print("rows:", len(df))
