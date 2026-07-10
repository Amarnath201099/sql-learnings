-- Task 8: Query Optimization
-- Objective: Improve query performance.



-- salary-based query before creating an index.
-- Using EXPLAIN (or your database's execution plan tool) to observe whether a table scan is performed.

EXPLAIN SELECT emp_id, name, salary
FROM employees
WHERE salary > 25000;

-- EXPLAIN results
-- -> Filter: (employees.salary > 25000.00)  (cost=1.85 rows=5.33)\n   
--  -> Table scan on employees  (cost=1.85 rows=16)\n

-- Create index on salary

-- CREATE INDEX idx_salary
-- ON employees(salary);


-- Compare query performance before and after index

EXPLAIN FORMAT=TRADITIONAL
SELECT emp_id, name, salary
FROM employees
WHERE salary > 25000;


-- EXPLAIN with FORMAT=TREE
-- -> Filter: (employees.salary > 25000.00)  (cost=1.85 rows=12)\n    
-- -> Table scan on employees  (cost=1.85 rows=16)\n


-- EXPLAIN with FORMAT=TRADITIONAL (tabluar)
-- id      select_type     table   partitions      type    possible_keys   key     key_len ref     rows       filtered        Extra
-- 1       SIMPLE  employees       NULL    ALL     idx_salary      NULL    NULL    NULL    16      75.00      Using where




```sql
-- ==========================================================
-- SQL NOTES: QUERY OPTIMIZATION & EXPLAIN
-- ==========================================================

-- INDEX
-- ----------------------------------------------------------
-- An index improves data retrieval speed by reducing the
-- number of rows the database needs to scan.
-- Best suited for large tables and frequently searched columns.

-- Syntax:
-- CREATE INDEX index_name
-- ON table_name(column_name);


-- EXPLAIN
-- ----------------------------------------------------------
-- EXPLAIN shows the execution plan of a query.
-- It helps understand how MySQL executes the query.

-- Common observations:
-- Table Scan      -> Reads every row in the table.
-- Index Scan      -> Uses an index to locate rows.
-- Index Lookup    -> Uses the index to fetch matching rows.


-- WHY MY INDEX WASN'T USED?
-- ----------------------------------------------------------
-- If the table contains very few rows, MySQL may ignore
-- the index because a full table scan is cheaper.
-- The optimizer automatically chooses the most efficient plan.


-- IMPORTANT
-- ----------------------------------------------------------
-- Creating an index does NOT guarantee it will be used.
-- The optimizer decides based on table size, data distribution,
-- and estimated query cost.


-- EXPLAIN OUTPUT FORMATS
-- ----------------------------------------------------------
-- Traditional:
-- id | type | key | rows | Extra

-- Tree (MySQL 8+):
-- -> Table scan
-- -> Filter
-- -> Index lookup

-- Different MySQL clients may display different EXPLAIN formats.


-- COST & ROWS
-- ----------------------------------------------------------
-- cost  -> Estimated execution cost (not actual execution time).
-- rows  -> Estimated number of rows to examine.
-- These are optimizer estimates, not exact values.


-- BEST PRACTICES
-- ----------------------------------------------------------
-- ✔ Use EXPLAIN before optimizing queries.
-- ✔ Create indexes on frequently filtered or joined columns.
-- ✔ Avoid unnecessary indexes (they slow INSERT/UPDATE/DELETE).
-- ✔ Verify whether MySQL actually uses the index after creating it.

-- ==========================================================
```
