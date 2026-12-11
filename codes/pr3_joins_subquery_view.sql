-- PR3 - SQL queries using all types of Join, Sub-Query and View

DROP DATABASE IF EXISTS joins_db;
CREATE DATABASE joins_db;
USE joins_db;

-- 1. Address of customer whose fname = 'xyz' and lname = 'pqr'
CREATE TABLE customer_master (
    cust_no    INT PRIMARY KEY,
    fname      VARCHAR(20),
    lname      VARCHAR(20),
    branch_no  INT
);

CREATE TABLE address_details (
    cust_no INT,
    add1    VARCHAR(30),
    add2    VARCHAR(30),
    state   VARCHAR(20),
    city    VARCHAR(20),
    pincode INT,
    FOREIGN KEY (cust_no) REFERENCES customer_master(cust_no)
);

INSERT INTO customer_master VALUES
(1, 'xyz', 'pqr', 10), (2, 'Amit', 'Shah', 20), (3, 'Neha', 'Patil', 10), (4, 'Rahul', 'More', 30);

INSERT INTO address_details VALUES
(1, 'Flat 12', 'Akurdi', 'Maharashtra', 'Pune', 411035),
(2, 'Flat 4', 'Nigdi', 'Maharashtra', 'Pune', 411044),
(3, 'Row House 7', 'Ravet', 'Maharashtra', 'Pune', 412101),
(4, 'Flat 9', 'Andheri', 'Maharashtra', 'Mumbai', 400053);

SELECT c.fname, c.lname, a.add1, a.add2, a.city, a.state, a.pincode
FROM customer_master c
INNER JOIN address_details a ON c.cust_no = a.cust_no
WHERE c.fname = 'xyz' AND c.lname = 'pqr';

-- 2. Customers holding fixed deposit of amount more than 5000
CREATE TABLE acc_fixdeposite_cust_details (
    custno    INT,
    acc_fd_no INT
);

CREATE TABLE fixdeposite_dets (
    fd_sr_no INT PRIMARY KEY,
    amt      INT
);

INSERT INTO acc_fixdeposite_cust_details VALUES (1, 501), (2, 502), (3, 503);
INSERT INTO fixdeposite_dets VALUES (501, 10000), (502, 3000), (503, 7500);

-- using join
SELECT c.cust_no, c.fname, c.lname, f.amt
FROM customer_master c
INNER JOIN acc_fixdeposite_cust_details a ON c.cust_no = a.custno
INNER JOIN fixdeposite_dets f ON a.acc_fd_no = f.fd_sr_no
WHERE f.amt > 5000;

-- using sub-query
SELECT cust_no, fname, lname FROM customer_master
WHERE cust_no IN (SELECT custno FROM acc_fixdeposite_cust_details
                  WHERE acc_fd_no IN (SELECT fd_sr_no FROM fixdeposite_dets WHERE amt > 5000));

-- 3. Employee details along with branch names
CREATE TABLE branch_master (
    branch_name VARCHAR(20),
    branch_no   INT PRIMARY KEY
);

CREATE TABLE emp_mstr (
    e_mpno    INT PRIMARY KEY,
    f_name    VARCHAR(20),
    l_name    VARCHAR(20),
    m_name    VARCHAR(20),
    dept      VARCHAR(20),
    desg      VARCHAR(20),
    branch_no INT,
    FOREIGN KEY (branch_no) REFERENCES branch_master(branch_no)
);

INSERT INTO branch_master VALUES ('Akurdi', 10), ('Nigdi', 20), ('Pimpri', 30);
INSERT INTO emp_mstr VALUES
(1, 'Sachin', 'Kale', 'R', 'Sales', 'Manager', 10),
(2, 'Pooja', 'Joshi', 'S', 'IT', 'Developer', 20),
(3, 'Rohit', 'Pawar', 'M', 'HR', 'Executive', 10);

SELECT e.*, b.branch_name
FROM emp_mstr e
INNER JOIN branch_master b ON e.branch_no = b.branch_no;

