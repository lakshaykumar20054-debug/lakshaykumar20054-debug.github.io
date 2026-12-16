# Employee Management & HR Database Analysis (MySQL)

**Portfolio project 07 — Lakshay Kumar**

## Objective
Build a normalized-ready employee table and use MySQL to answer practical workforce questions about headcount, department mix, salary distribution, hiring patterns, tenure and compensation ranking.

## Tools and techniques
- MySQL 8.0+
- SQL: filtering, aggregation, CASE, CTEs, date functions and window functions
- HTML, CSS and JavaScript for the interactive browser dashboard
- CSV import and basic data-quality validation

## Dataset
The included `employees.csv` contains 22 **synthetic** employee records and seven fields. Names, departments, salaries and employment statuses are fictional and do not describe a real employer or workforce. This compact dataset is designed for demonstrating SQL and dashboard functionality, not for statistical inference.

## Project files
- `employees.csv` — sample employee dataset
- `schema.sql` — database, table, constraints and indexes
- `analysis_queries.sql` — 11 analysis and validation queries
- `index.html`, `styles.css`, `app.js` — responsive interactive dashboard
- `insights.md` — interpretation and limitations
- `DATA_DICTIONARY.md` — field definitions, data rules and KPI definitions
- `tests.sql` — database assertions for the sample data
- `.github/workflows/hr-database-checks.yml` — automated MySQL checks

## Run in MySQL Workbench
1. Run `schema.sql` to create the database and employee table.
2. Import `employees.csv` into `hr_analytics.employees` using Table Data Import Wizard; map columns in the file's order.
3. Run `analysis_queries.sql` to reproduce the analysis.
4. Open `index.html` in a browser to explore search, department/status filters and filtered CSV export.

## Dashboard sample KPIs
The sample contains 22 records across six departments: 19 Active, two On Leave and one Exited. The average annual salary among Active sample records is approximately ₹78,211. All dashboard figures are computed from the included synthetic records.

## Interpretation and limitations
- This is a browser-based demonstration dashboard plus a reproducible MySQL analysis.
- Salary values are fictional annual INR amounts, not market benchmarks.
- Employment status is not an attrition-rate measure. A single small cross-sectional sample cannot support causal, predictive or pay-equity claims.
- No real personal or employee information is included.

## Live demo
https://lakshaykumar20054-debug.github.io/project-demos/MySQL-Employee-HR-Analysis/

## Repository folder
https://github.com/lakshaykumar20054-debug/lakshaykumar20054-debug.github.io/tree/main/project-demos/MySQL-Employee-HR-Analysis
