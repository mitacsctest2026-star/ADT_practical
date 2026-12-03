-- Slip 13 Q1: Project and Department (many-to-one, 3NF) (SQL)
DROP TABLE IF EXISTS project, department CASCADE;


CREATE TABLE department (dno INT PRIMARY KEY, dname VARCHAR(30), hod VARCHAR(30), loc VARCHAR(30));
CREATE TABLE project (pno INT PRIMARY KEY, pname VARCHAR(30), start_date DATE, budget NUMERIC,
  status CHAR(1) CHECK (status IN ('C','P','I')), dno INT REFERENCES department);

INSERT INTO department VALUES (1,'IT','Dr. Rao','Pune'), (2,'R&D','Dr. Sen','Mumbai');
INSERT INTO project VALUES (1,'Portal','2025-01-10',40000,'P',1), (2,'App','2025-03-01',90000,'P',2),
  (3,'Survey','2024-07-15',30000,'I',2), (4,'Audit','2024-02-01',60000,'C',1);

-- 1. Number of projects with status P
SELECT COUNT(*) AS progressive_projects FROM project WHERE status = 'P';
-- 2. Projects with budget below 50000
SELECT * FROM project WHERE budget < 50000;
-- 3. Delete Incomplete projects (the paper says "employees", but status belongs to Project)
DELETE FROM project WHERE status = 'I';
SELECT * FROM project;
