-- PR6 - Cursors (All types: Implicit, Explicit, Cursor FOR Loop, Parameterized Cursor) - MySQL
-- MySQL notes:
--   * Implicit cursor attributes: ROW_COUNT() is used for SQL%ROWCOUNT / %FOUND / %NOTFOUND
--   * No cursor FOR loop: it is written as an explicit cursor with a LOOP
--   * No parameterized cursor: the cursor uses a procedure parameter in its WHERE clause

DROP DATABASE IF EXISTS cursor_db;
CREATE DATABASE cursor_db;
USE cursor_db;

-- ---------------------------------------------------------------
-- 1. Implicit cursor: activate accounts inactive for last 365 days
-- ---------------------------------------------------------------
CREATE TABLE accounts (
    acc_no         INT PRIMARY KEY,
    last_trans     DATE,
    status         VARCHAR(10)
);
INSERT INTO accounts VALUES
(1, '2025-01-10', 'inactive'), (2, '2026-11-01', 'active'), (3, '2024-06-15', 'inactive');

DELIMITER //
CREATE PROCEDURE activate_accounts()
BEGIN
    DECLARE v_rows INT;
    UPDATE accounts SET status = 'active'
    WHERE status = 'inactive' AND last_trans < CURDATE() - INTERVAL 365 DAY;

    SET v_rows = ROW_COUNT();                -- SQL%ROWCOUNT
    IF v_rows > 0 THEN                       -- SQL%FOUND
        SELECT CONCAT(v_rows, ' account(s) activated') AS message;
    ELSE                                     -- SQL%NOTFOUND
        SELECT 'No account activated' AS message;
    END IF;
END //
DELIMITER ;

CALL activate_accounts();
CALL activate_accounts();
SELECT * FROM accounts;

-- ---------------------------------------------------------------
-- 2. Explicit cursor: 10% raise for salary < average, log in increment_salary
-- ---------------------------------------------------------------
CREATE TABLE emp (
    e_no   INT PRIMARY KEY,
    d_no   INT,
    salary INT
);
CREATE TABLE increment_salary (
    e_no   INT,
    salary INT
);
INSERT INTO emp VALUES (1, 10, 20000), (2, 10, 40000), (3, 20, 25000), (4, 20, 50000), (5, 30, 30000);

DELIMITER //
CREATE PROCEDURE raise_salary()
BEGIN
    DECLARE v_eno INT;
    DECLARE v_sal INT;
    DECLARE v_avg DECIMAL(10,2);
    DECLARE done INT DEFAULT 0;
    DECLARE c_emp CURSOR FOR SELECT e_no, salary FROM emp WHERE salary < v_avg;   -- declare
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    SELECT AVG(salary) INTO v_avg FROM emp;
    OPEN c_emp;                                                                   -- open
    emp_loop: LOOP
        FETCH c_emp INTO v_eno, v_sal;                                            -- fetch
        IF done = 1 THEN LEAVE emp_loop; END IF;
        UPDATE emp SET salary = salary * 1.10 WHERE e_no = v_eno;
        INSERT INTO increment_salary VALUES (v_eno, v_sal * 1.10);
    END LOOP;
    CLOSE c_emp;                                                                  -- close
END //
DELIMITER ;

CALL raise_salary();
SELECT * FROM emp;
SELECT * FROM increment_salary;

-- ---------------------------------------------------------------
-- 3. Explicit cursor: mark students with attendance < 75 as detained (D)
-- ---------------------------------------------------------------
CREATE TABLE stud21 (roll INT, att INT, status VARCHAR(1));
CREATE TABLE d_stud (roll INT, att INT);
INSERT INTO stud21 VALUES (1, 80, NULL), (2, 60, NULL), (3, 70, NULL), (4, 90, NULL);

DELIMITER //
CREATE PROCEDURE mark_detained()
BEGIN
    DECLARE v_roll INT;
    DECLARE v_att INT;
    DECLARE done INT DEFAULT 0;
    DECLARE c_stud CURSOR FOR SELECT roll, att FROM stud21 WHERE att < 75;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN c_stud;
    stud_loop: LOOP
        FETCH c_stud INTO v_roll, v_att;
        IF done = 1 THEN LEAVE stud_loop; END IF;
        UPDATE stud21 SET status = 'D' WHERE roll = v_roll;
        INSERT INTO d_stud VALUES (v_roll, v_att);
    END LOOP;
    CLOSE c_stud;
