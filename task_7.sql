-- Task 7: Advanced Salary Queries
-- Objective: Use subqueries and CTEs for complex logic.

-- Find employees earning more than average salary

SELECT emp_id, name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Use CTE to rank salaries

WITH rank_salaries AS
(
    SELECT emp_id, name, salary,
    RANK() OVER (ORDER BY salary DESC) AS rank_num,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank_num
    FROM employees
)
SELECT *
FROM rank_salaries;
