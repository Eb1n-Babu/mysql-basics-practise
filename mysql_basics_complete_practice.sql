-- MYSQL BASICS: COMPLETE PRACTICE DATABASE
-- Covers the topics in the uploaded "70 Essential Interview Questions & Answers" PDF.
-- Tested syntax target: MySQL 8.0+
-- Run this script in MySQL Workbench or the MySQL command line.
-- WARNING: The first commands DROP the practice database if it already exists.

DROP DATABASE IF EXISTS mysql_basics_practice;
CREATE DATABASE mysql_basics_practice;
USE mysql_basics_practice;

-- =========================================================
-- 1. DDL: CREATE TABLE, PRIMARY KEY, FOREIGN KEY, UNIQUE,
--    NOT NULL, DEFAULT, CHECK, AUTO_INCREMENT, data types
-- =========================================================

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) DEFAULT 'Kochi'
);

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    hire_date DATE,
    job_title VARCHAR(50) DEFAULT 'Associate',
    dept_id INT NULL,
    manager_id INT NULL,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(80) NOT NULL,
    budget DECIMAL(12,2) DEFAULT 0 CHECK (budget >= 0),
    start_date DATE
);

-- Junction table: many employees can work on many projects.
CREATE TABLE employee_projects (
    emp_id INT,
    project_id INT,
    hours_worked INT DEFAULT 0 CHECK (hours_worked >= 0),
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- A table for practicing DATE/DATETIME and aggregate queries.
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT NOT NULL,
    attendance_time DATETIME NOT NULL,
    status CHAR(1) NOT NULL DEFAULT 'P',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- =========================================================
-- 2. DML: INSERT
-- =========================================================

INSERT INTO departments (dept_id, dept_name, location) VALUES
(10, 'HR', 'Kochi'),
(20, 'IT', 'Kochi'),
(30, 'Sales', 'Thrissur'),
(40, 'Finance', 'Kochi'),
(50, 'Marketing', 'Calicut');

INSERT INTO employees
(emp_id, emp_name, email, salary, hire_date, job_title, dept_id, manager_id)
VALUES
(1, 'Anu',   'anu@example.com',   45000, '2022-01-10', 'HR Manager', 10, NULL),
(2, 'Biju',  'biju@example.com',  60000, '2021-06-15', 'IT Manager', 20, NULL),
(3, 'Cathy', 'cathy@example.com', 35000, '2023-03-20', 'Developer', 20, 2),
(4, 'Deepak','deepak@example.com',32000, '2023-07-01', 'Sales Executive', 30, NULL),
(5, 'Esha',  'esha@example.com',  52000, '2022-11-05', 'Accountant', 40, NULL),
(6, 'Farhan','farhan@example.com',28000, '2024-02-12', 'Developer', 20, 2),
(7, 'Gita',  'gita@example.com',  30000, '2024-04-18', 'Sales Executive', 30, 4),
(8, 'Hari',  'hari@example.com',  25000, '2024-08-09', 'Intern', NULL, NULL);

INSERT INTO projects (project_id, project_name, budget, start_date) VALUES
(101, 'Website Upgrade', 150000, '2024-01-01'),
(102, 'Mobile App', 250000, '2024-03-15'),
(103, 'Payroll System', 90000, '2024-05-01'),
(104, 'CRM Migration', 180000, '2024-06-10'),
(105, 'Unassigned Project', 50000, '2024-09-01');

INSERT INTO employee_projects (emp_id, project_id, hours_worked) VALUES
(2, 101, 40),
(3, 101, 65),
(3, 102, 80),
(6, 102, 55),
(5, 103, 70),
(1, 104, 20),
(4, 104, 35);

INSERT INTO attendance (emp_id, attendance_time, status) VALUES
(1, '2024-10-01 09:00:00', 'P'),
(2, '2024-10-01 09:10:00', 'P'),
(3, '2024-10-01 09:05:00', 'P'),
(4, '2024-10-01 09:30:00', 'L'),
(5, '2024-10-01 09:00:00', 'P'),
(6, '2024-10-01 09:20:00', 'L'),
(7, '2024-10-01 09:00:00', 'P');

-- =========================================================
-- 3. SELECT, WHERE, ORDER BY, LIMIT, ALIASES
-- =========================================================

SELECT * FROM employees;
SELECT emp_name, salary FROM employees;
SELECT * FROM employees WHERE salary > 40000;
SELECT * FROM employees WHERE dept_id IN (20, 30);
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 50000;
SELECT * FROM employees WHERE emp_name LIKE 'A%';
SELECT * FROM employees WHERE emp_name LIKE '_a%';
SELECT emp_name AS employee, salary AS monthly_salary
FROM employees
ORDER BY salary DESC;
SELECT * FROM employees ORDER BY hire_date ASC LIMIT 5;

-- =========================================================
-- 4. UPDATE and DELETE
-- =========================================================

UPDATE employees
SET salary = salary + 1000
WHERE emp_id = 8;

-- Demonstration only: this deletes one attendance record.
DELETE FROM attendance
WHERE attendance_id = 7;

-- =========================================================
-- 5. ALTER, TRUNCATE, DROP (destructive examples commented)
-- =========================================================

ALTER TABLE employees ADD COLUMN phone VARCHAR(20) NULL;
ALTER TABLE employees MODIFY phone VARCHAR(30) NULL;
ALTER TABLE employees DROP COLUMN phone;

-- Run these only when you intentionally want to remove data/objects:
-- TRUNCATE TABLE attendance;
-- DROP TABLE attendance;

-- =========================================================
-- 6. AGGREGATE FUNCTIONS, GROUP BY, HAVING
-- =========================================================

SELECT COUNT(*) AS employee_count FROM employees;
SELECT SUM(salary) AS total_salary FROM employees;
SELECT AVG(salary) AS average_salary FROM employees;
SELECT MIN(salary) AS lowest_salary, MAX(salary) AS highest_salary
FROM employees;

SELECT dept_id, COUNT(*) AS employee_count, AVG(salary) AS average_salary
FROM employees
GROUP BY dept_id;

SELECT dept_id, COUNT(*) AS employee_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) >= 2;

