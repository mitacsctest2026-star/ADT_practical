-- Slip 22 Q3: Property and Owner (one-to-many) (SQL)
DROP TABLE IF EXISTS property, owner CASCADE;


CREATE TABLE owner (o_name VARCHAR(50) PRIMARY KEY, o_address VARCHAR(50), phone VARCHAR(15));
CREATE TABLE property (pno INT PRIMARY KEY, description VARCHAR(50), area VARCHAR(30), o_name VARCHAR(50) NOT NULL REFERENCES owner);

INSERT INTO owner VALUES ('John','MG Road','9000000001'), ('Mary','FC Road','9000000002');
INSERT INTO property VALUES (1,'2BHK flat','Bangalore','John'), (2,'Villa','Pune','John'), (3,'Shop','Bangalore','Mary');

-- a) Properties in Bangalore
SELECT * FROM property WHERE area = 'Bangalore';
-- b) Update John's phone number
UPDATE owner SET phone = '988151110' WHERE o_name = 'John';
SELECT * FROM owner;
-- c) Number of properties per owner
SELECT o_name, COUNT(*) AS properties FROM property GROUP BY o_name;
-- d) Add owner_age
ALTER TABLE owner ADD COLUMN owner_age INT;
SELECT * FROM owner;
