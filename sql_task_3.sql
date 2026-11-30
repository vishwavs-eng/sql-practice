-- Task 3: Joins - INNER, LEFT, RIGHT, FULL OUTER

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

-- Create Tables
CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);

-- Insert Data
INSERT INTO customers VALUES
(1, 'Arun'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Divya');

INSERT INTO orders VALUES
(101, 1, 500),
(102, 1, 700),
(103, 2, 300),
(104, 5, 900);

-- Query 1: INNER JOIN - Only matching customers + orders
SELECT c.name, o.id AS order_id, o.amount
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id;

-- Query 2: LEFT JOIN - All customers, even with no orders
SELECT c.name, o.id AS order_id, o.amount
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id;

-- Query 3: RIGHT JOIN - All orders, even with no customer
SELECT c.name, o.id AS order_id, o.amount
FROM customers c
RIGHT JOIN orders o ON c.id = o.customer_id;

-- Query 4: FULL OUTER JOIN - All customers + All orders
SELECT c.name, o.id AS order_id, o.amount
FROM customers c
FULL OUTER JOIN orders o ON c.id = o.customer_id;

-- Query 5: Customers who NEVER placed an order
SELECT c.name
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;
