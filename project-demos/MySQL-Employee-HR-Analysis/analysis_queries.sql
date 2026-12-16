USE hr_analytics;
-- Run after creating the table and importing employees.csv.
-- MySQL 8.0+ | All records in this project are synthetic.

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
ORDER BY active_headcount DESC, department;

-- 3. Active salary summary by department
SELECT department, COUNT(*) AS active_headcount,
       ROUND(AVG(annual_salary),2) AS avg_salary,
       MIN(annual_salary) AS min_salary, MAX(annual_salary) AS max_salary
FROM employees WHERE employment_status='Active'
GROUP BY department ORDER BY avg_salary DESC;

-- 4. Salary bands among active employees
SELECT CASE WHEN annual_salary < 60000 THEN 'Below 60k'
            WHEN annual_salary < 80000 THEN '60k-79,999'
            WHEN annual_salary < 100000 THEN '80k-99,999'
            ELSE '100k+' END AS salary_band,
       COUNT(*) AS employee_count
FROM employees WHERE employment_status='Active'
GROUP BY salary_band ORDER BY MIN(annual_salary);

-- 5. Employee tenure
SELECT employee_id, employee_name, department, hire_date,
       TIMESTAMPDIFF(YEAR, hire_date, CURRENT_DATE()) AS tenure_years
FROM employees WHERE employment_status='Active'
ORDER BY tenure_years DESC, hire_date;

-- 6. Department salary gap against company active average (CTE)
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

-- 7. Hiring trend by year
SELECT YEAR(hire_date) AS hire_year, COUNT(*) AS hires
FROM employees GROUP BY YEAR(hire_date) ORDER BY hire_year;

-- 8. Rank departments by average active salary (window function)
WITH department_pay AS (
  SELECT department, AVG(annual_salary) AS avg_salary
  FROM employees WHERE employment_status='Active'
  GROUP BY department
)
SELECT department, ROUND(avg_salary,2) AS avg_salary,
       DENSE_RANK() OVER (ORDER BY avg_salary DESC) AS salary_rank
FROM department_pay ORDER BY salary_rank, department;

-- 9. Rank active employees within each department by salary
SELECT employee_id, employee_name, department, annual_salary,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY annual_salary DESC) AS salary_rank
FROM employees WHERE employment_status='Active'
ORDER BY department, salary_rank, employee_name;

-- 10. Median active salary using ROW_NUMBER (MySQL 8)
WITH ordered_salaries AS (
  SELECT annual_salary,
         ROW_NUMBER() OVER (ORDER BY annual_salary) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM employees WHERE employment_status='Active'
)
SELECT AVG(annual_salary) AS median_active_salary
FROM ordered_salaries
WHERE row_num IN (FLOOR((total_rows+1)/2), FLOOR((total_rows+2)/2));

-- 11. Data quality checks
SELECT employee_id, COUNT(*) AS duplicate_count
FROM employees GROUP BY employee_id HAVING COUNT(*) > 1;
SELECT COUNT(*) AS invalid_salary_rows FROM employees WHERE annual_salary < 0;
SELECT COUNT(*) AS missing_required_values
FROM employees
WHERE employee_name IS NULL OR department IS NULL OR hire_date IS NULL;

-- Interpretation: this small synthetic sample is not suitable for real HR decisions,
-- pay-equity conclusions, attrition rates, or predictive modelling.
