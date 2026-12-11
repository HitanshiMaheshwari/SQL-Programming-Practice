-- 07: Primary key, foreign key, NOT NULL, and UNIQUE constraints
USE practice_db;

CREATE TABLE IF NOT EXISTS projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    project_code VARCHAR(20) UNIQUE,
    department_id INT NOT NULL,
    CONSTRAINT fk_project_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO projects (project_id, project_name, project_code, department_id)
VALUES
    (201, 'Website Upgrade', 'WEB-01', 1),
    (202, 'Recruitment Portal', 'HR-01', 2);

SELECT * FROM projects;
