# HR Analytics: Employee Attrition & Performance Insights

An end-to-end HR analytics project that cleans, analyzes, and visualizes employee data to uncover the key drivers of attrition, job satisfaction, and performance — using **Python (Pandas)**, **SQL**, and **Power BI**.

## Problem Statement

Organizations often struggle to identify the key factors contributing to employee attrition, low job satisfaction, and workforce performance. HR teams require a centralized and interactive dashboard to monitor employee demographics, satisfaction levels, performance ratings, promotions, salary distribution, and attrition trends. The objective of this project is to analyze HR data and provide actionable insights that help improve employee retention, workforce planning, and overall organizational performance.

## Dataset

- **1,480 employee records**, 38 attributes
- Covers 3 departments: Sales, Research & Development, Human Resources
- Fields include demographics (Age, Gender, Marital Status, Education Field), compensation (Monthly Income, Salary Slab), engagement scores (Job Satisfaction, Work-Life Balance, Environment Satisfaction), performance (Performance Rating, Percent Salary Hike), tenure (Years at Company, Years Since Last Promotion), and the target field **Attrition**.

## Repository Contents

| File | Description |
|---|---|
| `HR_Analytics.csv` | Raw dataset |
| `HR_cleaned_data.xls` | Cleaned dataset after preprocessing |
| `HR_analysis.ipynb` | Python notebook — data cleaning & exploration |
| `HR_Analytics_Business_Queries.sql` | SQL queries answering key HR business questions |
| `HR_Analytics_Theme.json` | Power BI custom theme file |
| Dashboard screenshots | Power BI dashboard pages (Performance & Satisfaction / Attrition & Workforce) |
| `Problem_Statement.docx` | Full problem statement |
| `HR_Analytics_Project_Report.docx` | Full project report with findings & recommendations |

## Tools & Methodology

1. **Data Cleaning (Python / Pandas)** — inspected structure and nulls, imputed missing `YearsWithCurrManager` values using the median per Job Role, checked for duplicates.
2. **Business Analysis (SQL)** — headcount and gender breakdowns, salary statistics, department/age-group attrition rates vs. company average, salary ranking within department and role, overtime vs. attrition, and a composite HR performance score via `CASE WHEN` logic.
3. **Visualization (Power BI)** — a two-page interactive dashboard with cross-filtering by department, job role, gender, marital status, age group, and salary slab.

## Dashboard

**Page 1 — Employee Performance & Satisfaction Insights**
KPI summary (headcount, avg. satisfaction, performance, work-life balance, years since promotion) plus department-level breakdowns of satisfaction, performance, and work-life balance, employee count by education field, and tenure/promotion trends.

**Page 2 — Employee Attrition & Workforce Insights**
KPI summary (attrition count/rate, avg. age, salary, tenure) plus attrition by department, job role, and age group, employee distribution by gender and salary slab, and average salary by department.

## Key Findings

- **Overall attrition rate: 16.08%** (238 of 1,480 employees)
- **Age is a major driver**: employees aged **18–25 leave at 35.8%** — more than double the company average
- **Overtime doubles-plus attrition risk**: employees working overtime leave at **30.6%** vs. **10.4%** for those who don't
- **Pay matters**: **68.5%** of all leavers were in the lowest salary slab ("Upto 5k")
- **Sales (20.7%)** and **HR (19.1%)** run above the company average; **R&D (13.8%)** is below it despite having the largest headcount
- Job satisfaction, performance, and work-life balance scores are fairly uniform across departments — suggesting attrition is driven more by pay, workload, and career stage than by engagement scores alone

## Recommendations

- Prioritize retention programs for early-career (18–25) employees
- Review overtime load and workload distribution, especially in Sales
- Reassess compensation for the lowest salary band
- Focus retention efforts on Sales and HR
- Track years-since-last-promotion as a leading indicator of attrition risk

See `HR_Analytics_Project_Report.docx` for the full write-up and `HR_Analytics_Business_Queries.sql` for the underlying queries.

## How to Use

1. Clone the repo
2. Open `HR_analysis.ipynb` to review the data cleaning steps
3. Run the queries in `HR_Analytics_Business_Queries.sql` against `HR_cleaned_data.xls`/CSV loaded into your SQL environment
4. Open the Power BI file with `HR_Analytics_Theme.json` applied to explore the dashboard interactively
