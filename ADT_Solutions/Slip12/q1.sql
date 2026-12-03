-- Slip 12 Q1: Plan and Customer (one-to-many, 3NF) (SQL)
DROP TABLE IF EXISTS customer, plan CASCADE;


CREATE TABLE plan (plan_no INT PRIMARY KEY, plan_name VARCHAR(30), fix_amt NUMERIC CHECK (fix_amt > 0));
CREATE TABLE customer (cust_no INT PRIMARY KEY, cust_name VARCHAR(30), mobile_no VARCHAR(15), plan_no INT REFERENCES plan);

INSERT INTO plan VALUES (1,'Basic',200), (2,'Silver',400), (3,'Gold',700);
INSERT INTO customer VALUES (1,'Amit','9000000001',1), (2,'Neha','9000000002',2), (3,'Ravi','9000000003',3);

-- 1. Plans with fix_amt above 300
SELECT * FROM plan WHERE fix_amt > 300;
-- 2. Move customer Amit from Basic to Silver
UPDATE customer SET plan_no = (SELECT plan_no FROM plan WHERE plan_name = 'Silver')
WHERE cust_name = 'Amit' AND plan_no = (SELECT plan_no FROM plan WHERE plan_name = 'Basic');
SELECT * FROM customer ORDER BY cust_no;
-- 3. Delete a customer by name
DELETE FROM customer WHERE cust_name = 'Ravi';
SELECT * FROM customer ORDER BY cust_no;
