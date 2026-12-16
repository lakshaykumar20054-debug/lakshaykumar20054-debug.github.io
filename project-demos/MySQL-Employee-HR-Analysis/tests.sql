USE hr_analytics;
DELIMITER //
CREATE PROCEDURE assert_hr_sample()
BEGIN
  IF (SELECT COUNT(*) FROM employees) <> 22 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected exactly 22 sample employee rows';
  END IF;
  IF (SELECT COUNT(DISTINCT department) FROM employees) <> 6 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected six departments';
  END IF;
  IF (SELECT COUNT(*) FROM employees WHERE employment_status='Active') <> 19 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected 19 active records';
  END IF;
  IF (SELECT COUNT(*) FROM employees WHERE employment_status='On Leave') <> 2 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected two on-leave records';
  END IF;
  IF (SELECT COUNT(*) FROM employees WHERE employment_status='Exited') <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected one exited record';
  END IF;
  IF (SELECT COUNT(*) FROM employees WHERE annual_salary < 0) <> 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Negative salary found';
  END IF;
  IF (SELECT COUNT(*) FROM (SELECT employee_id FROM employees GROUP BY employee_id HAVING COUNT(*)>1) AS d) <> 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Duplicate employee IDs found';
  END IF;
END//
DELIMITER ;
CALL assert_hr_sample();
DROP PROCEDURE assert_hr_sample;
SELECT 'All HR sample data assertions passed' AS test_result;
