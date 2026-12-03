-- Slip 19 Q1: Driver and Car (many-to-many, 3NF) (SQL)
DROP TABLE IF EXISTS driver_car, driver, car CASCADE;


CREATE TABLE driver (driver_id INT PRIMARY KEY, driver_name VARCHAR(30) NOT NULL, address VARCHAR(50));
CREATE TABLE car (license_no VARCHAR(15) PRIMARY KEY, model VARCHAR(30), year INT);
CREATE TABLE driver_car (driver_id INT REFERENCES driver ON UPDATE CASCADE, license_no VARCHAR(15) REFERENCES car,
  PRIMARY KEY (driver_id, license_no));

INSERT INTO driver VALUES (1,'KARAN','Pune'), (2,'Neha','Mumbai'), (3,'Ravi','Nashik');
INSERT INTO car VALUES ('MH12A1','Swift',2006), ('MH14B2','City',2010), ('MH15C3','Swift',2018);
INSERT INTO driver_car VALUES (1,'MH12A1'), (2,'MH15C3'), (3,'MH14B2');

-- 1. Number of persons using a Swift car
SELECT COUNT(DISTINCT dc.driver_id) AS swift_users FROM driver_car dc JOIN car c ON c.license_no = dc.license_no WHERE c.model = 'Swift';
-- 2. Change driver id of KARAN to 101
UPDATE driver SET driver_id = 101 WHERE driver_name = 'KARAN';
SELECT * FROM driver ORDER BY driver_id;
-- 3. Cars launched in 2006
SELECT * FROM car WHERE year = 2006;
