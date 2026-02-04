# Task 2 – Advanced SQL Data Analysis

## Objective
The purpose of this task is to perform advanced data analysis on the Employees and Departments tables using SQL. 
We are using **CTEs (Common Table Expressions), Window Functions, and Subqueries** to identify trends, patterns, and key insights in the data.

---

## Tables Used

### 1. Departments
- `dept_id` : Unique ID for each department
- `dept_name` : Name of the department

### 2. Employees
- `emp_id` : Unique Employee ID
- `emp_name` : Employee Name
- `dept_id` : Department ID (foreign key to Departments)
- `salary` : Employee Salary
- `joining_date` : Date of Joining
- `performance_score` : Performance Score (0-100)

---

## SQL Techniques Implemented

1. **CTEs (Common Table Expressions)**  
   - Used to calculate department average salary  
   - Used to identify top performers per department  

2. **Window Functions**  
   - `RANK() OVER(PARTITION BY dept_id ORDER BY performance_score DESC)` → Ranking employees within departments  
   - `SUM(salary) OVER(ORDER BY joining_date)` → Cumulative salary trend over time  

3. **Subqueries**  
   - Identify employees earning above overall average salary  

---

## Analysis & Insights

1. **Employees earning above department average**  
   - Helps identify high-earning employees in each department  

2. **Top performers in each department**  
   - Useful for appraisal and reward programs  

3. **Employees earning above overall average salary**  
   - Shows high-performing employees company-wide  

4. **Cumulative salary trend**  
   - Visualizes payroll growth over time  

5. **Employees without department**  
   - Useful for HR to assign missing departments and clean data  

---

## Tools Used

- MySQL / MariaDB  
- VS Code  
- GitHub (for version control and submission)  
- Browser / Snipping tool (optional, for query outputs)  

---

## Deliverables

1. `task2_sql_analysis.sql` → Contains all queries, table creation, and comments  
2. Optional: Query output screenshots (for validation)  
3. This `README.md` → Explains objective, tables, techniques, and analysis
