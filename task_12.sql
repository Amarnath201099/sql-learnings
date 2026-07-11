-- Task 12: End-to-End SQL Case Study
-- Objective: Solve a real-world business problem using SQL.

-- Design schema for an e-commerce system

-- CREATE TABLE customers(
--     customer_id INT AUTO_INCREMENT PRIMARY KEY,
--     customer_name VARCHAR(250) NOT NULL,
--     email VARCHAR(250) UNIQUE NOT NULL   
-- );

-- CREATE TABLE categories(
--     category_id INT AUTO_INCREMENT PRIMARY KEY,
--     category_name VARCHAR(250) NOT NULL
-- );

-- CREATE TABLE products(
--     product_id INT AUTO_INCREMENT PRIMARY KEY,
--     product_name VARCHAR(250) NOT NULL,
--     category_id INT,
--     FOREIGN KEY (category_id)
--     REFERENCES categories(category_id)
-- );



-- CREATE TABLE orders(
--     order_id INT AUTO_INCREMENT PRIMARY KEY,
--     customer_id INT,
--     FOREIGN KEY (customer_id)
--     REFERENCES customers(customer_id),
--     order_date DATE NOT NULL
-- );


-- CREATE TABLE order_items(
--     order_item_id INT AUTO_INCREMENT PRIMARY KEY,
--     order_id INT,
--     FOREIGN KEY (order_id)
--     REFERENCES orders(order_id),
--     product_id INT,
--     FOREIGN KEY (product_id)
--     REFERENCES products(product_id),
--     quantity INT NOT NULL,
--     unit_price DECIMAL(10,2) NOT NULL
-- );

-- -- CUSTOMERS
-- -- ----------------------------------------------------------

-- INSERT INTO customers(customer_name, email)
-- VALUES
-- ('John Smith', 'john@gmail.com'),
-- ('Alice Johnson', 'alice@gmail.com'),
-- ('Bob Williams', 'bob@gmail.com');


-- -- CATEGORIES
-- -- ----------------------------------------------------------

-- INSERT INTO categories(category_name)
-- VALUES
-- ('Electronics'),
-- ('Home Appliances');


-- -- PRODUCTS
-- -- ----------------------------------------------------------
-- -- Category 1: Electronics
-- -- Category 2: Home Appliances

-- INSERT INTO products(product_name, category_id)
-- VALUES
-- ('Laptop', 1),
-- ('Smartphone', 1),
-- ('Wireless Headphones', 1),
-- ('Washing Machine', 2),
-- ('Refrigerator', 2),
-- ('Microwave Oven', 2);



-- -- ORDERS
-- -- ----------------------------------------------------------
-- -- Customer 1 -> 3 Orders
-- -- Customer 2 -> 3 Orders
-- -- Customer 3 -> 3 Orders


-- INSERT INTO orders(customer_id, order_date)
-- VALUES

-- -- John Orders
-- (1, '2026-01-10'),
-- (1, '2026-02-15'),
-- (1, '2026-03-20'),

-- -- Alice Orders
-- (2, '2026-01-12'),
-- (2, '2026-02-18'),
-- (2, '2026-03-25'),

-- -- Bob Orders
-- (3, '2026-01-20'),
-- (3, '2026-02-22'),
-- (3, '2026-03-28');



-- -- ORDER ITEMS
-- -- ----------------------------------------------------------
-- -- Every order contains at least 3 products.
-- -- quantity and unit_price are stored for revenue analysis.


-- INSERT INTO order_items(order_id, product_id, quantity, unit_price)
-- VALUES

-- -- ==========================================================
-- -- JOHN ORDERS
-- -- ==========================================================

-- -- Order 1
-- (1, 1, 1, 900.00),   -- Laptop
-- (1, 2, 2, 500.00),   -- Smartphone
-- (1, 3, 1, 100.00),   -- Headphones

-- -- Order 2
-- (2, 1, 1, 950.00),
-- (2, 4, 1, 700.00),
-- (2, 6, 1, 150.00),

-- -- Order 3
-- (3, 2, 1, 520.00),
-- (3, 5, 1, 800.00),
-- (3, 3, 2, 100.00),


-- -- ==========================================================
-- -- ALICE ORDERS
-- -- ==========================================================

-- -- Order 4
-- (4, 1, 1, 900.00),
-- (4, 3, 1, 120.00),
-- (4, 4, 1, 750.00),

-- -- Order 5
-- (5, 2, 2, 500.00),
-- (5, 5, 1, 850.00),
-- (5, 6, 1, 170.00),

