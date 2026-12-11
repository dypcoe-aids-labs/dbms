-- PR5 - Named PL/SQL Block: Stored Procedure and Stored Function (MySQL)
-- proc_Grade: 990-1500 -> Distinction, 900-989 -> First Class, 825-899 -> Higher Second Class
-- Stud_Marks(name, total_marks)  Result(Roll, Name, Class)

DROP DATABASE IF EXISTS proc_db;
CREATE DATABASE proc_db;
USE proc_db;

CREATE TABLE stud_marks (
    roll        INT PRIMARY KEY,
    name        VARCHAR(20),
    total_marks INT
);

CREATE TABLE result (
    roll  INT,
    name  VARCHAR(20),
    class VARCHAR(25)
);

INSERT INTO stud_marks VALUES
(1, 'Atharva', 1200), (2, 'Mohak', 950), (3, 'Aanchal', 850), (4, 'Himanshu', 700);

-- Stored Function: returns the class for given marks
DELIMITER //
CREATE FUNCTION func_grade(p_marks INT)
RETURNS VARCHAR(25)
DETERMINISTIC
BEGIN
    DECLARE v_class VARCHAR(25);
    IF p_marks >= 990 AND p_marks <= 1500 THEN
        SET v_class = 'Distinction';
    ELSEIF p_marks >= 900 AND p_marks <= 989 THEN
        SET v_class = 'First Class';
    ELSEIF p_marks >= 825 AND p_marks <= 899 THEN
        SET v_class = 'Higher Second Class';
    ELSE
        SET v_class = 'No Category';
    END IF;
    RETURN v_class;
END //

-- Stored Procedure: categorizes one student and stores it in Result
CREATE PROCEDURE proc_grade(IN p_roll INT)
BEGIN
    DECLARE v_name VARCHAR(20);
    DECLARE v_marks INT;
    DECLARE EXIT HANDLER FOR NOT FOUND
        SELECT CONCAT('Roll no ', p_roll, ' not found') AS message;

    SELECT name, total_marks INTO v_name, v_marks FROM stud_marks WHERE roll = p_roll;

    INSERT INTO result VALUES (p_roll, v_name, func_grade(v_marks));
END //

-- Block that uses the procedure for every student
CREATE PROCEDURE grade_all()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE n INT;
    SELECT MAX(roll) INTO n FROM stud_marks;
    WHILE i <= n DO
        CALL proc_grade(i);
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL grade_all();
SELECT * FROM result;

-- A function can be called inside a SELECT query
SELECT name, total_marks, func_grade(total_marks) AS class FROM stud_marks;
