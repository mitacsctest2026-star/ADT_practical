-- Slip 18 Q1: Teacher and College (many-to-one, 3NF) (SQL)
DROP TABLE IF EXISTS teacher, college CASCADE;


CREATE TABLE college (code INT PRIMARY KEY, college_name VARCHAR(30), address VARCHAR(50));
CREATE TABLE teacher (teacher_id INT PRIMARY KEY, teacher_name VARCHAR(30), qualification VARCHAR(20) NOT NULL,
  specialization VARCHAR(30), salary NUMERIC, desg VARCHAR(30), code INT REFERENCES college);

INSERT INTO college VALUES (1,'Abhinav','Pune'), (2,'Modern','Shivajinagar'), (3,'MIT','Alandi');
INSERT INTO teacher VALUES (101,'Dr. Patil','PhD','Computer Science',80000,'Professor',1),
  (102,'Prof. Joshi','M.Sc','Maths',50000,'Lecturer',2), (103,'Prof. Kirti','PhD','Computer Science',70000,'Professor',3);

-- 1. College details for Computer Science teachers
SELECT DISTINCT c.* FROM college c JOIN teacher t ON c.code = t.code WHERE t.specialization = 'Computer Science';
-- 2. Details of colleges Abhinav and Modern
SELECT * FROM college WHERE college_name IN ('Abhinav','Modern');
-- 3. Change name of teacher 103 to Dr.Kirti
UPDATE teacher SET teacher_name = 'Dr.Kirti' WHERE teacher_id = 103;
SELECT * FROM teacher WHERE teacher_id = 103;
