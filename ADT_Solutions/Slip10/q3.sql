-- Slip 10 Q3: Person and Area (one-to-many) (SQL)
DROP TABLE IF EXISTS person, area CASCADE;


CREATE TABLE area (aname VARCHAR(30) PRIMARY KEY, area_type VARCHAR(10) CHECK (area_type IN ('urban','rural')));
CREATE TABLE person (pnumber INT PRIMARY KEY, pname VARCHAR(30), birthdate DATE, income NUMERIC, aname VARCHAR(30) NOT NULL REFERENCES area);

INSERT INTO area VALUES ('Kothrud','urban'), ('Wadgaon','rural');
INSERT INTO person VALUES (1,'Ayush','1998-04-02',45000,'Kothrud'), (2,'Ayesha','2000-08-11',95000,'Kothrud'), (3,'Ramesh','1990-01-20',25000,'Wadgaon');

-- a) Names starting with Ay
SELECT pname FROM person WHERE pname LIKE 'Ay%';
-- b) Delete people staying in rural areas
DELETE FROM person WHERE aname IN (SELECT aname FROM area WHERE area_type = 'rural');
SELECT * FROM person;
-- c) Count of people area-wise
SELECT aname, COUNT(*) AS people FROM person GROUP BY aname;
-- d) Income between 30000 and 90000
SELECT pname FROM person WHERE income BETWEEN 30000 AND 90000;
