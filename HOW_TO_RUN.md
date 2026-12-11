# How to Run the DBMS Practicals

Quick guide for the lab: what to open, what to paste, what to do if something fails.

---

## 1. What you need

| Software | For | Check |
|---|---|---|
| MySQL (Workbench or Command Line Client) | PR1–PR7, PR9 | `mysql --version` |
| MongoDB shell (mongosh or mongo) | PR8 | `mongosh --version` |
| Python | PR9 | `python --version` |

Copy the `dbms` folder from the pendrive (or download it from GitHub) to the Desktop.

---

## 2. MySQL practicals (PR1–PR7)

### Option A – MySQL Workbench (easiest)
1. Open MySQL Workbench and click the saved connection on the home screen.
2. File → Open SQL Script → choose the file, **or** open a new query tab and paste the **whole file**.
3. Press **⚡ (Execute All)**.
4. All outputs appear as tabs at the bottom.

### Option B – MySQL Command Line Client
1. Open it and enter the password.
2. Paste the **whole file** (right-click to paste) and press Enter.
   Or run the file directly:
   ```sql
   SOURCE C:/Users/<your-name>/Desktop/dbms/codes/pr2_ddl_dml_bank.sql;
   ```
   (Use `/` not `\` in the path.)

### Rules while pasting
- Paste the **full file**, top to bottom. Do not skip lines.
- In PR4–PR7, the `DELIMITER //` and `DELIMITER ;` lines **must** be copied.
  Why: a procedure has `;` inside it, so the delimiter is changed for a while, otherwise MySQL stops at the first `;`.
- Each file starts with `DROP DATABASE … CREATE DATABASE`, so you can re-run it any number of times without "already exists" errors.

### What to show in each practical

| PR | File | What to show |
|---|---|---|
| 1 | `pr1_er_model_fyn_tracker.sql` | `SHOW TABLES;` and `DESC project;` (keys and foreign keys) |
| 2 | `pr2_ddl_dml_bank.sql` | Output of Q1–Q17 in order |
| 3 | `pr3_joins_subquery_view.sql` | Left vs right join outputs (NULL rows show the difference) |
| 4 | `pr4_plsql_control_exception.sql` | Messages from `CALL`, e.g. `CALL withdraw(101, 50000);` shows the exception |
| 5 | `pr5_stored_procedure_function.sql` | `SELECT * FROM result;` |
| 6 | `pr6_cursors.sql` | Tables before/after, e.g. `emp` and `increment_salary` |
| 7 | `pr7_trigger_library_audit.sql` | Run an UPDATE/DELETE, then `SELECT * FROM library_audit;` |

To test other inputs in PR4–PR6, just change the values in the `CALL` line, e.g. `CALL check_attendance(2);`

---

## 3. MongoDB practical (PR8)

1. Open cmd and type `mongosh` (or `mongo` for the old shell), then press Enter. Usually no password is needed.
2. Open `pr8_mongodb_crud.js` and paste **one query at a time**, pressing Enter after each one, so every output shows separately.
   - Paste in cmd with **right-click** or **Ctrl+Shift+V**.
   - A long multi-line query like `insertMany([...])` can be pasted in one go; the shell waits for the closing `])`.
   - Skip the `//` comment lines.
3. Start with `use DYPCOE` → it replies `switched to db DYPCOE`.
4. **Q11 & Q12 (`save()`)**: `save()` works only in the old `mongo` shell. In `mongosh`, if you get `save is not a function`, paste the line written after `// mongosh:` instead (without the `//`).
5. To check any change, run `db.Teachers.find()` again.

---

## 4. Python connectivity (PR9)

Do **not** paste this into MySQL – it is a Python program.

1. Install the connector (once):
   ```bash
   pip install mysql-connector-python
   ```
2. Open `pr9_db_connectivity.py` and change `password="root"` to the lab's MySQL password.
3. Run:
   ```bash
   cd Desktop/dbms/codes
   python pr9_db_connectivity.py
   ```
4. Demo order: **1 Add → 2 Display → 3 Edit → 2 Display → 4 Delete → 2 Display → 5 Exit**.
   Showing Display after each step proves the change happened in the database.

---

## 5. If the MySQL password doesn't work

Try in order:
1. Press **Enter with no password** (many lab PCs have a blank password).
2. Try common ones: `root`, `password`, `admin`, `1234`, `mysql`.
3. Open **MySQL Workbench** – the saved connection may log in without asking.
4. Ask a classmate or the lab assistant (all lab PCs usually have the same password).

**Backup plan:** open **onecompiler.com/mysql** in the browser, paste the code and click Run (no password needed). Remove the `DROP DATABASE`, `CREATE DATABASE` and `USE` lines at the top first. Works for PR1–PR7.

---

## 6. Common errors

| Error | Fix |
|---|---|
| `Access denied for user 'root'` | Wrong password – see section 5 |
| `Failed to open file` (SOURCE) | Wrong path – use the full path with `/` |
| `You have an error … near 'END'` | `DELIMITER` lines were not copied – paste the whole file again |
| `Can't connect to MySQL server` | MySQL service is off – start it from Services → MySQL80 |
| `save is not a function` (MongoDB) | Use the `// mongosh:` line given below it |
| `No module named mysql` (Python) | Run `pip install mysql-connector-python` |

---

## 7. Expected output (screenshots)

Real outputs of each file, so you can match what you see in the lab. Dates and some values may differ slightly.

| PR | Screenshot |
|---|---|
| 1 | [pr1_er_model_fyn_tracker.png](screenshots/pr1_er_model_fyn_tracker.png) |
| 2 | [pr2_ddl_dml_bank.png](screenshots/pr2_ddl_dml_bank.png) |
| 3 | [pr3_joins_subquery_view.png](screenshots/pr3_joins_subquery_view.png) |
| 4 | [pr4_plsql_control_exception.png](screenshots/pr4_plsql_control_exception.png) |
| 5 | [pr5_stored_procedure_function.png](screenshots/pr5_stored_procedure_function.png) |
| 6 | [pr6_cursors.png](screenshots/pr6_cursors.png) |
| 7 | [pr7_trigger_library_audit.png](screenshots/pr7_trigger_library_audit.png) |
| 9 | [pr9_db_connectivity.png](screenshots/pr9_db_connectivity.png) |

(No screenshot for PR8 – MongoDB output depends on the shell version.)
