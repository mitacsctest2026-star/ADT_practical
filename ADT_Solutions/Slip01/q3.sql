-- Slip 1 Q3: Book and Author (many-to-many) (SQL)
DROP TABLE IF EXISTS book_author, book, author CASCADE;


CREATE TABLE book (bno INT PRIMARY KEY, bname VARCHAR(50), pubname VARCHAR(50) NOT NULL, price NUMERIC CHECK (price > 0));
CREATE TABLE author (ano INT PRIMARY KEY, aname VARCHAR(50) NOT NULL);
CREATE TABLE book_author (bno INT REFERENCES book ON DELETE CASCADE, ano INT REFERENCES author ON DELETE CASCADE, PRIMARY KEY (bno, ano));

INSERT INTO book VALUES (1,'Database Design','Weilly',450), (2,'Zero to One','Penguin',300), (3,'Java Basics','Weilly',500);
INSERT INTO author VALUES (1,'Lee'), (2,'Peter'), (3,'James');
INSERT INTO book_author VALUES (1,1), (2,2), (3,3), (3,1);

-- a) Number of books of each publisher
SELECT pubname, COUNT(*) AS books FROM book GROUP BY pubname;
-- b) Author-wise list of books
SELECT a.aname, b.bname FROM author a JOIN book_author ba ON a.ano = ba.ano JOIN book b ON b.bno = ba.bno ORDER BY a.aname;
-- c) Books whose name starts with Z
SELECT * FROM book WHERE bname LIKE 'Z%';
-- d) Book name with author Lee and publisher Weilly
SELECT b.bname FROM book b JOIN book_author ba ON b.bno = ba.bno JOIN author a ON a.ano = ba.ano
WHERE a.aname = 'Lee' AND b.pubname = 'Weilly';
