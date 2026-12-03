-- Slip 24 Q3: Banking system (SQL)
DROP TABLE IF EXISTS transactions, accounts CASCADE;


CREATE TABLE accounts (account_no VARCHAR(10) PRIMARY KEY, holder_name VARCHAR(50), balance NUMERIC, account_type VARCHAR(20));
CREATE TABLE transactions (txn_id INT PRIMARY KEY, account_no VARCHAR(10) REFERENCES accounts, amount NUMERIC, txn_type VARCHAR(20));

-- 1. Insert records (a 4th account A104 is added so that step 5 has a row to delete)
INSERT INTO accounts VALUES ('A101','Amit',5000,'Savings'), ('A102','Neha',12000,'Current'), ('A103','Ravi',8000,'Savings'), ('A104','Sita',0,'Savings');
INSERT INTO transactions VALUES (1,'A101',500,'Deposit'), (2,'A102',2000,'Withdrawal'), (3,'A103',1000,'Deposit');

-- 2. Holder name and balance
SELECT holder_name, balance FROM accounts;
-- 3. Transactions sorted by type
SELECT * FROM transactions ORDER BY txn_type;
-- 4. Change account type of A103
UPDATE accounts SET account_type = 'Current' WHERE account_no = 'A103';
-- 5. Delete account A104
DELETE FROM accounts WHERE account_no = 'A104';
SELECT * FROM accounts ORDER BY account_no;
