-- Task 4: CTEs (WITH clause)
-- Using same tables from Task 3

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);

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

-- Query 1: CTE - customer_totals - Total per customer
WITH customer_totals AS (
    SELECT customer_id, SUM(amount) AS total_amount
    FROM orders
    GROUP BY customer_id
)
SELECT c.name, ct.total_amount
FROM customer_totals ct
JOIN customers c ON c.id = ct.customer_id;

-- Query 2: CTE - Customers whose total > 500
WITH customer_totals AS (
    SELECT customer_id, SUM(amount) AS total_amount
    FROM orders
    GROUP BY customer_id
)
SELECT c.name, ct.total_amount
FROM customer_totals ct
JOIN customers c ON c.id = ct.customer_id
WHERE ct.total_amount > 500;

-- Query 3: TWO CTEs Joined - name, total, order count
WITH customer_totals AS (
    SELECT customer_id, SUM(amount) AS total_amount
    FROM orders
    GROUP BY customer_id
),
order_counts AS (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT c.name, ct.total_amount, oc.order_count
FROM customer_totals ct
JOIN order_counts oc ON ct.customer_id = oc.customer_id
JOIN customers c ON c.id = ct.customer_id;

-- Bonus: Same output using SUBQUERY (No CTE)
SELECT c.name, sub.total_amount
FROM (
    SELECT customer_id, SUM(amount) AS total_amount
    FROM orders
    GROUP BY customer_id
) AS sub
JOIN customers c ON c.id = sub.customer_id
WHERE sub.total_amount > 500;
