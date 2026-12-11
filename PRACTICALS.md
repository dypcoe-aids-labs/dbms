# DBMS Lab – Problem Statements, Theory and Conclusions

Software Laboratory I – Database Management System · TY B.Tech AI & DS · Sem V

---

## PR1 – Conceptual design using ER Model, Reducing ER into tables, Normalization

**Problem Statement:**
FYN Client & Project Tracker – a database to manage clients, packages, projects, shoots, deliverables, team members and payments. Draw its ER diagram, reduce the ER diagram into tables and normalize the tables.

**Theory:**
The ER model is used in the conceptual design of a database and is shown as an ER diagram. An **entity** is a real-world object: a strong entity has a primary key, a weak entity has none and depends on a strong entity. **Attributes** describe an entity and can be simple, composite, single valued, multi-valued, derived or key. A **relationship** is an association among entities, with mapping constraints 1:1, 1:N, N:1, M:N and total or partial participation.

**ER to tables:** Each strong entity becomes a table; a weak entity takes the strong entity's primary key as foreign key; in 1:N the N side gets the foreign key; M:N relationships and multivalued attributes get separate tables.

**Normalization** removes redundancy and anomalies. 1NF – only single valued attributes; 2NF – no partial dependency; 3NF – no transitive dependency; BCNF – for every X->Y, X is a super key.

**Code:** [pr1_er_model_fyn_tracker.sql](codes/pr1_er_model_fyn_tracker.sql)

**Conclusion:**
Thus, we have successfully studied Entity Relationship Diagram, converting it into tables & Normalization.

---

## PR2 – SQL queries using Insert, Select, Update, Delete with operators, functions and set operators

**Problem Statement:**
Account(Acc_no, branch_name, balance), Branch(branch_name, branch_city, assets), Customer(cust_name, cust_street, cust_city), Depositor(cust_name, acc_no), Loan(loan_no, branch_name, amount), Borrower(cust_name, loan_no).
Create the above tables with appropriate constraints like primary key, foreign key, check constraints, not null etc.
1. Find the names of all branches in loan relation.
2. Find all loan numbers for loans made at Akurdi Branch with loan amount > 12000.
3. Find all customers who have a loan from bank. Find their names, loan_no and loan amount.
4. List all customers in alphabetical order who have loan from Akurdi branch.
5. Find all customers who have an account or loan or both at bank.
6. Find all customers who have both account and loan at bank.
7. Find all customers who have account but no loan at the bank.
8. Find average account balance at Akurdi branch.
9. Find the average account balance at each branch.
10. Find no. of depositors at each branch.
11. Find the branches where average account balance > 12000.
12. Find number of tuples in customer relation.
13. Calculate total loan amount given by bank.
14. Delete all loans with loan amount between 1300 and 1500.
15. Delete all tuples at every branch located in Nigdi.
16. Create synonym for customer table as cust.
17. Create sequence roll_seq and use in student table for roll_no column.

**Objective:** To write SQL queries using DML, operators, functions and set operators.
**Outcome:** Ability to write DDL and DML commands.
**Software:** MySQL/Oracle

**Theory:**
SQL (Structured Query Language) is used to access and manipulate databases. **DDL** (CREATE, ALTER, DROP, TRUNCATE) defines structure; **DML** (SELECT, INSERT, UPDATE, DELETE) handles data; **DCL** (GRANT, REVOKE) controls access; **TCL** (COMMIT, ROLLBACK) manages transactions. A **view** is a virtual table, a **sequence** generates unique numbers and a **synonym** gives another name to an object. **Constraints:** NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT. **Aggregate functions** (AVG, COUNT, MAX, MIN, SUM) return one value from a group. **Set operations:** UNION, UNION ALL, INTERSECT, MINUS.

**Code:** [pr2_ddl_dml_bank.sql](codes/pr2_ddl_dml_bank.sql)

**Conclusion:**
Thus, we have successfully studied DDL, DML commands and implemented SQL Queries.

---

## PR3 – SQL queries using concepts like all types of Join, Sub-Query and View

