-- Task 9: Transaction Simulation
-- Objective: Demonstrate transaction behavior.


-- Update salary and rollback

START TRANSACTION; 

UPDATE employees
SET salary = salary + 10000;

SELECT emp_id, salary
FROM employees;

ROLLBACK; 

SELECT emp_id, salary
FROM employees;


-- Use savepoint and commit partially

START TRANSACTION;

UPDATE employees
SET salary = salary * 1.2;   

-- instead of 10000 hike we are giving each employee 20% hike

SAVEPOINT salary_update;

UPDATE employees
SET salary = salary * 1.1;

-- done another 10% hike which is not required so roll back to save point

ROLLBACK TO SAVEPOINT salary_update;

COMMIT;

SELECT emp_id, name, salary
FROM employees;


START TRANSACTION;

UPDATE employees
SET salary =  salary - salary * 1.2;
WHERE emp_id = 116;

COMMIT;

SELECT salary, emp_id
FROM employees;


```sql id="n2jk4m"
-- ==========================================================
-- SQL NOTES: TRANSACTIONS
-- ==========================================================

-- TRANSACTION
-- ----------------------------------------------------------
-- A transaction is a group of SQL statements executed as a
-- single unit of work.

-- Transaction flow:
-- START TRANSACTION
--     ↓
-- SQL statements (INSERT/UPDATE/DELETE)
--     ↓
-- COMMIT or ROLLBACK


-- START TRANSACTION
-- ----------------------------------------------------------
-- Begins a new transaction.
-- Changes are temporary until COMMIT.


-- COMMIT
-- ----------------------------------------------------------
-- Permanently saves all changes made in the current transaction.


-- ROLLBACK
-- ----------------------------------------------------------
-- Undoes all changes made since START TRANSACTION
-- if they have not been committed.


-- SAVEPOINT
-- ----------------------------------------------------------
-- Creates a checkpoint inside a transaction.
-- Allows rolling back only to that point instead of the
-- beginning of the transaction.

-- Syntax:
-- SAVEPOINT savepoint_name;

-- Rollback to a savepoint:
-- ROLLBACK TO SAVEPOINT savepoint_name;


-- IMPORTANT
-- ----------------------------------------------------------
-- ✔ Every new transaction starts with START TRANSACTION.
-- ✔ COMMIT makes changes permanent.
-- ✔ ROLLBACK undoes uncommitted changes.
-- ✔ SAVEPOINT works only within an active transaction.
-- ✔ Changes before a SAVEPOINT are preserved when rolling
--   back to that SAVEPOINT.

-- ==========================================================
```
