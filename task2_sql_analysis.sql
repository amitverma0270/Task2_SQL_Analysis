-- TASK 2: Advanced SQL Data Analysis
-- Using Window Functions, Subqueries, and CTEs
-- Objective: Identify trends and patterns in Employees and Departments data
show databases;
use codtech_sql;
-- Create Departments Table

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,       -- Unique ID for each department
    dept_name VARCHAR(50)          -- Name of the department
);
-- Insert Data into Departments Table
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations');
-- Create Employees Table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,      
    emp_name VARCHAR(50),       
    dept_id INT,                   
    salary INT,                   
    joining_date DATE,             
    performance_score INT      
);
-- STEP 4: Insert Data into Employees Table
INSERT INTO Employees VALUES
(101, 'Amit', 2, 60000, '2022-01-10', 85),
(102, 'Rahul', 1, 55000, '2022-05-20', 78),
(103, 'Sneha', 3, 70000, '2021-11-15', 90),
(104, 'Priya', 4, 50000, '2023-02-05', 88),
(105, 'Vikas', 2, 65000, '2021-12-01', 82),
(106, 'Neha', 5, 48000, '2023-01-25', 75),
(107, 'Rohit', 3, 72000, '2020-09-30', 95),
(108, 'Anjali', 1, 53000, '2022-03-10', 80),
(109, 'Karan', 2, 61000, '2022-07-18', 89),
(110, 'Pooja', 4, 51000, '2023-04-12', 83),
(111, 'Sahil', NULL, 47000, '2023-05-01', 77),
(112, 'Nisha', 5, 49000, '2021-10-05', 92),
(113, 'Arjun', 2, 66000, '2021-08-20', 84),
(114, 'Meena', NULL, 45000, '2023-06-01', 70),
(115, 'Deepak', 3, 73000, '2020-11-11', 96);
--  CTE Example
-- Employees earning more than their department average
WITH DeptAvg AS (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY dept_id
)
SELECT 
    e.emp_name, 
    e.salary, 
    d.dept_name, 
    da.avg_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
JOIN DeptAvg da ON e.dept_id = da.dept_id
WHERE e.salary > da.avg_salary;
-- Window Function Example
-- Rank employees in each department by performance score
SELECT 
    emp_name,
    dept_id,
    performance_score,
    RANK() OVER(PARTITION BY dept_id ORDER BY performance_score DESC) AS rank_in_dept
FROM Employees;
-- Subquery Example
-- Employees earning above overall average salary
SELECT emp_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);
-- Window Function Example
-- Cumulative salary over joining date
SELECT 
    emp_name,
    joining_date,
    salary,
    SUM(salary) OVER (ORDER BY joining_date) AS cumulative_salary
FROM Employees;
-- CTE + Window Function
-- Top performer per department
WITH TopPerDept AS (
    SELECT 
        dept_id,
        emp_name,
        performance_score,
        RANK() OVER(PARTITION BY dept_id ORDER BY performance_score DESC) AS rank_in_dept
    FROM Employees
)
SELECT dept_id, emp_name, performance_score
FROM TopPerDept
WHERE rank_in_dept = 1;
-- Optional Analysis
-- Employees without assigned department
SELECT emp_name, salary
FROM Employees
WHERE dept_id IS NULL;