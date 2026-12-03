-- Slip 9 Q3: Student and Competition (many-to-many with rank, year) (SQL)
DROP TABLE IF EXISTS participation, student, competition CASCADE;


CREATE TABLE student (sreg_no INT PRIMARY KEY, s_name VARCHAR(30),
  class VARCHAR(20) CHECK (class IN ('FYBSc_IT','SYBSc_IT','TYBSc_IT')));
CREATE TABLE competition (c_no INT PRIMARY KEY, c_name VARCHAR(30), c_type VARCHAR(30));
CREATE TABLE participation (sreg_no INT REFERENCES student ON DELETE CASCADE, c_no INT REFERENCES competition,
  s_rank INT, comp_year INT, PRIMARY KEY (sreg_no, c_no, comp_year));

INSERT INTO student VALUES (1,'Amit','FYBSc_IT'), (2,'Neha','SYBSc_IT'), (3,'Ravi','TYBSc_IT');
INSERT INTO competition VALUES (1,'Quiz','Academic'), (2,'Coding','Technical'), (3,'Debate','Cultural');
INSERT INTO participation VALUES (1,1,2,2023), (2,1,1,2023), (2,2,1,2020), (3,3,1,2020);

-- a) Students with 1st rank in the different competitions
SELECT c.c_name, s.s_name, p.comp_year FROM participation p
JOIN student s ON s.sreg_no = p.sreg_no JOIN competition c ON c.c_no = p.c_no
WHERE p.s_rank = 1 ORDER BY c.c_name;
-- b) Delete FYBSc_IT students who took part in Quiz in 2023
DELETE FROM student WHERE class = 'FYBSc_IT' AND sreg_no IN
  (SELECT p.sreg_no FROM participation p JOIN competition c ON c.c_no = p.c_no WHERE c.c_name = 'Quiz' AND p.comp_year = 2023);
SELECT * FROM student;
-- c) Students in more than one competition
SELECT s.s_name FROM student s JOIN participation p ON s.sreg_no = p.sreg_no
GROUP BY s.sreg_no, s.s_name HAVING COUNT(DISTINCT p.c_no) > 1;
-- d) Competitions held in 2020
SELECT DISTINCT c.c_name FROM competition c JOIN participation p ON c.c_no = p.c_no WHERE p.comp_year = 2020;
