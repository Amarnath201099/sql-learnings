-- Task 4: Employee Filtering Queries
-- Objective: Filter and categorize employee data.

-- Find employees with salary between a range

SELECT emp_id, name, email, salary
FROM employees
WHERE salary BETWEEN 10000 AND 25000;

-- Search names using LIKE

SELECT emp_id AS id, name AS employee_name, email
FROM employees
WHERE name LIKE 'A%';

-- Categorize employees using CASE

SELECT emp_id, name, salary,
CASE 
WHEN salary >= 30000 THEN 'High'
WHEN salary >= 20000 THEN 'Medium'
ELSE 'Low'
END AS salary_grade
FROM employees;