-- Task 5: Salary Analysis
-- Objective: Analyze salary data using aggregates.

-- Find average salary per department

SELECT department, AVG(salary) AS avg_salary_department
FROM employees
GROUP BY department;


-- Show departments with average salary above a threshold


SELECT department, AVG(salary) AS avg_salary_department
FROM employees
GROUP BY department
HAVING AVG(salary) > 25000
ORDER BY AVG(salary) DESC;



```sql
-- SQL Alias Notes (Revision)

-- Logical query processing order:
-- FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY

-- Aliases are created in the SELECT clause.

-- WHERE:
-- ❌ Cannot use SELECT aliases because WHERE is evaluated before SELECT.

-- GROUP BY:
-- ⚠️ Some databases (e.g., MySQL) allow aliases.
-- ❌ Not supported in many databases (e.g., PostgreSQL).
-- ✔ Best practice: Use the original column/expression.

-- HAVING:
-- ⚠️ MySQL allows SELECT aliases.
-- ❌ PostgreSQL and several other databases do not.
-- ✔ Best practice: Use the aggregate function/expression (e.g., HAVING AVG(salary) > 25000).

-- ORDER BY:
-- ✔ Can use SELECT aliases in almost all SQL databases.
-- Example: ORDER BY avg_salary DESC;

-- For portable SQL (works across most databases):
-- ✔ Avoid aliases in WHERE, GROUP BY, and HAVING.
-- ✔ Use aliases in ORDER BY.
-- ✔ Use a subquery or CTE if you need to filter using an alias.
```
