-- Slip 7 Q3: Employee and Department (one-to-many) (SQL)
DROP TABLE IF EXISTS employee, department CASCADE;


CREATE TABLE department (dno INT PRIMARY KEY, dname VARCHAR(30), dloc VARCHAR(30));
CREATE TABLE employee (eno INT PRIMARY KEY, ename VARCHAR(30), designation VARCHAR(30), sal NUMERIC, dno INT REFERENCES department);

INSERT INTO department VALUES (1,'IT','Pune'), (2,'HR','Mumbai');
INSERT INTO employee VALUES (1,'Sagar','Developer',60000,1), (2,'Neha','Manager',80000,2), (3,'Sneha','Clerk',30000,2);

-- a) Employees with salary above 50000
SELECT ename FROM employee WHERE sal > 50000;
-- b) Number of employees in each department
SELECT d.dname, COUNT(e.eno) AS employees FROM department d LEFT JOIN employee e ON d.dno = e.dno GROUP BY d.dno, d.dname;
-- c) Increase all salaries by 25%
UPDATE employee SET sal = sal * 1.25;
SELECT * FROM employee ORDER BY eno;
-- d) Employees whose name starts with S
SELECT * FROM employee WHERE ename LIKE 'S%';
