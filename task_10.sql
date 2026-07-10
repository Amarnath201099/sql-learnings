-- Task 10: Automation Using SQL Objects
-- Objective: Automate database logic.


-- Create a view for high-salary employees

CREATE VIEW high_salary_employees AS
SELECT emp_id, name, salary
FROM employees
WHERE salary > 40000;

-- verify the view table

SELECT *
FROM high_salary_employees;

-- aduit table to store salary change logs
CREATE TABLE salary_audits(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    FOREIGN KEY (emp_id)
    REFERENCES employees(emp_id),
    old_salary INT,
    new_salary INT,
    change_time  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create a trigger to log salary changes

DELIMITER //

CREATE TRIGGER log_salary
AFTER UPDATE
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_audits
    (emp_id, old_salary, new_salary)
    VALUES 
    (NEW.emp_id, OLD.salary, NEW.salary);
END//

DELIMITER ;


-- updating the employee salary 

UPDATE employees
SET salary = salary + 10000
WHERE emp_id = 102;


-- verify the trigger with audit table

SELECT *
FROM salary_audits;



```sql id="n7k5fd"
-- ==========================================================
-- SQL NOTES: VIEWS & TRIGGERS
-- ==========================================================

-- VIEW
-- ----------------------------------------------------------
-- A VIEW is a virtual table based on a SQL query.
-- It stores the query, not the actual data.
-- Data in a view reflects changes in the base table.

-- Syntax:
-- CREATE VIEW view_name AS
-- SELECT ...
-- WHERE condition;


-- FOREIGN KEY SYNTAX
-- ----------------------------------------------------------
-- Define the column first, then add the FOREIGN KEY constraint.

-- Example:
-- emp_id INT,
-- FOREIGN KEY (emp_id)
-- REFERENCES employees(emp_id);


-- TRIGGER
-- ----------------------------------------------------------
-- A TRIGGER is automatically executed when an event
-- (INSERT, UPDATE, DELETE) occurs on a table.

-- Common trigger events:
-- BEFORE INSERT
-- AFTER INSERT
-- BEFORE UPDATE
-- AFTER UPDATE
-- BEFORE DELETE
-- AFTER DELETE


-- OLD & NEW
-- ----------------------------------------------------------
-- OLD.column_name -> Value before UPDATE/DELETE.
-- NEW.column_name -> Value after INSERT/UPDATE.

-- Example:
-- OLD.salary  -> Salary before update.
-- NEW.salary  -> Salary after update.


-- AUDIT TABLE
-- ----------------------------------------------------------
-- Used to store change history.
-- Common fields:
-- Primary Key
-- Record ID
-- Old Value
-- New Value
-- Timestamp


-- DELIMITER
-- ----------------------------------------------------------
-- Required in MySQL when creating procedures, functions,
-- or triggers containing multiple SQL statements.

-- Example:
-- DELIMITER //
-- CREATE TRIGGER ...
-- BEGIN
--     ...
-- END//
-- DELIMITER ;


-- MY MISTAKES / REVISION
-- ----------------------------------------------------------
-- ✔ Add WHERE clause when creating filtered views.
-- ✔ Use CREATE TABLE to create tables.
-- ✔ Define FOREIGN KEY after the column definition.
-- ✔ Do not leave a trailing comma before ')'.
-- ✔ Use OLD and NEW only inside triggers.
-- ✔ Specify column names in INSERT statements.
-- ✔ Verify triggers by querying the audit table.

-- ==========================================================
```