**Problem Statement:**
1. customer_master(cust_no, fname, lname), address_details(cust_no, add1, add2, state, city, pincode) – Retrieve the address of customer whose fname is 'xyz' and lname is 'pqr'.
2. customer_master(cust_no, fname, lname), acc_fixdeposite_cust_details(custno, acc_fd_no), fixdeposite_dets(fd_sr_no, amt) – List the customers holding fixed deposit of amount more than 5000.
3. emp_mstr(e_mpno, f_name, l_name, m_name, dept, desg, branch_no), branch_master(branch_name, branch_no) – List the employee details along with branch names to which they belong.
4. emp_master(emp_no, f_name, l_name, m_name, dept), contact_details(emp_no, cntc_type, cntc_data) – List the employee details along with contact details using left outer join & right join.
5. customer_master(cust_no, fname, lname, branch_no), address_details(cust_no, pincode), branch(branch_no, branch_name, pincode) – List the customers who do not have bank branches in their vicinity.
6. a) Create view on borrower table by selecting any two columns and perform insert, update, delete operations.
   b) Create view on borrower & depositor table by selecting any one column from each table, perform insert, update, delete operations.

**Objective:** To write SQL queries using all types of Join, Sub-Query and View.
**Outcome:** Able to write SQL queries using joins, sub-queries and views.
**Software:** MySQL/Oracle

**Theory:**
A JOIN combines rows from two or more tables based on a related column. INNER JOIN returns matching rows from both tables; LEFT JOIN returns all rows of the left table with matches from the right; RIGHT JOIN returns all rows of the right table with matches from the left; FULL JOIN returns all rows when there is a match in either table.

**Subquery:** A query nested inside a larger query; it can occur in a SELECT, FROM or WHERE clause. **View:** A virtual table based on the result-set of an SQL statement.

**Code:** [pr3_joins_subquery_view.sql](codes/pr3_joins_subquery_view.sql)

**Conclusion:**
Thus, we have successfully studied Joins, Subqueries and views and implemented SQL Queries.

---

## PR4 – A PL/SQL block of code (Use of Control structure and Exception handling)

**Problem Statement:**
1. Consider table Stud(Roll, Att, Status). Roll no. of student will be entered by user. Attendance of roll no. entered by user will be checked in Stud table. If attendance is less than 75% then display the message "Term not granted" and set the status in stud table as "D". Otherwise display message "Term granted" and set the status as "ND". Handle the exceptions.
2. The account_master table records the current balance for an account, which is updated whenever any deposits or withdrawals take place. If the withdrawal attempted is more than the current balance held in the account, the user defined exception is raised, displaying an appropriate message.
3. Borrower(Roll_no, Name, Date_of_Issue, Name_of_Book, Status), Fine(Roll_no, Date, Amt)
   - Accept Roll_no & Name of Book from user.
   - Check the number of days (from date of issue); if days are between 15 to 30 then fine amount will be Rs 5 per day.
   - If no. of days > 30, fine will be Rs 50 per day & for days less than 30, Rs 5 per day.
   - After submitting the book, status will change from I to R.
   - If condition of fine is true, then details will be stored into fine table.
   - Also handle the exception by named exception handler or user defined exception handler.

**Objective:** To write a PL/SQL block using control structure and exception handling.
**Outcome:** Able to write code using control structure and exception handling.
**Software:** MySQL/Oracle

**Theory:**
PL/SQL architecture has three parts: the PL/SQL block (the code), the PL/SQL engine (runs procedural statements and sends SQL to the server) and the database server (runs SQL and stores data).

A PL/SQL block has a Declaration section (optional), an Executable section (required) and an Exception section (optional). **Control structures:** IF-THEN, IF-THEN-ELSE, IF-THEN-ELSIF, CASE, and loops – simple LOOP with EXIT, WHILE and FOR. **Exceptions:** predefined exceptions are raised automatically by Oracle; user-defined exceptions are declared and raised using RAISE.

**Code:** [pr4_plsql_control_exception.sql](codes/pr4_plsql_control_exception.sql)

**Conclusion:**
Hence successfully learned to write PL/SQL code using control structure and exception handling.

---

## PR5 – Named PL/SQL Block: Stored Procedure and Stored Function

