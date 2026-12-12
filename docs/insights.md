# Insights Summary
Source: "Human Resources Data Set" by Dr. Rich (Kaggle). 311 clean employees after cleaning.

1. **IT/IS and Software Engineering pay most.** Average salary is 97,064.64 (IT/IS, 50 employees) and 94,989.45 (Software Engineering, 11 employees). Production is lowest at 59,953.55.
2. **Production dominates headcount:** 209 of 311 employees (about 67%), so company-wide averages are pulled toward Production pay.
3. **Executive Office is a single employee** (250,000), so its "average" is not a real department average and should be read with care.
4. **Salary bands:** 222 employees are in 40-70K, 64 in 70-100K and 25 in 100K+. Nobody earns under 40K, so the <40K band is empty.
5. **Hiring trend by month:** hiring comes in two main waves. The quarterly view peaks in Q3 2011 (about 23 hires) and Q3 2013 (about 21 hires), with a smaller bump in Q3 2014. Hiring is low before 2010 and after 2015.
6. **Hiring is seasonal:** across all years, Q1 and Q3 are the busiest quarters (about 104 and 103 hires) and Q4 is the quietest (about 37).
7. **Salary ties:** two tie groups exist in Production (57,815: Bondwell and Girifalco; 63,025: Sullivan and Trang). RANK skips numbers after ties while DENSE_RANK does not, so DENSE_RANK is better for "top N pay levels". Example: Barone, Francesco has RANK 113 and DENSE_RANK 112.
8. **Data quality:** 99.04% of rows were kept (314 raw, 311 clean). The original Kaggle file was already clean, so 3 test rows (1 duplicate ID, 1 future hire date, 1 zero salary) were added to demonstrate the cleaning rules.
