-- 02: SELECT, WHERE, ORDER BY, and DISTINCT
USE practice_db;

-- Retrieve all employee records.
SELECT * FROM employees;

-- Retrieve selected columns.
SELECT employee_name, salary
FROM employees;

-- Filter employees earning at least 50000.
SELECT employee_name, salary
FROM employees
WHERE salary >= 50000;

-- Sort employees from highest to lowest salary.
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

-- List the department IDs represented in the employee table.
SELECT DISTINCT department_id
FROM employees;