**Problem Statement:**
Write a Stored Procedure namely proc_Grade for the categorization of student. If marks scored by students in examination is <=1500 and marks>=990 then student will be placed in distinction category; if marks scored are between 989 and 900 category is first class; if marks 899 and 825 category is Higher Second Class. Write a PL/SQL block to use procedure created with above requirement.
Stud_Marks(name, total_marks), Result(Roll, Name, Class)

**Objective:** To understand the difference between procedure and function and their commands.
**Outcome:** Students will be able to write stored procedures and stored functions.
**Software:** MySQL/Oracle

**Theory:**
Procedures and functions are named subprograms stored in the database as database objects. Parameters can be IN (input, default), OUT (output) or IN OUT (both). A **procedure** performs a task; it cannot return a value through RETURN and is called using EXEC or from another block. A **function** is mainly used for calculation and must return a value using RETURN; a function without DML can be called in a SELECT query. Both can take parameters and can be called from other PL/SQL blocks.

**Code:** [pr5_stored_procedure_function.sql](codes/pr5_stored_procedure_function.sql)

**Conclusion:**
Performed implementation of procedures and functions in MYSQL successfully.

---

## PR6 – PL/SQL code block using Cursors (Implicit, Explicit, Cursor FOR Loop, Parameterized Cursor)

**Problem Statement:**
1. **Implicit Cursor:** The bank manager has decided to activate all those accounts which were previously marked as inactive for performing no transaction in last 365 days. Write a PL/SQL block (using implicit cursor) to update the status of account and display an appropriate message based on the no. of rows affected by the update. (Use of %FOUND, %NOTFOUND, %ROWCOUNT)
2. **Explicit Cursor:** Organization has decided to increase the salary of employees by 10% of existing salary, who are having salary less than average salary of organization. Whenever such salary updates take place, a record for the same is maintained in the increment_salary table. EMP(E_no, Salary), increment_salary(E_no, Salary)
3. **Explicit Cursor:** College has decided to mark all those students detained (D) who are having attendance less than 75%. Whenever such update takes place, a record for the same is maintained in the D_Stud table. stud21(roll, att, status), d_stud(roll, att)
4. **Parameterized Cursor:** Merge the data available in the newly created table N_RollCall with the data available in the table O_RollCall. If the data in the first table already exists in the second table then that data should be skipped.
5. **Parameterized Cursor:** Consider table EMP(e_no, d_no, Salary); department wise average salary should be inserted into new table dept_salary(d_no, Avg_salary).
6. **Cursor FOR Loop:** Same as 3 (detained students) using explicit cursor FOR loop.

**Objective:** To write a PL/SQL block using all types of cursors.
**Outcome:** Able to write PL/SQL code using cursors.
**Software:** MySQL/Oracle

**Theory:**
When an SQL statement is processed, Oracle creates a memory area called the context area; a cursor is a pointer to it. **Implicit cursors** are created automatically for DML statements; the attributes %FOUND, %NOTFOUND, %ISOPEN and %ROWCOUNT give their status. **Explicit cursors** are declared by the programmer for a SELECT that returns more than one row and are used in four steps: declare, open, fetch, close. In a **cursor FOR loop** the fetch and %NOTFOUND check are done implicitly and the loop variable is of type cursorname%ROWTYPE.

**Code:** [pr6_cursors.sql](codes/pr6_cursors.sql)

**Conclusion:**
Performed implementation of cursors in MYSQL successfully.

---

## PR7 – Database Trigger (Row level and Statement level, Before and After Triggers)

**Problem Statement:**
Write a database trigger on Library table. The system should keep track of the records that are being updated or deleted. The old value of updated or deleted records should be added in Library_Audit table.

**Objective:** To understand the concept of triggers and its types.
**Outcome:** Students will be able to understand row level, statement level, before and after triggers.
**Software:** MySQL/Oracle

**Theory:**
A trigger is a named database object that runs automatically on an INSERT, UPDATE or DELETE on a table. A **row level** trigger fires once for each affected row; a **statement level** trigger fires once per statement. A **BEFORE** trigger runs before the change and an **AFTER** trigger runs after it. **:NEW** refers to the new row (insert/update) and **:OLD** to the old row (update/delete). INSERTING, UPDATING and DELETING identify the event that fired the trigger. Main clauses: OR REPLACE, ON table-name, FOR EACH ROW and WHEN (condition).

