-- 06: Subqueries
USE practice_db;

-- Employees earning more than the overall average salary.
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Employee(s) earning the highest salary.
SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);
