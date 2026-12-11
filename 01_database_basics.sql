-- 01: Database and table basics
-- Run in a SQL environment that supports standard CREATE DATABASE syntax.

CREATE DATABASE IF NOT EXISTS practice_db;
USE practice_db;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2),
    hire_date DATE,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments (department_id, department_name)
VALUES
    (1, 'Engineering'),
    (2, 'Human Resources'),
    (3, 'Finance');

INSERT INTO employees (employee_id, employee_name, department_id, salary, hire_date)
VALUES
    (101, 'Aarav', 1, 55000.00, '2024-01-15'),
    (102, 'Diya', 2, 42000.00, '2023-08-10'),
    (103, 'Kabir', 1, 61000.00, '2022-05-20'),
    (104, 'Meera', 3, 48000.00, '2024-03-01');

-- View the inserted records.
SELECT * FROM departments;
SELECT * FROM employees;

-- Examples of modifying data. Run separately if you want to preserve sample data.
-- UPDATE employees SET salary = 57000.00 WHERE employee_id = 101;
-- DELETE FROM employees WHERE employee_id = 104;
