-- 04: GROUP BY and HAVING
USE practice_db;

-- Count employees in each department.
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

-- Show departments whose average salary is above 45000.
SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 45000;
