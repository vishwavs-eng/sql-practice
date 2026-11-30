-- Task 1: Employees Table - SQL Queries

-- Create Table
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

-- Insert Data (8 rows)
INSERT INTO employees VALUES
(1, 'Arun', 'HR', 30000, 'Chennai'),
(2, 'Priya', 'IT', 45000, 'Chennai'),
(3, 'Suresh', 'IT', 68000, 'Chennai'),
(4, 'Divya', 'Finance', 75000, 'Chennai'),
(5, 'Karthik', 'IT', 90000, 'Bangalore'),
(6, 'Meena', 'HR', 35000, 'Madurai'),
(7, 'Rahul', 'Finance', 80000, 'Bangalore'),
(8, 'Anitha', 'IT', 60000, 'Madurai');

-- Query 1: Chennai employees ordered by salary DESC
SELECT id, name, department, salary, city FROM employees WHERE city = 'Chennai' ORDER BY salary DESC;

-- Query 2: Top 3 highest paid + Annual Salary
SELECT id, name, salary, salary * 12 AS annual_salary FROM employees ORDER BY salary DESC LIMIT 3;

-- Query 3: Page 2 (LIMIT 3 OFFSET 3)
SELECT id, name, department, salary, city FROM employees ORDER BY id LIMIT 3 OFFSET 3;
