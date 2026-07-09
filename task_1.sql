-- Task 1: Employee Table Creation
-- Objective: Create and understand a basic relational table.

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    age INT,
    salary DECIMAL(10,2) NOT NULL
);