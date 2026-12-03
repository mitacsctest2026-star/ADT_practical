-- Slip 14 Q1: Course and Student (one-to-many) (SQL)
DROP TABLE IF EXISTS student, course CASCADE;


CREATE TABLE course (course_id INT PRIMARY KEY, course_name VARCHAR(30), fees NUMERIC CHECK (fees > 0));
CREATE TABLE student (roll_no INT PRIMARY KEY, stud_name VARCHAR(30), course_id INT REFERENCES course);

INSERT INTO course VALUES (1,'B.Com',30000), (2,'BBA',50000), (3,'BCA',60000);
INSERT INTO student VALUES (1,'Amit',1), (2,'Neha',1), (3,'Ravi',2), (4,'Sita',2), (5,'Om',3);

-- 1. Courses with fees above 40000
SELECT * FROM course WHERE fees > 40000;
-- 2. Move all B.Com students to BBA
UPDATE student SET course_id = (SELECT course_id FROM course WHERE course_name = 'BBA')
WHERE course_id = (SELECT course_id FROM course WHERE course_name = 'B.Com');
SELECT * FROM student ORDER BY roll_no;
-- 3. Delete a student by name
DELETE FROM student WHERE stud_name = 'Om';
-- 4. Courses having more than 3 students
SELECT c.course_name, COUNT(*) AS students FROM course c JOIN student s ON c.course_id = s.course_id
GROUP BY c.course_id, c.course_name HAVING COUNT(*) > 3;