-- -- Order 6
-- (6, 1, 1, 1000.00),
-- (6, 4, 1, 720.00),
-- (6, 3, 1, 130.00),


-- -- ==========================================================
-- -- BOB ORDERS
-- -- ==========================================================

-- -- Order 7
-- (7, 2, 1, 550.00),
-- (7, 5, 1, 900.00),
-- (7, 6, 2, 150.00),

-- -- Order 8
-- (8, 1, 1, 1100.00),
-- (8, 3, 2, 120.00),
-- (8, 4, 1, 700.00),

-- -- Order 9
-- (9, 2, 1, 600.00),
-- (9, 5, 1, 950.00),
-- (9, 6, 1, 200.00);


-- ==========================================================
-- VERIFY INSERTED DATA
-- ==========================================================

SELECT * FROM customers;

SELECT * FROM categories;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

-- ==========================================================

-- Write queries for sales analytics

-- Total revenue by category

SELECT c.category_id, c.category_name, SUM(ot.unit_price * ot.quantity) AS total_revenue
FROM categories AS c INNER JOIN products AS p
ON c.category_id = p.category_id
INNER JOIN order_items AS ot 
ON ot.product_id = p.product_id
GROUP BY c.category_id
ORDER BY total_revenue DESC;

-- Monthly sales trends

SELECT YEAR(o.order_date) AS year, MONTH(o.order_date) AS month, SUM(ot.unit_price * ot.quantity) AS total_revenue
FROM orders AS o INNER JOIN order_items AS ot ON o.order_id = ot.order_id
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month;


-- Top customers

SELECT c.customer_id, c.customer_name, SUM(ot.unit_price * ot.quantity) AS purchases
FROM customers AS c INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS ot ON ot.order_id = o.order_id
GROUP BY c.customer_id
ORDER BY purchases DESC;

-- Use window functions for rankings

-- Rank products by total revenue

SELECT p.product_id, p.product_name, SUM(ot.unit_price * ot.quantity) AS total_revenue,
DENSE_RANK() OVER(ORDER BY SUM(ot.unit_price * ot.quantity) DESC)
FROM products AS p
INNER JOIN order_items AS ot 
ON ot.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;


-- Rank customers by spending

SELECT  c.customer_id, c.customer_name, SUM(ot.unit_price * ot.quantity) AS purchases,
RANk() OVER(ORDER BY SUM(ot.unit_price * ot.quantity) DESC) AS customer_rank
FROM customers AS c INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS ot ON ot.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY purchases DESC;



-- Optimize queries with indexes


-- CREATE INDEX idx_order_date
-- ON orders(order_date);

-- CREATE INDEX idx_order_customer_id
-- ON orders(customer_id);

-- CREATE INDEX idx_product_category_id
-- ON products(category_id);

-- CREATE INDEX idx_order_item_order_id
-- ON order_items(order_id);

-- CREATE INDEX idx_order_item_product_id
-- ON order_items(product_id);

-- CREATE INDEX idx_customer_email
-- ON customers(email);




-- Analysing Total revenue by category

EXPLAIN FORMAT=TRADITIONAL
SELECT c.category_id, c.category_name, SUM(ot.unit_price * ot.quantity) AS total_revenue
FROM categories AS c INNER JOIN products AS p
ON c.category_id = p.category_id
INNER JOIN order_items AS ot 
ON ot.product_id = p.product_id
GROUP BY c.category_id
ORDER BY total_revenue DESC;



-- Analysing Rank customers by spending

EXPLAIN ANALYZE
SELECT  c.customer_id, c.customer_name, SUM(ot.unit_price * ot.quantity) AS purchases,
RANk() OVER(ORDER BY SUM(ot.unit_price * ot.quantity) DESC) AS customer_rank
FROM customers AS c INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS ot ON ot.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY purchases DESC;



-- ==========================================================
-- SQL NOTES: END-TO-END E-COMMERCE CASE STUDY (TASK 12)
-- ==========================================================

-- DATABASE DESIGN (3NF)
-- ----------------------------------------------------------
-- Normalize the schema by separating entities into:
-- Customers, Categories, Products, Orders, and Order_Items.
-- Each table stores data for only one entity to reduce
-- redundancy and improve data consistency.

-- Schema Relationships:
-- Customers (1) ------< Orders (Many)
-- Orders (1) ---------< Order_Items (Many)
-- Products (1) -------< Order_Items (Many)
-- Categories (1) -----< Products (Many)
-- Orders and Products have a Many-to-Many relationship,
-- resolved using the Order_Items junction table.


