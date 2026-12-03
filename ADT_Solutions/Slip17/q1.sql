-- Slip 17 Q1: Flight and Passenger (one-to-many) (SQL)
DROP TABLE IF EXISTS passenger, flight CASCADE;


-- status column is added to identify canceled flights
CREATE TABLE flight (flight_no INT PRIMARY KEY, source VARCHAR(30), destination VARCHAR(30),
  fare NUMERIC CHECK (fare > 0), status VARCHAR(20) DEFAULT 'On Time');
CREATE TABLE passenger (pid INT PRIMARY KEY, pname VARCHAR(30), flight_no INT REFERENCES flight, seat_no VARCHAR(5));

INSERT INTO flight VALUES (1,'Pune','Dubai',9000,'On Time'), (2,'Pune','Delhi',6000,'On Time'), (3,'Pune','Goa',3000,'Canceled');
INSERT INTO passenger VALUES (1,'A',1,'1A'), (2,'B',1,'1B'), (3,'C',1,'1C'), (4,'D',1,'1D'), (5,'E',1,'1E'), (6,'F',1,'1F'),
  (7,'G',2,'2A'), (8,'H',3,'3A');

-- 1. Fare between 5000 and 10000
SELECT * FROM flight WHERE fare BETWEEN 5000 AND 10000;
-- 2. Increase Dubai fare by 10%
UPDATE flight SET fare = fare * 1.10 WHERE destination = 'Dubai';
SELECT * FROM flight ORDER BY flight_no;
-- 3. Delete passengers of canceled flights
DELETE FROM passenger WHERE flight_no IN (SELECT flight_no FROM flight WHERE status = 'Canceled');
-- 4. Destinations with more than 5 passengers
SELECT f.destination, COUNT(*) AS passengers FROM flight f JOIN passenger p ON f.flight_no = p.flight_no
GROUP BY f.destination HAVING COUNT(*) > 5;