-- WHERE filters rows before grouping; HAVING filters groups after grouping.
SELECT dept_id, AVG(salary) AS average_salary
FROM employees
WHERE salary >= 30000
GROUP BY dept_id
HAVING AVG(salary) > 35000;

-- =========================================================
-- 7. INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN
--    (MySQL simulates FULL OUTER JOIN with UNION)
-- =========================================================

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id;

-- CROSS JOIN: 8 employees x 5 departments = 40 combinations.
SELECT e.emp_name, d.dept_name
FROM employees e
CROSS JOIN departments d;

-- SELF JOIN: employee and their manager.
SELECT e.emp_name AS employee, m.emp_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- JOIN across three related tables.
SELECT e.emp_name, d.dept_name, p.project_name, ep.hours_worked
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN employee_projects ep ON e.emp_id = ep.emp_id
LEFT JOIN projects p ON ep.project_id = p.project_id;

-- =========================================================
-- 8. UNION and UNION ALL
-- =========================================================

SELECT emp_name AS person FROM employees WHERE dept_id = 20
UNION
SELECT emp_name AS person FROM employees WHERE dept_id = 30;

SELECT emp_name AS person FROM employees WHERE dept_id = 20
UNION ALL
SELECT emp_name AS person FROM employees WHERE dept_id = 30;

-- =========================================================
-- 9. SUBQUERIES and CORRELATED SUBQUERIES
-- =========================================================

-- Employees earning more than the overall average.
SELECT emp_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Employees earning more than their own department's average.
SELECT e.emp_name, e.salary, e.dept_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.dept_id = e.dept_id
);

-- =========================================================
-- 10. IFNULL
-- =========================================================

SELECT emp_name, IFNULL(dept_id, 0) AS department_id
FROM employees;

-- =========================================================
-- 11. INDEX and VIEW
-- =========================================================

CREATE INDEX idx_employee_salary ON employees(salary);
SHOW INDEX FROM employees;

CREATE OR REPLACE VIEW employee_department_view AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

SELECT * FROM employee_department_view;

-- =========================================================
-- 12. TRANSACTIONS: COMMIT, ROLLBACK, SAVEPOINT
-- =========================================================

START TRANSACTION;
UPDATE employees SET salary = salary + 500 WHERE emp_id = 3;
SAVEPOINT after_first_update;
UPDATE employees SET salary = salary + 500 WHERE emp_id = 4;
ROLLBACK TO SAVEPOINT after_first_update;
COMMIT;

-- Full rollback demonstration (does not persist the update).
START TRANSACTION;
UPDATE employees SET salary = salary + 999 WHERE emp_id = 5;
ROLLBACK;

-- =========================================================
-- 13. TRIGGER
-- =========================================================

CREATE TABLE salary_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT NOT NULL,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_audit (emp_id, old_salary, new_salary)
        VALUES (OLD.emp_id, OLD.salary, NEW.salary);
    END IF;
END//
DELIMITER ;

-- Test the trigger:
UPDATE employees SET salary = salary + 100 WHERE emp_id = 3;
SELECT * FROM salary_audit;

-- =========================================================
-- 14. STORED PROCEDURE
-- =========================================================

DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(IN p_dept_id INT)
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE dept_id = p_dept_id;
END//
DELIMITER ;

CALL GetEmployeesByDepartment(20);

-- =========================================================
-- 15. FUNCTION
-- =========================================================

DELIMITER //
CREATE FUNCTION AnnualSalary(p_monthly_salary DECIMAL(10,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
RETURN p_monthly_salary * 12//
DELIMITER ;

SELECT emp_name, AnnualSalary(salary) AS annual_salary
FROM employees;

-- =========================================================
-- 16. EXTRA PRACTICE: CHECK DATA AND RELATIONSHIPS
-- =========================================================

-- Employees with no department:
SELECT * FROM employees WHERE dept_id IS NULL;

-- Departments with no employees:
SELECT d.*
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

-- Employees with no project:
SELECT e.emp_id, e.emp_name
FROM employees e
LEFT JOIN employee_projects ep ON e.emp_id = ep.emp_id
WHERE ep.emp_id IS NULL;

-- Projects with no assigned employees:
SELECT p.project_id, p.project_name
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
WHERE ep.project_id IS NULL;

-- =========================================================
-- 17. TCL / DCL NOTES
-- =========================================================

-- TCL examples are demonstrated above: START TRANSACTION, SAVEPOINT,
-- COMMIT, ROLLBACK.
-- DCL examples (requires suitable MySQL privileges):
-- CREATE USER 'practice_user'@'localhost' IDENTIFIED BY 'ChangeThisPassword!';
-- GRANT SELECT ON mysql_basics_practice.* TO 'practice_user'@'localhost';
-- REVOKE SELECT ON mysql_basics_practice.* FROM 'practice_user'@'localhost';

-- END OF PRACTICE SCRIPT
