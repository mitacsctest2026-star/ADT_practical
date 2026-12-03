-- Slip 15 Q1: Branch and Account (one-to-many) (SQL)
DROP TABLE IF EXISTS account, branch CASCADE;


CREATE TABLE branch (branch_id INT PRIMARY KEY, branch_name VARCHAR(30), city VARCHAR(30));
CREATE TABLE account (acc_no INT PRIMARY KEY, cust_name VARCHAR(30), balance NUMERIC CHECK (balance >= 0), branch_id INT REFERENCES branch);

INSERT INTO branch VALUES (1,'Delhi','New Delhi'), (2,'Pune','Pune');
INSERT INTO account VALUES (101,'Amit',45000,1), (102,'Neha',30000,1), (103,'Ravi',0,2), (104,'Sita',15000,2);

-- 1. Balance between 10000 and 50000
SELECT * FROM account WHERE balance BETWEEN 10000 AND 50000;
-- 2. Add 1000 for customers of the Delhi branch
UPDATE account SET balance = balance + 1000 WHERE branch_id IN (SELECT branch_id FROM branch WHERE branch_name = 'Delhi');
SELECT * FROM account ORDER BY acc_no;
-- 3. Delete accounts with zero balance
DELETE FROM account WHERE balance = 0;
-- 4. Branches with average balance above 25000
SELECT b.branch_name, AVG(a.balance) AS avg_balance FROM branch b JOIN account a ON a.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name HAVING AVG(a.balance) > 25000;
