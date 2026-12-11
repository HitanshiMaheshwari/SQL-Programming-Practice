-- 08: Practice problems
USE practice_db;

-- 1. Find employees earning more than 45000.
SELECT employee_name, salary
FROM employees
WHERE salary > 45000;

-- 2. Find the number of employees in each department.
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

-- 3. Display employee names with department names.
SELECT e.employee_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- 4. Find the employee with the highest salary.
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 1;

-- 5. Find employees whose salary is above the average salary.
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
