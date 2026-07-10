-- Task 6: Employee & Department Join
-- Objective: Combine data from multiple tables.


-- Create departments table

-- CREATE TABLE departments(
--     department_id INT  PRIMARY KEY,
--     department_name VARCHAR(200)
-- );

-- INSERT INTO departments VALUES 
-- (201,'HR'),
-- (202,'Engineering'),
-- (203,'Sales'),
-- (204,'Marketing'),
-- (205,'Finance');

-- INSERT INTO employees
-- (emp_id, name, department, salary, email, department_id)
--  VALUES
-- (114, 'Nancy', NULL, 26000, 'nancy@gmail.com', NULL),
-- (115, 'Ocean', NULL, 28000, 'ocean@gmail.com', NULL),
-- (116, 'Parker', NULL, 22000, 'parker@gmail.com', NULL);



-- ALTER TABLE employees
-- ADD COLUMN department_id INT;

-- ALTER TABLE employees
-- ADD CONSTRAINT fk_employee_department
-- FOREIGN KEY (department_id)
-- REFERENCES departments(department_id);

-- UPDATE employees
-- SET department_id = 201 WHERE department = 'HR';

-- UPDATE employees
-- SET department_id = 202 WHERE department = 'Engineering';

-- UPDATE employees
-- SET department_id = 203 WHERE department = 'Sales';

-- UPDATE employees
-- SET department_id = 204 WHERE department = 'Marketing';

-- UPDATE employees
-- SET department_id = 205 WHERE department = 'Finance';


-- ALTER TABLE employees
-- DROP COLUMN department;


-- Fetch employee names with department names

SELECT e.emp_id, e.name, d.department_id, d.department_name
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id;


-- Include employees without department

SELECT e.emp_id, e.name, d.department_id, d.department_name
FROM employees AS e
LEFT JOIN departments AS d
ON e.department_id = d.department_id;





```sql id="x0m3qp"
-- ==========================================================
-- SQL QUICK NOTES (REVISION)
-- ==========================================================


-- 1. FOREIGN KEY
-- ----------------------------------------------------------
-- FOREIGN KEY creates a relationship between two tables.
-- It ensures that values in one table must exist in another table.

-- Example:
-- employees.department_id references departments.department_id

-- Syntax:
-- FOREIGN KEY (column_name)
-- REFERENCES table_name(column_name)

-- Why use it?
-- Prevents invalid data and maintains referential integrity.

-- A FOREIGN KEY can be added separately using:
-- ALTER TABLE + ADD CONSTRAINT


-- ==========================================================
-- 2. TYPES OF JOINS
-- ==========================================================

-- INNER JOIN:
-- Returns only rows where matching values exist in both tables.

-- LEFT JOIN:
-- Returns all rows from the left table and matching rows
-- from the right table. If no match exists, NULL is returned.

-- RIGHT JOIN:
-- Returns all rows from the right table and matching rows
-- from the left table. If no match exists, NULL is returned.

-- FULL OUTER JOIN:
-- Returns all rows from both tables.
-- Non-matching rows contain NULL values.
-- (Not directly supported in MySQL)

-- CROSS JOIN:
-- Returns every possible combination of rows from both tables.

-- SELF JOIN:
-- A table joined with itself to compare rows within the same table.


-- ==========================================================
-- 3. ALIAS
-- ==========================================================

-- Alias gives a temporary short name to a table or column.

-- Example:

-- Without alias:
-- employees.name

-- With alias:
-- FROM employees AS e
-- SELECT e.name

-- Why use alias?
-- 1. Reduces typing.
-- 2. Makes JOIN queries easier to read.
-- 3. Avoids confusion when tables have columns with same names.

-- Use alias before the column name:
-- table_alias.column_name

-- Example:
-- e.department_id


-- ==========================================================
-- 4. INSERT IMPORTANT POINTS
-- ==========================================================

-- Common INSERT errors:

-- 1. Column count doesn't match value count
-- Cause:
-- Number of values does not match table columns.

-- 2. Incorrect column order
-- Cause:
-- Values are inserted into the wrong columns.

-- 3. Duplicate entry error
-- Cause:
-- Trying to insert an existing PRIMARY KEY or UNIQUE value.

-- 4. Foreign key constraint error
-- Cause:
-- Inserting a foreign key value that does not exist
-- in the referenced table.

-- Best practice:
-- Specify column names while inserting.

-- Example:
-- INSERT INTO employees(emp_id, name, salary)
-- VALUES(1, 'John', 25000);


-- ==========================================================
-- 5. SQL QUERY EXECUTION ORDER
-- ==========================================================

-- FROM
-- JOIN
-- WHERE
-- GROUP BY
-- HAVING
-- SELECT
-- ORDER BY


-- ==========================================================
-- FINAL TASK 6 FLOW
-- ==========================================================

-- 1. Create departments table.
-- 2. Insert department records.
-- 3. Add department_id column to employees.
-- 4. Update employees with department IDs.
-- 5. Add FOREIGN KEY relationship (optional but recommended).
-- 6. Use JOIN to combine employee and department data.
-- 7. Use LEFT JOIN to include employees without departments.

-- ==========================================================
```
