-- Task 2: Table Modification
-- Objective: Modify an existing table using DDL commands.

ALTER TABLE employees
ADD COLUMN  email VARCHAR(255) UNIQUE,
MODIFY  department VARCHAR(200) DEFAULT "General",
DROP COLUMN age;
