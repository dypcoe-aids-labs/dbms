-- PR7 - Database Trigger (Row level and Statement level, Before and After triggers) - MySQL
-- Trigger on Library table: old values of updated or deleted records go into Library_Audit.
-- (MySQL supports only row level triggers: FOR EACH ROW. OLD/NEW = :OLD/:NEW in Oracle)

DROP DATABASE IF EXISTS trigger_db;
CREATE DATABASE trigger_db;
USE trigger_db;

CREATE TABLE library (
    book_id   INT PRIMARY KEY,
    book_name VARCHAR(30),
    author    VARCHAR(30),
    copies    INT
);

CREATE TABLE library_audit (
    book_id    INT,
    book_name  VARCHAR(30),
    author     VARCHAR(30),
    copies     INT,
    action     VARCHAR(10),
    changed_on DATETIME
);

INSERT INTO library VALUES
(1, 'DBMS', 'Korth', 5), (2, 'Operating System', 'Galvin', 3), (3, 'Python', 'Guido', 4);

DELIMITER //
-- AFTER UPDATE row level trigger
CREATE TRIGGER trg_library_update
AFTER UPDATE ON library
FOR EACH ROW
BEGIN
    INSERT INTO library_audit
    VALUES (OLD.book_id, OLD.book_name, OLD.author, OLD.copies, 'UPDATE', NOW());
END //

-- BEFORE DELETE row level trigger
CREATE TRIGGER trg_library_delete
BEFORE DELETE ON library
FOR EACH ROW
BEGIN
    INSERT INTO library_audit
    VALUES (OLD.book_id, OLD.book_name, OLD.author, OLD.copies, 'DELETE', NOW());
END //

-- BEFORE INSERT trigger: copies cannot be negative
CREATE TRIGGER trg_library_insert
BEFORE INSERT ON library
FOR EACH ROW
BEGIN
    IF NEW.copies < 0 THEN
        SET NEW.copies = 0;
    END IF;
END //
DELIMITER ;

UPDATE library SET copies = 10 WHERE book_id = 1;
DELETE FROM library WHERE book_id = 2;
INSERT INTO library VALUES (4, 'Java', 'Herbert', -2);

SELECT * FROM library;
SELECT book_id, book_name, author, copies, action FROM library_audit;
SHOW TRIGGERS;
