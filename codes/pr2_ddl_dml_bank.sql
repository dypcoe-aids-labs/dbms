-- PR2 - SQL queries using Insert, Select, Update, Delete with operators, functions and set operators
-- Use of SQL objects: Table, View, Index, Sequence, Synonym, Constraints

DROP DATABASE IF EXISTS bank;
CREATE DATABASE bank;
USE bank;

CREATE TABLE branch (
    branch_name VARCHAR(20) PRIMARY KEY,
    branch_city VARCHAR(20) NOT NULL,
    assets      INT CHECK (assets > 0)
);

CREATE TABLE customer (
    cust_name   VARCHAR(20) PRIMARY KEY,
    cust_street VARCHAR(30),
    cust_city   VARCHAR(20)
);

CREATE TABLE account (
    acc_no      INT PRIMARY KEY,
    branch_name VARCHAR(20),
    balance     INT CHECK (balance >= 0),
    FOREIGN KEY (branch_name) REFERENCES branch(branch_name) ON DELETE CASCADE
);

CREATE TABLE depositor (
    cust_name VARCHAR(20),
    acc_no    INT,
    PRIMARY KEY (cust_name, acc_no),
    FOREIGN KEY (cust_name) REFERENCES customer(cust_name),
    FOREIGN KEY (acc_no) REFERENCES account(acc_no) ON DELETE CASCADE
);

CREATE TABLE loan (
    loan_no     INT PRIMARY KEY,
    branch_name VARCHAR(20),
    amount      INT CHECK (amount > 0),
    FOREIGN KEY (branch_name) REFERENCES branch(branch_name) ON DELETE CASCADE
);

CREATE TABLE borrower (
    cust_name VARCHAR(20),
    loan_no   INT,
    PRIMARY KEY (cust_name, loan_no),
    FOREIGN KEY (cust_name) REFERENCES customer(cust_name),
    FOREIGN KEY (loan_no) REFERENCES loan(loan_no) ON DELETE CASCADE
);

INSERT INTO branch VALUES
('Akurdi', 'Pune', 500000), ('Nigdi', 'Nigdi', 300000), ('Pimpri', 'Pune', 400000);

INSERT INTO customer VALUES
('Amit', 'MG Road', 'Pune'), ('Neha', 'FC Road', 'Pune'), ('Rahul', 'Station Rd', 'Nigdi'),
('Sneha', 'JM Road', 'Pune'), ('Vikas', 'Link Rd', 'Pimpri');

INSERT INTO account VALUES
(101, 'Akurdi', 15000), (102, 'Akurdi', 9000), (103, 'Nigdi', 20000),
(104, 'Pimpri', 13000), (105, 'Akurdi', 18000);

INSERT INTO depositor VALUES
('Amit', 101), ('Neha', 102), ('Rahul', 103), ('Sneha', 104), ('Amit', 105);

INSERT INTO loan VALUES
(201, 'Akurdi', 15000), (202, 'Akurdi', 10000), (203, 'Nigdi', 1400),
(204, 'Pimpri', 25000), (205, 'Akurdi', 1350);

INSERT INTO borrower VALUES
('Amit', 201), ('Vikas', 202), ('Rahul', 203), ('Neha', 204), ('Vikas', 205);

-- Q1. Names of all branches in loan relation
SELECT DISTINCT branch_name FROM loan;

-- Q2. Loan numbers for loans made at Akurdi branch with amount > 12000
SELECT loan_no FROM loan WHERE branch_name = 'Akurdi' AND amount > 12000;

-- Q3. Customers who have a loan: name, loan_no and amount
SELECT b.cust_name, l.loan_no, l.amount
FROM borrower b, loan l
WHERE b.loan_no = l.loan_no;

-- Q4. Customers in alphabetical order who have a loan from Akurdi branch
SELECT b.cust_name
FROM borrower b, loan l
WHERE b.loan_no = l.loan_no AND l.branch_name = 'Akurdi'
ORDER BY b.cust_name;

-- Q5. Customers who have an account or loan or both
SELECT cust_name FROM depositor
UNION
SELECT cust_name FROM borrower;

-- Q6. Customers who have both account and loan (MySQL has no INTERSECT before 8.0.31, so IN is used)
SELECT DISTINCT cust_name FROM depositor
WHERE cust_name IN (SELECT cust_name FROM borrower);

-- Q7. Customers who have an account but no loan (MINUS done using NOT IN)
SELECT DISTINCT cust_name FROM depositor
WHERE cust_name NOT IN (SELECT cust_name FROM borrower);

-- Q8. Average account balance at Akurdi branch
SELECT AVG(balance) FROM account WHERE branch_name = 'Akurdi';

-- Q9. Average account balance at each branch
SELECT branch_name, AVG(balance) FROM account GROUP BY branch_name;

-- Q10. Number of depositors at each branch
SELECT a.branch_name, COUNT(DISTINCT d.cust_name) AS no_of_depositors
FROM depositor d, account a
WHERE d.acc_no = a.acc_no
GROUP BY a.branch_name;

-- Q11. Branches where average account balance > 12000
SELECT branch_name, AVG(balance) FROM account
GROUP BY branch_name
HAVING AVG(balance) > 12000;

-- Q12. Number of tuples in customer relation
SELECT COUNT(*) FROM customer;

-- Q13. Total loan amount given by bank
SELECT SUM(amount) FROM loan;

-- Q14. Delete all loans with amount between 1300 and 1500
DELETE FROM loan WHERE amount BETWEEN 1300 AND 1500;
SELECT * FROM loan;

-- Q15. Delete all tuples at every branch located in Nigdi
DELETE FROM branch WHERE branch_city = 'Nigdi';
SELECT * FROM branch;
SELECT * FROM account;

-- Q16. Synonym for customer table as cust
-- (MySQL has no CREATE SYNONYM, so a view is used as the other name)
-- Oracle: CREATE SYNONYM cust FOR customer;
CREATE VIEW cust AS SELECT * FROM customer;
SELECT * FROM cust;

-- Q17. Sequence roll_seq used in student table for roll_no column
-- (MySQL uses AUTO_INCREMENT as the sequence)
-- Oracle: CREATE SEQUENCE roll_seq START WITH 1 INCREMENT BY 1;
CREATE TABLE student (
    roll_no INT PRIMARY KEY AUTO_INCREMENT,
    name    VARCHAR(20)
);
ALTER TABLE student AUTO_INCREMENT = 1;
INSERT INTO student (name) VALUES ('Atharva'), ('Mohak'), ('Aanchal');
SELECT * FROM student;

-- Index
CREATE INDEX idx_branch ON account(branch_name);
SHOW INDEX FROM account;

-- Update
UPDATE account SET balance = balance + 1000 WHERE branch_name = 'Akurdi';
SELECT * FROM account;
