-- Slip 16 Q1: Student and Marks (one-to-many) (SQL)
DROP TABLE IF EXISTS marks, student CASCADE;


CREATE TABLE student (stud_id INT PRIMARY KEY, stud_name VARCHAR(30), class VARCHAR(20));
CREATE TABLE marks (stud_id INT REFERENCES student ON DELETE CASCADE, subject VARCHAR(30),
  marks INT CHECK (marks BETWEEN 0 AND 100), PRIMARY KEY (stud_id, subject));

INSERT INTO student VALUES (1,'Amit','FY'), (2,'Neha','FY'), (3,'Ravi','FY');
INSERT INTO marks VALUES (1,'Maths',85), (1,'Science',98), (2,'Maths',92), (2,'Science',70), (3,'Maths',30), (3,'Science',50);

-- 1. Students with 80 to 100 in Maths
SELECT s.stud_name, m.marks FROM student s JOIN marks m ON s.stud_id = m.stud_id
WHERE m.subject = 'Maths' AND m.marks BETWEEN 80 AND 100;
-- 2. Add 5 marks in Science (LEAST keeps the value within 100)
UPDATE marks SET marks = LEAST(marks + 5, 100) WHERE subject = 'Science';
SELECT * FROM marks ORDER BY stud_id, subject;
-- 3. Delete students who failed in any subject
DELETE FROM student WHERE stud_id IN (SELECT stud_id FROM marks WHERE marks < 35);
SELECT * FROM student;
-- 4. Subjects with average marks above 70
SELECT subject, AVG(marks) AS average FROM marks GROUP BY subject HAVING AVG(marks) > 70;
