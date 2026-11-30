-- Task 2: Aggregations - COUNT, SUM, AVG, MAX, MIN, GROUP BY, HAVING

-- Create Table
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

-- Insert Data (8 rows - Task 2 Expected Output ku etha maari)
INSERT INTO employees VALUES
(1, 'Arun', 'Sales', 32000, 'Chennai'),
(2, 'Priya', 'Sales', 50000, 'Chennai'),
(3, 'Suresh', 'HR', 30000, 'Chennai'),
(4, 'Divya', 'HR', 63000, 'Madurai'),
(5, 'Karthik', 'IT', 55000, 'Bangalore'),
(6, 'Meena', 'IT', 68000, 'Chennai'),
(7, 'Rahul', 'IT', 80000, 'Bangalore'),
(8, 'Anitha', 'Finance', 90000, 'Chennai');

-- Query 1: Count employees in each department
SELECT department, COUNT(*) AS emp_count
FROM employees
GROUP BY department;

-- Query 2: Average salary per department (rounded to 2 decimals)
SELECT department, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department;

-- Query 3: Only departments with 2 or more employees
SELECT department, COUNT(*) AS emp_count
FROM employees
GROUP BY department
HAVING COUNT(*) >= 2;

-- Query 4: Only departments whose average salary > 50000
SELECT department, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000;

-- Query 5: Total, Highest, Lowest salary of all employees
SELECT SUM(salary) AS total_salary, MAX(salary) AS max_salary, MIN(salary) AS min_salary
FROM employees;

-- Bonus: Department with highest total salary
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC
LIMIT 1;
