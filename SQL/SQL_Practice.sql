
-- SQL Practice Portfolio

-- 1. Create Employee Table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

-- 2. Insert Records
INSERT INTO Employee VALUES
(1, 'Arun', 'IT', 45000.00, 'Chennai'),
(2, 'Priya', 'HR', 35000.00, 'Bangalore'),
(3, 'Rahul', 'IT', 55000.00, 'Chennai'),
(4, 'Sneha', 'Finance', 40000.00, 'Hyderabad'),
(5, 'Karthik', 'IT', 60000.00, 'Chennai');

-- 3. Display All Employees
SELECT * FROM Employee;

-- 4. WHERE Condition
SELECT * FROM Employee
WHERE salary > 40000;

-- 5. ORDER BY
SELECT * FROM Employee
ORDER BY salary DESC;

-- 6. Aggregate Functions
SELECT
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM Employee;

-- 7. GROUP BY
SELECT department, AVG(salary) AS average_salary
FROM Employee
GROUP BY department;

-- 8. HAVING
SELECT department, COUNT(*) AS employee_count
FROM Employee
GROUP BY department
HAVING COUNT(*) > 1;

-- 9. Subquery
SELECT * FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

-- 10. UPDATE
UPDATE Employee
SET salary = 50000
WHERE emp_id = 1;

-- 11. DELETE
DELETE FROM Employee
WHERE emp_id = 5;