**Code:** [pr7_trigger_library_audit.sql](codes/pr7_trigger_library_audit.sql)

**Conclusion:**
Performed implementation of Triggers in PL/SQL successfully.

---

## PR8 – MongoDB Queries using CRUD operations (CRUD operations, SAVE method, logical operators)

**Problem Statement:**
1. Create Database DYPCOE.
2. Create following collections: Teachers(Tname, dno, dname, experience, salary, date_of_joining), Students(Sname, roll_no, class).
3. Find the information about all teachers.
4. Find the information about all teachers of computer department.
5. Find the information about all teachers of computer, IT and E&TC department.
6. Find the information about all teachers of computer, IT and E&TC department having salary greater than or equal to 10000/-.
7. Find the student information having roll_no = 2 or Sname = xyz.
8. Update the experience of teacher praveen to 10 years; if the entry is not available in database consider the entry as new entry.
9. Update the department of all the teachers working in IT department to COMP.
10. Find the teachers name and their experience from teachers collection.
11. Using save() method insert one entry in department collection.
12. Using save() method change the dept of teacher praveen to IT.
13. Delete all the documents from teachers collection having IT dept.
14. Display with pretty() method, the first 3 documents in teachers collection in ascending order.

**Objective:** To write MongoDB queries using CRUD operations, SAVE method and logical operators.
**Outcome:** Able to write MongoDB queries using CRUD operations.
**Software:** MongoDB

**Theory:**
MongoDB is a cross-platform, document oriented database. A **database** holds collections, a **collection** is a group of documents (like a table, with no fixed schema) and a **document** is a set of key-value pairs.

| RDBMS | MongoDB |
|---|---|
| Database | Database |
| Table | Collection |
| Tuple/Row | Document |
| Column | Field |
| Table Join | Embedded Documents |
| Primary Key | Primary Key (default key _id provided by MongoDB) |
| Mysqld/Oracle | mongod |
| mysql/sqlplus | mongo |

**CRUD:** Create – insertOne(), insertMany(); Read – find(); Update – updateOne(), updateMany(), replaceOne(); Delete – deleteOne(), deleteMany(). **Logical operators:** $and, $or, $not, $nor.

**Code:** [pr8_mongodb_crud.js](codes/pr8_mongodb_crud.js)

**Conclusion:**
Performed and implemented the CRUD operations and logical operators.

---

## PR9 – Database Connectivity

**Problem Statement:**
Write a program to implement MySQL/Oracle database connectivity with any front end language to implement Database navigation operations (add, delete, edit etc.)

**Objective:** To understand database connectivity using a database and a front-end language.
**Outcome:** Able to connect a database with a front-end language.
**Software:** Python, MySQL

**Theory:**
MySQL is an open-source RDBMS. A front-end program connects to it through a driver or connector (JDBC for Java, mysql-connector for Python). Steps: 1. connect by passing host, username and password; 2. create a cursor/statement object; 3. execute SQL queries such as CREATE, INSERT, UPDATE, DELETE and SELECT; 4. commit the changes; 5. close the connection.

**Code:** [pr9_db_connectivity.py](codes/pr9_db_connectivity.py)

**Conclusion:**
Successfully learned to write code for database connectivity.

---

## PR10 – Mini Project

**Title:** FYN Client & Project Tracker

**Problem Statement:**
Develop an application for the problem statement of PR1 following the Software Development Life Cycle, using any front end (Python/Java/PHP/…) and any SQL/NoSQL backend (MongoDB/MySQL/Oracle). Test and validate it using manual/automation testing, and submit a project report (group of 2–3 students).

**Technology Used:** Front End – HTML, JavaScript; Backend – Node.js (Vercel serverless functions); Database – MongoDB Atlas

**Objective:** Ability to develop an application.
**Outcome:** Able to develop an application using a front end and a backend following the SDLC.

**Report contents:** Title, Abstract, Introduction, Scope, SRS, ER Diagram, Data Dictionary, Relational Design, Normalization, GUI Screenshots, Source Code, Data Reports, Testing, Future Enhancement, Conclusion, References.
