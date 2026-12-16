# Employee Management & HR Database Analysis (MySQL)

**Portfolio project 07 — Lakshay Kumar**

## Objective
Design a relational employee table and use MySQL to answer workforce questions about headcount, department mix, salary distribution, hiring patterns and tenure.

## Tools
- MySQL 8.0+
- SQL: aggregation, CASE, CTEs, date functions, data-quality checks
- HTML, CSS and JavaScript for the interactive portfolio preview

## Dataset
The included `employees.csv` contains 22 **synthetic** employee records and seven fields. Names, departments, salaries and employment statuses are fictional and do not describe a real employer or workforce. This is a compact demonstration dataset, not a statistically representative HR dataset.

## Files
- `employees.csv` — sample dataset
- `schema.sql` — database and table definition
- `analysis_queries.sql` — eight analysis and validation queries
- `index.html`, `styles.css`, `app.js` — interactive browser preview
- `insights.md` — interpretation and limitations

## Run in MySQL Workbench
1. Create the database and table by running `schema.sql`.
2. Import `employees.csv` into `hr_analytics.employees` using Table Data Import Wizard (map columns in the displayed order).
3. Run the queries in `analysis_queries.sql`.
4. Open `index.html` in a browser to explore the sample dashboard.

## Important interpretation notes
- The dashboard is a browser-based sample preview; MySQL queries are the reproducible database analysis.
- Salary is shown as annual INR-equivalent sample values for demonstration only.
- Employment status is not an attrition-rate measure. A small cross-sectional synthetic file cannot support causal or predictive HR claims.
- No real personal or employee information is included.

## Live demo
https://lakshaykumar20054-debug.github.io/project-demos/MySQL-Employee-HR-Analysis/
