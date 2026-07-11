-- Task 11: Secure Database Setup
-- Objective: Design and secure a database.

-- Normalize employee schema to 3NF

-- CREATE TABLE locations(
--     location_id INT AUTO_INCREMENT PRIMARY KEY,
--     location_name VARCHAR(250)
-- );

ALTER TABLE departments
ADD COLUMN location_id INT,
ADD FOREIGN KEY (location_id)
REFERENCES locations(location_id);

-- Create read-only and admin users

CREATE USER 'Charlie'@'localhost' IDENTIFIED BY 'charlie123';

CREATE USER 'Grace'@'localhost' IDENTIFIED BY 'grace123';

-- Demonstrate GRANT and REVOKE


GRANT SELECT
ON sql_learnings.employees
TO 'Charlie'@'localhost';

GRANT SELECT, UPDATE, INSERT, DELETE   -- can you ALL PRIVILEGES
ON sql_learnings.employees
TO 'Grace'@'localhost';


SHOW GRANTS FOR 'Grace'@'localhost';

REVOKE UPDATE, DELETE
ON sql_learnings.employees
FROM 'Grace'@'localhost';

SHOW GRANTS FOR 'Grace'@'localhost';



-- ==========================================================
-- SQL NOTES: DATABASE SECURITY & NORMALIZATION (TASK 11)
-- ==========================================================

-- THIRD NORMAL FORM (3NF)
-- ----------------------------------------------------------
-- A table is in 3NF when:
-- 1. Each table stores data for a single entity.
-- 2. Every non-key attribute depends only on the primary key.
-- 3. There are no transitive dependencies or redundant data.

-- In this task:
-- Employees   -> Employee information
-- Departments -> Department information
-- Locations   -> Location information


-- PRIMARY KEY & FOREIGN KEY
-- ----------------------------------------------------------
-- PRIMARY KEY:
-- Uniquely identifies each record in a table.

-- FOREIGN KEY:
-- Creates relationships between tables and enforces
-- referential integrity by allowing only valid references.

-- Syntax:
-- column_name datatype,
-- FOREIGN KEY (column_name)
-- REFERENCES parent_table(primary_key);


-- TABLE RELATIONSHIPS
-- ----------------------------------------------------------
-- 1. One-to-One (1:1)
-- One record in Table A is related to only one record
-- in Table B.
--
-- Example:
-- Employee -> Passport
--
-- employees(emp_id) ------ passports(emp_id)


-- 2. One-to-Many (1:N)
-- One record in Table A can have many related records
-- in Table B.
--
-- Example:
-- One Department -> Many Employees
-- One Location   -> Many Departments
--
-- Foreign key is placed on the "many" side.


-- 3. Many-to-One (N:1)
-- Many records in Table A belong to one record in Table B.
--
-- Example:
-- Many Employees -> One Department
-- Many Departments -> One Location
--
-- This is simply the reverse view of a One-to-Many relationship.


-- 4. Many-to-Many (M:N)
-- Many records in Table A can relate to many records
-- in Table B.
--
-- Example:
-- Students <-> Courses
-- Departments <-> Locations (if departments exist in multiple locations)
--
-- Requires a Junction (Mapping) Table.
--
-- Example:
-- department_location
-- department_id
-- location_id


-- WHY LOCATION IS NOT STORED IN EMPLOYEES
-- ----------------------------------------------------------
-- Employee location can be determined through the department.
-- Storing location_id in Employees would duplicate data,
-- increase redundancy, and violate 3NF.


-- DATABASE USERS
-- ----------------------------------------------------------
-- MySQL users are database accounts used for authentication.
-- They are different from employee records stored in the
-- Employees table.

-- Syntax:
-- CREATE USER 'username'@'host'
-- IDENTIFIED BY 'password';


-- HOST ('localhost')
-- ----------------------------------------------------------
-- 'localhost' specifies the machine from which the user
-- is allowed to connect to the MySQL server.
-- It is part of MySQL authentication and is unrelated
-- to the employee email field.


-- GRANT
-- ----------------------------------------------------------
-- Used to assign privileges to a database user.

-- Common Privileges:
-- SELECT          -> Read data
-- INSERT          -> Add records
-- UPDATE          -> Modify records
-- DELETE          -> Remove records
-- ALL PRIVILEGES  -> Grants all available privileges
--                    on the specified database object.

-- Syntax:
-- GRANT privilege_list
-- ON database_name.table_name
-- TO 'username'@'host';


-- REVOKE
-- ----------------------------------------------------------
-- Removes previously granted privileges from a user.

-- Syntax:
-- REVOKE privilege_list
-- ON database_name.table_name
-- FROM 'username'@'host';


-- VERIFY USER PERMISSIONS
-- ----------------------------------------------------------
-- Method 1: View assigned privileges
--
-- SHOW GRANTS FOR 'username'@'localhost';

-- Method 2: Login as the user
--
-- mysql -u username -p
--
-- USE database_name;

-- Method 3: Test permissions
--
-- SELECT * FROM table_name;      -- Should work if SELECT granted
-- INSERT INTO table_name ...;    -- Tests INSERT permission
-- UPDATE table_name ...;         -- Fails if UPDATE revoked
-- DELETE FROM table_name ...;    -- Fails if DELETE revoked


-- MY MISTAKES / REVISION
-- ----------------------------------------------------------
-- ✔ Do not leave a trailing comma after the last column.
-- ✔ In ALTER TABLE, use ADD before adding a FOREIGN KEY.
-- ✔ Use FROM (not TO) in REVOKE statements.
-- ✔ Create users before granting privileges.
-- ✔ Place foreign keys on the "many" side of a relationship.
-- ✔ Employee email is unrelated to MySQL user accounts.
-- ✔ Use SHOW GRANTS to verify assigned permissions.
-- ✔ Verify REVOKE by logging in as the user and attempting
--   the revoked operation.

-- ==========================================================