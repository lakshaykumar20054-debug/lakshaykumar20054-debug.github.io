# Data dictionary

The CSV contains 22 synthetic demonstration records. Every person, role, salary and employment status is fictional.

| Column | Type | Description | Example |
|---|---|---|---|
| employee_id | Integer | Unique sample identifier; primary key | 1001 |
| employee_name | Text | Fictional employee name | Aarav Mehta |
| department | Text | Department assigned to the sample record | Engineering |
| job_title | Text | Fictional job title | Data Engineer |
| hire_date | Date (YYYY-MM-DD) | Sample hire date | 2023-01-09 |
| annual_salary | Decimal / INR | Fictional annual salary amount in INR | 96000 |
| employment_status | Category | Active, On Leave or Exited | Active |

## Data rules
- employee_id is unique and required.
- Names, department, role, hire date, salary and status are required.
- Annual salary must be zero or greater.
- Employment status is restricted to the three documented values.
- The sample is intentionally small and does not represent an actual employer or labour market.

## Metric definitions
- **Total employee records:** all rows in the CSV, regardless of status.
- **Active headcount:** records where employment_status = Active.
- **Average active salary:** arithmetic mean of annual_salary for Active rows only.
- **Department headcount:** all records grouped by department unless the query explicitly filters to Active.
- **Employment status mix:** each status count divided by total sample rows.

Do not interpret this synthetic sample as real HR evidence or use it for employment, pay-equity or workforce decisions.
