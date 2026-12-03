-- Slip 6 Q3: University courses (one-to-many) (SQL)
DROP TABLE IF EXISTS subjects, students CASCADE;


CREATE TABLE students (roll_no VARCHAR(10) PRIMARY KEY, name VARCHAR(50), major VARCHAR(40), year INT);
-- one student -> many subjects
CREATE TABLE subjects (subject_code VARCHAR(10) PRIMARY KEY, subject_name VARCHAR(50), credits INT,
                       roll_no VARCHAR(10) REFERENCES students ON DELETE SET NULL);

-- 1. Insert records (S104 is added so that step 5 has a row to delete)
INSERT INTO students VALUES ('S101','Amit','Physics',1), ('S102','Neha','Maths',2), ('S103','Ravi','Commerce',1), ('S104','Sita','Biology',3);
INSERT INTO subjects VALUES ('C1','Python',4,'S101'), ('C2','Database',4,'S101'), ('C3','Algebra',3,'S102');

-- 2. Name, major, year
SELECT name, major, year FROM students;
-- 3. Subjects sorted by name
SELECT * FROM subjects ORDER BY subject_name;
-- 4. Change major of S103
UPDATE students SET major = 'Computer Science' WHERE roll_no = 'S103';
-- 5. Delete S104
DELETE FROM students WHERE roll_no = 'S104';
SELECT * FROM students ORDER BY roll_no;
