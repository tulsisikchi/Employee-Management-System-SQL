USE EmployeeDB;

-- 1. Display all employees
SELECT * FROM Employee;

-- 2. Employees with salary greater than 50000
SELECT * FROM Employee
WHERE Salary > 50000;

-- 3. Employees in IT Department
SELECT * FROM Employee
WHERE Dept_ID = 102;

-- 4. Sort employees by salary
SELECT * FROM Employee
ORDER BY Salary DESC;

-- 5. Highest salary
SELECT MAX(Salary) AS Highest_Salary
FROM Employee;

-- 6. Lowest salary
SELECT MIN(Salary) AS Lowest_Salary
FROM Employee;

-- 7. Average salary
SELECT AVG(Salary) AS Average_Salary
FROM Employee;

-- 8. Count employees
SELECT COUNT(*) AS Total_Employees
FROM Employee;

-- 9. Department-wise employee count
SELECT Department.Dept_Name,
COUNT(Employee.Emp_ID) AS Employee_Count
FROM Employee
INNER JOIN Department
ON Employee.Dept_ID = Department.Dept_ID
GROUP BY Department.Dept_Name;

-- 10. Employee with department name
SELECT Employee.Name,
Department.Dept_Name,
Employee.Salary
FROM Employee
INNER JOIN Department
ON Employee.Dept_ID = Department.Dept_ID;

-- 11. Update salary
UPDATE Employee
SET Salary = 65000
WHERE Emp_ID = 2;

-- 12. Delete employee
DELETE FROM Employee
WHERE Emp_ID = 8;