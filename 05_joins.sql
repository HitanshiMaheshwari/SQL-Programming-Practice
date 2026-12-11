-- 05: INNER JOIN and LEFT JOIN
USE practice_db;

-- INNER JOIN: employees with matching department records.
SELECT e.employee_name, d.department_name, e.salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- LEFT JOIN: all departments, including those without employees.
SELECT d.department_name, e.employee_name
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id;

-- RIGHT JOIN: all employees, including those without a matching department.
SELECT e.employee_name, d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department_id = d.department_id;