-- 4. Employee details along with contact details using LEFT outer join and RIGHT join
CREATE TABLE emp_master (
    emp_no INT PRIMARY KEY,
    f_name VARCHAR(20),
    l_name VARCHAR(20),
    m_name VARCHAR(20),
    dept   VARCHAR(20)
);

CREATE TABLE contact_details (
    emp_no    INT,
    cntc_type VARCHAR(10),
    cntc_data VARCHAR(30)
);

INSERT INTO emp_master VALUES
(1, 'Sachin', 'Kale', 'R', 'Sales'), (2, 'Pooja', 'Joshi', 'S', 'IT'), (3, 'Rohit', 'Pawar', 'M', 'HR');
INSERT INTO contact_details VALUES
(1, 'Mobile', '9800000001'), (2, 'Email', 'pooja@mail.com'), (5, 'Mobile', '9800000005');

SELECT e.emp_no, e.f_name, e.l_name, e.dept, c.cntc_type, c.cntc_data
FROM emp_master e
LEFT OUTER JOIN contact_details c ON e.emp_no = c.emp_no;

SELECT e.emp_no, e.f_name, e.l_name, e.dept, c.cntc_type, c.cntc_data
FROM emp_master e
RIGHT JOIN contact_details c ON e.emp_no = c.emp_no;

-- FULL JOIN (MySQL has no FULL OUTER JOIN, so LEFT UNION RIGHT is used)
SELECT e.emp_no, e.f_name, c.cntc_type, c.cntc_data
FROM emp_master e LEFT JOIN contact_details c ON e.emp_no = c.emp_no
UNION
SELECT e.emp_no, e.f_name, c.cntc_type, c.cntc_data
FROM emp_master e RIGHT JOIN contact_details c ON e.emp_no = c.emp_no;

-- 5. Customers who do not have bank branches in their vicinity
CREATE TABLE branch (
    branch_no   INT PRIMARY KEY,
    branch_name VARCHAR(20),
    pincode     INT
);

INSERT INTO branch VALUES (10, 'Akurdi', 411035), (20, 'Nigdi', 411044), (30, 'Pimpri', 411018);

SELECT c.cust_no, c.fname, c.lname, a.pincode
FROM customer_master c
INNER JOIN address_details a ON c.cust_no = a.cust_no
WHERE a.pincode NOT IN (SELECT pincode FROM branch);

-- 6a. View on borrower table (two columns) with insert, update, delete
CREATE TABLE borrower (
    cust_name VARCHAR(20),
    loan_no   INT PRIMARY KEY,
    amount    INT
);

CREATE TABLE depositor (
    cust_name VARCHAR(20),
    acc_no    INT PRIMARY KEY,
    balance   INT
);

INSERT INTO borrower VALUES ('Amit', 201, 15000), ('Neha', 202, 20000);
INSERT INTO depositor VALUES ('Amit', 101, 5000), ('Rahul', 102, 8000);

CREATE VIEW borrower_view AS SELECT cust_name, loan_no FROM borrower;

INSERT INTO borrower_view VALUES ('Rahul', 203);
UPDATE borrower_view SET cust_name = 'Sneha' WHERE loan_no = 202;
DELETE FROM borrower_view WHERE loan_no = 201;
SELECT * FROM borrower_view;
SELECT * FROM borrower;

-- 6b. View on borrower and depositor (one column from each)
CREATE VIEW bor_dep_view AS
SELECT b.loan_no, d.acc_no
FROM borrower b INNER JOIN depositor d ON b.cust_name = d.cust_name;

SELECT * FROM bor_dep_view;

-- A join view can be updated only for one base table at a time
UPDATE bor_dep_view SET loan_no = 204 WHERE acc_no = 102;
SELECT * FROM bor_dep_view;

-- INSERT and DELETE are not allowed on a join view (gives an error)
-- INSERT INTO bor_dep_view VALUES (205, 103);
-- DELETE FROM bor_dep_view WHERE acc_no = 102;
