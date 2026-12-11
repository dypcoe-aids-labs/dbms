-- PR4 - PL/SQL block using Control structure and Exception handling (MySQL)
-- MySQL has no anonymous blocks, so each block is written as a procedure.
-- "Entered by user" values are passed as parameters in CALL.

DROP DATABASE IF EXISTS plsql_db;
CREATE DATABASE plsql_db;
USE plsql_db;

-- ---------------------------------------------------------------
-- 1. Stud(Roll, Att, Status): attendance < 75 -> 'D' (Term not granted)
--    else 'ND' (Term granted). Handle the exception for an invalid roll no.
-- ---------------------------------------------------------------
CREATE TABLE stud (
    roll   INT PRIMARY KEY,
    att    INT,
    status VARCHAR(2)
);
INSERT INTO stud (roll, att) VALUES (1, 80), (2, 60), (3, 75);

DELIMITER //
CREATE PROCEDURE check_attendance(IN p_roll INT)
BEGIN
    DECLARE v_att INT;
    -- predefined exception: NO_DATA_FOUND
    DECLARE EXIT HANDLER FOR NOT FOUND
        SELECT CONCAT('Roll no ', p_roll, ' not found') AS message;

    SELECT att INTO v_att FROM stud WHERE roll = p_roll;

    IF v_att < 75 THEN
        UPDATE stud SET status = 'D' WHERE roll = p_roll;
        SELECT 'Term not granted' AS message;
    ELSE
        UPDATE stud SET status = 'ND' WHERE roll = p_roll;
        SELECT 'Term granted' AS message;
    END IF;
END //
DELIMITER ;

CALL check_attendance(1);
CALL check_attendance(2);
CALL check_attendance(9);
SELECT * FROM stud;

-- ---------------------------------------------------------------
-- 2. User defined exception: withdrawal more than current balance
-- ---------------------------------------------------------------
CREATE TABLE account_master (
    acc_no  INT PRIMARY KEY,
    balance INT
);
INSERT INTO account_master VALUES (101, 10000), (102, 5000);

DELIMITER //
CREATE PROCEDURE withdraw(IN p_acc INT, IN p_amt INT)
BEGIN
    DECLARE v_bal INT;
    -- user defined exception
    DECLARE insufficient_balance CONDITION FOR SQLSTATE '45000';
    DECLARE EXIT HANDLER FOR insufficient_balance
        SELECT CONCAT('Withdrawal of ', p_amt, ' failed: insufficient balance') AS message;

    SELECT balance INTO v_bal FROM account_master WHERE acc_no = p_acc;

    IF p_amt > v_bal THEN
        SIGNAL insufficient_balance;     -- RAISE
    ELSE
        UPDATE account_master SET balance = balance - p_amt WHERE acc_no = p_acc;
        SELECT CONCAT('Withdrawn ', p_amt, ', new balance ', v_bal - p_amt) AS message;
    END IF;
END //
DELIMITER ;

CALL withdraw(101, 3000);
CALL withdraw(102, 8000);
SELECT * FROM account_master;

-- ---------------------------------------------------------------
-- 3. Borrower(Roll_no, Name, Date_of_Issue, Name_of_Book, Status)
--    Fine(Roll_no, Date, Amt)
--    15-30 days -> Rs 5 per day, > 30 days -> Rs 50 per day
--    After return, status changes from I to R
-- ---------------------------------------------------------------
CREATE TABLE borrower (
    roll_no       INT,
    name          VARCHAR(20),
    date_of_issue DATE,
    name_of_book  VARCHAR(30),
    status        CHAR(1)
);

CREATE TABLE fine (
    roll_no INT,
    date    DATE,
    amt     INT
);

INSERT INTO borrower VALUES
(1, 'Atharva', CURDATE() - INTERVAL 10 DAY, 'DBMS', 'I'),
(2, 'Mohak',   CURDATE() - INTERVAL 20 DAY, 'Java', 'I'),
(3, 'Aanchal', CURDATE() - INTERVAL 40 DAY, 'Python', 'I');

DELIMITER //
CREATE PROCEDURE return_book(IN p_roll INT, IN p_book VARCHAR(30))
BEGIN
    DECLARE v_issue DATE;
    DECLARE v_days INT;
    DECLARE v_fine INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR NOT FOUND
        SELECT 'No such book issued to this roll no' AS message;

    SELECT date_of_issue INTO v_issue FROM borrower
    WHERE roll_no = p_roll AND name_of_book = p_book AND status = 'I';

    SET v_days = DATEDIFF(CURDATE(), v_issue);

    IF v_days > 30 THEN
        SET v_fine = v_days * 50;
    ELSEIF v_days >= 15 THEN
        SET v_fine = v_days * 5;
    END IF;

    UPDATE borrower SET status = 'R' WHERE roll_no = p_roll AND name_of_book = p_book;

    IF v_fine > 0 THEN
        INSERT INTO fine VALUES (p_roll, CURDATE(), v_fine);
    END IF;

    SELECT CONCAT('Days: ', v_days, ', Fine: Rs ', v_fine) AS message;
END //
DELIMITER ;

CALL return_book(1, 'DBMS');
CALL return_book(2, 'Java');
CALL return_book(3, 'Python');
CALL return_book(4, 'C++');
SELECT * FROM borrower;
SELECT * FROM fine;
