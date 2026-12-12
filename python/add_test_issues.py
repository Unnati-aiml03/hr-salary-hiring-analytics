import pandas as pd, shutil, os

src = "data/hr_salary_raw.csv"
backup = "data/hr_salary_original_kaggle.csv"
if not os.path.exists(backup):
    shutil.copy(src, backup)          # keeps the untouched Kaggle file

df = pd.read_csv(backup, dtype=str)   # read as text so nothing gets reformatted

dup = df.iloc[[0]].copy()             # same EmpID -> duplicate employee ID

fut = df.iloc[[1]].copy()             # new ID, hire date in the future
fut["EmpID"] = "99991"
fut["DateofHire"] = "1/1/2030"

bad = df.iloc[[2]].copy()             # new ID, invalid salary
bad["EmpID"] = "99992"
bad["Salary"] = "0"

pd.concat([df, dup, fut, bad]).to_csv(src, index=False)
print("rows:", len(df), "->", len(df) + 3)