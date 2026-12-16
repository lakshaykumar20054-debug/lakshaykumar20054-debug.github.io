-- Employee Management & HR Database Analysis
-- MySQL 8.0+ | Synthetic portfolio sample data only
CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
  employee_id INT NOT NULL PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  department VARCHAR(60) NOT NULL,
  job_title VARCHAR(100) NOT NULL,
  hire_date DATE NOT NULL,
  annual_salary DECIMAL(12,2) NOT NULL CHECK (annual_salary >= 0),
  employment_status ENUM('Active','On Leave','Exited') NOT NULL,
  INDEX idx_employees_department (department),
  INDEX idx_employees_status (employment_status),
  INDEX idx_employees_hire_date (hire_date)
) ENGINE=InnoDB;

-- Import employees.csv with MySQL Workbench's Table Data Import Wizard.
-- The file column order matches this table exactly.