-- PRIMARY KEY & FOREIGN KEY
-- ----------------------------------------------------------
-- PRIMARY KEY:
-- Uniquely identifies each record.
--
-- FOREIGN KEY:
-- Maintains referential integrity between related tables.
-- Always references the PRIMARY KEY of another table.
--
-- Foreign keys are generally placed on the "many" side
-- of a one-to-many relationship.


-- WHY UNIT_PRICE IS STORED IN ORDER_ITEMS
-- ----------------------------------------------------------
-- Product prices can change over time.
-- Storing unit_price in Order_Items preserves the price
-- at the time of purchase, ensuring historical accuracy.
--
-- Revenue = quantity × unit_price


-- WHY ORDER_DATE IS STORED IN ORDERS
-- ----------------------------------------------------------
-- Required for:
-- • Monthly sales trends
-- • Yearly sales reports
-- • Date-range filtering
-- • Business analytics


-- SALES ANALYTICS
-- ----------------------------------------------------------
-- Revenue by Category:
-- Categories → Products → Order_Items
-- Revenue = SUM(quantity × unit_price)
--
-- Monthly Sales:
-- Orders → Order_Items
-- Group by YEAR(order_date), MONTH(order_date)
--
-- Top Customers:
-- Customers → Orders → Order_Items
-- Rank customers using total purchase value,
-- not the number of orders.


-- WINDOW FUNCTIONS
-- ----------------------------------------------------------
-- RANK()
-- Gives the same rank to ties and skips the next rank.
--
-- Example:
-- Revenue : 5000, 5000, 3000
-- Rank    : 1, 1, 3
--
-- DENSE_RANK()
-- Gives the same rank to ties without skipping ranks.
--
-- Example:
-- Revenue : 5000, 5000, 3000
-- Rank    : 1, 1, 2
--
-- Use DESC when ranking highest values first.


-- INDEXES
-- ----------------------------------------------------------
-- Indexes improve query performance by reducing full
-- table scans.
--
-- Create indexes on:
-- • Frequently filtered columns (WHERE)
-- • Frequently joined columns (JOIN)
-- • Frequently sorted/grouped columns (ORDER BY/GROUP BY)
--
-- Important indexes in this project:
-- orders(order_date)
-- orders(customer_id)
-- products(category_id)
-- order_items(order_id)
-- order_items(product_id)
--
-- Note:
-- PRIMARY KEY columns are automatically indexed.


-- EXPLAIN & EXPLAIN ANALYZE
-- ----------------------------------------------------------
-- EXPLAIN:
-- Displays the query execution plan.
--
-- EXPLAIN ANALYZE:
-- Executes the query and shows the actual execution plan
-- with runtime statistics (MySQL 8.0.18+).
--
-- Verify:
-- • key            -> Index being used
-- • possible_keys  -> Candidate indexes
-- • rows           -> Estimated rows scanned
-- • type           -> Join/access method
--
-- Prefer indexed lookups over FULL TABLE SCAN (type = ALL).


-- MY MISTAKES / REVISION
-- ----------------------------------------------------------
-- ✔ FOREIGN KEY syntax requires parentheses:
--   FOREIGN KEY (column_name)
--
-- ✔ End every CREATE TABLE statement with a semicolon (;).
--
-- ✔ Do not leave trailing commas before ')'.
--
-- ✔ Use meaningful aliases (p, c, o, ot) consistently.
--   Avoid referencing undefined aliases.
--
-- ✔ Include all non-aggregated selected columns in GROUP BY
--   for standard SQL compatibility.
--
-- ✔ Group monthly reports by both YEAR() and MONTH()
--   instead of MONTH() alone.
--
-- ✔ Order ranking queries using DESC when ranking highest
--   values first.
--
-- ✔ Top customers should be ranked by total purchase value,
--   not by number of orders.
--
-- ✔ COUNT(order_id) after joining Order_Items counts rows,
--   not necessarily distinct orders.
--
-- ✔ Window functions are applied after aggregation.
--   Aggregate first, then rank the aggregated results.
--
-- ✔ Verify indexes using:
--      SHOW INDEX FROM table_name;
--
-- ✔ Verify query optimization using:
--      EXPLAIN SELECT ...;
--      EXPLAIN ANALYZE SELECT ...;   -- MySQL 8.0.18+
--
-- ✔ '--' comments in MySQL require a space after the dashes:
--      -- Correct comment
--      --Incorrect (may not work in some clients)

-- ==========================================================