-- 03: Aggregate functions
USE practice_db;

SELECT COUNT(*) AS employee_count
FROM employees;

SELECT SUM(salary) AS total_salary
FROM employees;

SELECT AVG(salary) AS average_salary
FROM employees;

SELECT MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM employees;
