-- Slip 25 Q3: Student and Teacher (many-to-many with subject) (SQL)
DROP TABLE IF EXISTS student_teacher, student, teacher CASCADE;


CREATE TABLE student (sno INT PRIMARY KEY, s_name VARCHAR(50), s_class VARCHAR(20), s_addr VARCHAR(50));
CREATE TABLE teacher (tno INT PRIMARY KEY, t_name VARCHAR(50), qualification VARCHAR(20), experience INT);
CREATE TABLE student_teacher (sno INT REFERENCES student, tno INT REFERENCES teacher, subject VARCHAR(30), PRIMARY KEY (sno, tno, subject));

INSERT INTO student VALUES (1,'Amit','SYBSc_IT','Pune'), (2,'Neha','SYBSc_IT','Alandi'), (3,'Ravi','FYBSc_IT','Nashik');
INSERT INTO teacher VALUES (1,'Prof. Joshi','M.Sc',8), (2,'Prof. Kale','PhD',12);
INSERT INTO student_teacher VALUES (1,1,'DBMS'), (2,1,'DBMS'), (2,2,'Java'), (3,1,'Python');

-- a) Students in class SYBSc_IT
SELECT * FROM student WHERE s_class = 'SYBSc_IT';
-- b) Subject-wise teacher details
SELECT DISTINCT st.subject, t.* FROM student_teacher st JOIN teacher t ON t.tno = st.tno ORDER BY st.subject;
-- c) Number of subjects taught by each teacher
SELECT t.t_name, COUNT(DISTINCT st.subject) AS subjects
FROM teacher t LEFT JOIN student_teacher st ON t.tno = st.tno GROUP BY t.tno, t.t_name;
-- d) Add Phone_no to student
ALTER TABLE student ADD COLUMN phone_no VARCHAR(15);
SELECT * FROM student;
