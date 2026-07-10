-- Task 3: Employee Data Management
-- Objective: Perform data manipulation operations.


-- Inserting the employee records 

INSERT INTO employees (emp_id, name, department, salary, email)
VALUES (101, "Alice", "Engineering", 25000, "alice@gmail.com"),
(102, "Bob", "Engineering", 30000, "bob@gmail.com"),
(103, "Charlie", "HR", 22000, "charlie@gmail.com"),
(104, "David", "Finance", 28000, "david@gmail.com"),
(105, "Emma", "Engineering", 35000, "emma@gmail.com"),
(106, "Frank", "Marketing", 24000, "frank@gmail.com"),
(107, "Grace", "HR", 27000, "grace@gmail.com"),
(108, "Henry", "Engineering", 32000, "henry@gmail.com"),
(109, "Ivy", "Finance", 29000, "ivy@gmail.com"),
(110, "Jack", "Marketing", 26000, "jack@gmail.com"),
(111, "Karen", "Engineering", 40000, "karen@gmail.com"),
(112, "Liam", "Sales", 23000, "liam@gmail.com"),
(113, "Mia", "Sales", 31000, "mia@gmail.com"),
(114, "Noah", NULL, 20000, "noah@gmail.com"),
(115, "Olivia", NULL, 37000, "olivia@gmail.com");

-- updating salary of engineering department

UPDATE employees
SET salary = salary * 1.10
WHERE department = 'Engineering';

-- deleting the employess with department as NULL

DELETE FROM employees
WHERE department IS NULL;

-- verifying results

SELECT * FROM employees WHERE department = "Engineering";

SELECT * FROM employees WHERE department IS NULL;

SELECT * FROM employees;