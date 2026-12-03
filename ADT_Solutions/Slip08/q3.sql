-- Slip 8 Q3: Project and Employee (many-to-many) (SQL)
DROP TABLE IF EXISTS works_on, project, employee CASCADE;


CREATE TABLE project (p_no INT PRIMARY KEY, p_name VARCHAR(30), p_type VARCHAR(30), duration INT);
CREATE TABLE employee (e_no INT PRIMARY KEY, e_name VARCHAR(30), qualification VARCHAR(20), joindate DATE);
CREATE TABLE works_on (p_no INT REFERENCES project ON DELETE CASCADE, e_no INT REFERENCES employee ON DELETE CASCADE,
                       PRIMARY KEY (p_no, e_no));

INSERT INTO project VALUES (1,'Robotics','Research',12), (2,'Website','Development',6);
INSERT INTO employee VALUES (1,'Nitin','M.Sc','2022-06-01'), (2,'Asha','B.E.','2021-03-15'), (3,'Nisha','MCA','2023-01-10');
INSERT INTO works_on VALUES (1,1), (1,2), (2,3);

-- a) Employees whose name starts with N
SELECT * FROM employee WHERE e_name LIKE 'N%';
-- b) Names in alphabetical order
SELECT e_name FROM employee ORDER BY e_name;
-- c) Delete employees with qualification B.E.
DELETE FROM employee WHERE qualification = 'B.E.';
SELECT * FROM employee;
-- d) Employee numbers not working on Robotics
SELECT e_no FROM employee WHERE e_no NOT IN
  (SELECT w.e_no FROM works_on w JOIN project p ON p.p_no = w.p_no WHERE p.p_name = 'Robotics');
