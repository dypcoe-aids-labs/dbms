# DBMS Lab – Database Management System Practicals

TY B.Tech AI & DS (Sem V) · Software Laboratory I – Database Management System

## Contents

| File | What it is |
|---|---|
| [PRACTICALS.md](PRACTICALS.md) | Problem statement, theory and conclusion of every practical |
| [HOW_TO_RUN.md](HOW_TO_RUN.md) | Step-by-step guide to run every practical, plus fixes for common errors |
| [codes/](codes) | SQL, MongoDB and Python code for PR1–PR9 |

## Practicals

| PR | Topic | Problem Statement, Theory & Conclusion | Code |
|---|---|---|---|
| 1 | ER Model, Reducing ER into tables, Normalization | [Open](PRACTICALS.md#pr1--conceptual-design-using-er-model-reducing-er-into-tables-normalization) | [pr1_er_model_fyn_tracker.sql](codes/pr1_er_model_fyn_tracker.sql) |
| 2 | SQL DDL & DML (Bank database) | [Open](PRACTICALS.md#pr2--sql-queries-using-insert-select-update-delete-with-operators-functions-and-set-operators) | [pr2_ddl_dml_bank.sql](codes/pr2_ddl_dml_bank.sql) |
| 3 | Joins, Sub-Query and View | [Open](PRACTICALS.md#pr3--sql-queries-using-concepts-like-all-types-of-join-sub-query-and-view) | [pr3_joins_subquery_view.sql](codes/pr3_joins_subquery_view.sql) |
| 4 | PL/SQL – Control structure & Exception handling | [Open](PRACTICALS.md#pr4--a-plsql-block-of-code-use-of-control-structure-and-exception-handling) | [pr4_plsql_control_exception.sql](codes/pr4_plsql_control_exception.sql) |
| 5 | Stored Procedure & Stored Function | [Open](PRACTICALS.md#pr5--named-plsql-block-stored-procedure-and-stored-function) | [pr5_stored_procedure_function.sql](codes/pr5_stored_procedure_function.sql) |
| 6 | Cursors (Implicit, Explicit, FOR loop, Parameterized) | [Open](PRACTICALS.md#pr6--plsql-code-block-using-cursors-implicit-explicit-cursor-for-loop-parameterized-cursor) | [pr6_cursors.sql](codes/pr6_cursors.sql) |
| 7 | Database Trigger | [Open](PRACTICALS.md#pr7--database-trigger-row-level-and-statement-level-before-and-after-triggers) | [pr7_trigger_library_audit.sql](codes/pr7_trigger_library_audit.sql) |
| 8 | MongoDB CRUD, save() & logical operators | [Open](PRACTICALS.md#pr8--mongodb-queries-using-crud-operations-crud-operations-save-method-logical-operators) | [pr8_mongodb_crud.js](codes/pr8_mongodb_crud.js) |
| 9 | Database Connectivity (Python + MySQL) | [Open](PRACTICALS.md#pr9--database-connectivity) | [pr9_db_connectivity.py](codes/pr9_db_connectivity.py) |
| 10 | Mini Project – FYN Client & Project Tracker | [Open](PRACTICALS.md#pr10--mini-project) | Separate project |

> **Note:** Practical numbering follows the college list. Stored Procedure (PR5) and Trigger (PR7) are from the 2023-24 lab manual; the rest follow the 2024-25 manual.

## How to run

Full step-by-step guide: **[HOW_TO_RUN.md](HOW_TO_RUN.md)**

**SQL practicals (PR1–PR7)** – written for MySQL. Each file creates its own database, so just run it:

```bash
mysql -u root -p < codes/pr2_ddl_dml_bank.sql
```

or open the file in MySQL Workbench and run it.
PL/SQL blocks are written as MySQL stored procedures (MySQL has no anonymous blocks); Oracle-only features are noted in comments.

**MongoDB (PR8)**

```bash
mongosh < codes/pr8_mongodb_crud.js
```

`save()` works only in the old `mongo` shell; the `mongosh` replacement is given in a comment below it.

**Connectivity (PR9)**

```bash
pip install mysql-connector-python
python codes/pr9_db_connectivity.py
```

Change `user` / `password` in the file to your MySQL login.