END //
DELIMITER ;

CALL mark_detained();
SELECT * FROM stud21;
SELECT * FROM d_stud;

-- ---------------------------------------------------------------
-- 4. Parameterized cursor: merge N_RollCall into O_RollCall, skip existing rows
-- ---------------------------------------------------------------
CREATE TABLE o_rollcall (roll INT, name VARCHAR(20));
CREATE TABLE n_rollcall (roll INT, name VARCHAR(20));
INSERT INTO o_rollcall VALUES (1, 'Atharva'), (2, 'Mohak'), (3, 'Aanchal');
INSERT INTO n_rollcall VALUES (2, 'Mohak'), (3, 'Aanchal'), (4, 'Himanshu'), (5, 'Akshata');

DELIMITER //
CREATE PROCEDURE merge_rollcall(IN p_from_roll INT)
BEGIN
    DECLARE v_roll INT;
    DECLARE v_name VARCHAR(20);
    DECLARE v_count INT;
    DECLARE done INT DEFAULT 0;
    -- cursor uses the parameter p_from_roll
    DECLARE c_new CURSOR FOR SELECT roll, name FROM n_rollcall WHERE roll >= p_from_roll;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN c_new;
    merge_loop: LOOP
        FETCH c_new INTO v_roll, v_name;
        IF done = 1 THEN LEAVE merge_loop; END IF;
        SELECT COUNT(*) INTO v_count FROM o_rollcall WHERE roll = v_roll;
        IF v_count = 0 THEN
            INSERT INTO o_rollcall VALUES (v_roll, v_name);
        END IF;
    END LOOP;
    CLOSE c_new;
END //
DELIMITER ;

CALL merge_rollcall(1);
SELECT * FROM o_rollcall ORDER BY roll;

-- ---------------------------------------------------------------
-- 5. Parameterized cursor: department wise average salary into dept_salary
-- ---------------------------------------------------------------
CREATE TABLE dept_salary (d_no INT, avg_salary DECIMAL(10,2));

DELIMITER //
CREATE PROCEDURE dept_avg(IN p_dno INT)
BEGIN
    DECLARE v_avg DECIMAL(10,2);
    DECLARE done INT DEFAULT 0;
    DECLARE c_dept CURSOR FOR SELECT AVG(salary) FROM emp WHERE d_no = p_dno;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN c_dept;
    FETCH c_dept INTO v_avg;
    IF v_avg IS NOT NULL THEN
        INSERT INTO dept_salary VALUES (p_dno, v_avg);
    END IF;
    CLOSE c_dept;
END //
DELIMITER ;

CALL dept_avg(10);
CALL dept_avg(20);
CALL dept_avg(30);
SELECT * FROM dept_salary;

-- ---------------------------------------------------------------
-- 6. Cursor FOR loop: detained students (written as cursor + loop in MySQL)
--    Oracle version:
--    FOR rec IN c_stud LOOP
--        UPDATE stud21 SET status = 'D' WHERE roll = rec.roll;
--        INSERT INTO d_stud VALUES (rec.roll, rec.att);
--    END LOOP;
-- ---------------------------------------------------------------
TRUNCATE TABLE d_stud;
UPDATE stud21 SET status = NULL;

DELIMITER //
CREATE PROCEDURE mark_detained_for()
BEGIN
    DECLARE v_roll INT;
    DECLARE v_att INT;
    DECLARE done INT DEFAULT 0;
    DECLARE c_stud CURSOR FOR SELECT roll, att FROM stud21 WHERE att < 75;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN c_stud;
    REPEAT
        FETCH c_stud INTO v_roll, v_att;
        IF done = 0 THEN
            UPDATE stud21 SET status = 'D' WHERE roll = v_roll;
            INSERT INTO d_stud VALUES (v_roll, v_att);
        END IF;
    UNTIL done = 1 END REPEAT;
    CLOSE c_stud;
END //
DELIMITER ;

CALL mark_detained_for();
SELECT * FROM stud21;
SELECT * FROM d_stud;
