-- Employee Management & HR Database Analysis
-- MySQL 8.0+ | Synthetic portfolio sample data only
CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  department VARCHAR(60) NOT NULL,
  job_title VARCHAR(100) NOT NULL,
  hire_date DATE NOT NULL,
  annual_salary DECIMAL(12,2) NOT NULL CHECK (annual_salary >= 0),
  employment_status ENUM('Active','On Leave','Exited') NOT NULL
);

-- Load employees.csv using MySQL Workbench Table Data Import Wizard,
-- or LOAD DATA LOCAL INFILE after enabling local_infile.
-- Keep CSV columns in the same order as the table definition.

-- 1. Workforce snapshot
SELECT COUNT(*) AS total_employee_records,
       SUM(employment_status='Active') AS active_employees,
       SUM(employment_status='On Leave') AS on_leave,
       SUM(employment_status='Exited') AS exited
FROM employees;

-- 2. Department headcount and active headcount
SELECT department, COUNT(*) AS total_records,
       SUM(employment_status='Active') AS active_headcount
FROM employees GROUP BY department
ORDER BY active_headcount DESC;

-- 3. Salary distribution by department (active employees)
SELECT department, ROUND(AVG(annual_salary),2) AS avg_salary,
       MIN(annual_salary) AS min_salary, MAX(annual_salary) AS max_salary
FROM employees WHERE employment_status='Active'
GROUP BY department ORDER BY avg_salary DESC;

-- 4. Salary bands
SELECT CASE WHEN annual_salary < 60000 THEN 'Below 60k'
            WHEN annual_salary < 80000 THEN '60k-79,999'
            WHEN annual_salary < 100000 THEN '80k-99,999'
            ELSE '100k+' END AS salary_band,
       COUNT(*) AS employee_count
FROM employees WHERE employment_status='Active'
GROUP BY salary_band ORDER BY MIN(annual_salary);

-- 5. Tenure in completed years
SELECT employee_id, employee_name, department, hire_date,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS tenure_years
FROM employees WHERE employment_status='Active'
ORDER BY tenure_years DESC;

-- 6. Department-level salary gap from company average
WITH company_avg AS (
  SELECT AVG(annual_salary) AS avg_salary
  FROM employees WHERE employment_status='Active'
)
SELECT e.department, ROUND(AVG(e.annual_salary),2) AS dept_avg_salary,
       ROUND(AVG(e.annual_salary)-c.avg_salary,2) AS difference_from_company_avg
FROM employees e CROSS JOIN company_avg c
WHERE e.employment_status='Active'
GROUP BY e.department, c.avg_salary
ORDER BY difference_from_company_avg DESC;

-- 7. Employees hired in each calendar year
SELECT YEAR(hire_date) AS hire_year, COUNT(*) AS hires
FROM employees GROUP BY YEAR(hire_date) ORDER BY hire_year;

-- 8. Data quality checks
SELECT employee_id, COUNT(*) AS duplicate_count
FROM employees GROUP BY employee_id HAVING COUNT(*) > 1;
SELECT COUNT(*) AS invalid_salary_rows FROM employees WHERE annual_salary < 0;
SELECT COUNT(*) AS missing_required_values
FROM employees
WHERE employee_name IS NULL OR department IS NULL OR hire_date IS NULL;

-- Note: This dataset is a small synthetic demonstration, not a basis for real HR decisions.
