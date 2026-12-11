# How to Run the DBMS Practicals – Step by Step

Follow the steps exactly. No coding knowledge needed – you only **copy, paste and click**.

---

## 0. Get the code (do this first)

**From GitHub**
1. Open Chrome → go to **https://github.com/dypcoe-aids-labs/dbms**
2. Click the **`codes`** folder.
3. Click the file you need (e.g. `pr2_ddl_dml_bank.sql`).
4. On the right side above the code, click the **Copy raw file** icon (two overlapping squares). The whole file is now copied.

**From the pendrive**
1. Open the `dbms` folder → `codes` folder.
2. Right-click the file → **Open with** → **Notepad**.
3. Press **Ctrl + A** (select all), then **Ctrl + C** (copy).

| PR | File to copy | Where to paste |
|---|---|---|
| 1 | `pr1_er_model_fyn_tracker.sql` | MySQL |
| 2 | `pr2_ddl_dml_bank.sql` | MySQL |
| 3 | `pr3_joins_subquery_view.sql` | MySQL |
| 4 | `pr4_plsql_control_exception.sql` | MySQL |
| 5 | `pr5_stored_procedure_function.sql` | MySQL |
| 6 | `pr6_cursors.sql` | MySQL |
| 7 | `pr7_trigger_library_audit.sql` | MySQL |
| 8 | `pr8_mongodb_crud.js` | MongoDB |
| 9 | `pr9_db_connectivity.py` | Python (cmd) |

---

## 1. MySQL practicals (PR1–PR7) – using MySQL Workbench

1. Press the **Windows key**, type **`workbench`**, click **MySQL Workbench**.
2. On the home screen, under **MySQL Connections**, click the grey box (usually **Local instance MySQL80**).
3. If it asks for a password, type it and click **OK** (password problems → section 6).
4. A blank white area opens called **Query 1**. Click inside it.
   - If it's not there: top menu **File → New Query Tab** (or press **Ctrl + T**).
5. Press **Ctrl + V** to paste the **whole file**.
6. Run everything: click the **first lightning bolt ⚡ icon** in the small toolbar just above the code, **or** press **Ctrl + Shift + Enter**.
   - The ⚡ with a cursor/I-beam runs only one line – don't use that one.
7. Results appear at the bottom in the **Result Grid**. When there are many outputs, they come as tabs **Result 1, Result 2, Result 3…** – click each tab to see each query's output.
8. The **Output** panel at the very bottom shows a ✅ green tick for every successful line and a ❌ red cross if a line failed.
9. For the next practical: press **Ctrl + A** in the query area, press **Delete**, paste the next file, run again.

> Why paste the whole file: each file creates its own database first, so it runs cleanly even if you run it again.
> In PR4–PR7 make sure the `DELIMITER //` and `DELIMITER ;` lines are included – copying the whole file does this automatically.

---

## 2. MySQL practicals – using the black MySQL Command Line Client (if Workbench is not there)

1. Press the **Windows key**, type **`mysql`**, click **MySQL 8.0 Command Line Client**.
2. A black window asks `Enter password:` → type the password and press **Enter** (nothing shows while typing – that's normal).
3. You see `mysql>` → **right-click** inside the window to paste the whole file (Ctrl + V may not work here).
4. Press **Enter**. All outputs print one after another. Scroll up to see them.
5. Type `exit` and press Enter when done.

---

## 3. What to show the examiner

| PR | What to show / type after running |
|---|---|
| 1 | `SHOW TABLES;` and `DESC project;` (keys and foreign keys) |
| 2 | Output of Q1–Q17 in order |
| 3 | Left vs right join outputs (NULL rows show the difference) |
| 4 | `CALL withdraw(101, 50000);` → shows the exception message |
| 5 | `SELECT * FROM result;` |
| 6 | `SELECT * FROM emp;` and `SELECT * FROM increment_salary;` |
| 7 | `UPDATE library SET copies = 7 WHERE book_id = 3;` then `SELECT * FROM library_audit;` |

To run just one line in Workbench: type it on a new line, keep the cursor on it, press **Ctrl + Enter**.

---

## 4. MongoDB practical (PR8)

### Option A – MongoDB Compass (app with buttons)
1. Press the **Windows key**, type **`compass`**, open **MongoDB Compass**.
2. Click the green **Connect** button (the address `mongodb://localhost:27017` is already filled).
3. Open the shell: click **`>_`** next to the connection name in the left sidebar, or **`>_ Open MongoDB shell`** at the top right (older versions: click **`>_MONGOSH`** at the bottom of the window).
4. Go to step 1 of "Pasting the queries" below.

### Option B – Command prompt
1. Press the **Windows key**, type **`cmd`**, press **Enter**.
2. Type `mongosh` and press **Enter** (old labs: type `mongo`).
3. When you see `test>` it's ready.

### Pasting the queries
1. Open `pr8_mongodb_crud.js` in Notepad.
2. Copy **one query at a time** (skip lines starting with `//`), paste it, press **Enter**.
   - In cmd: paste with **right-click** or **Ctrl + Shift + V**.
   - In Compass: Ctrl + V works.
3. First query: `use DYPCOE` → reply `switched to db DYPCOE`.
4. Long queries like `insertMany([ ... ])` can be pasted in one go – it runs after the closing `])`.
5. **Q11 & Q12 (`save()`)**: if you see `save is not a function`, copy the line after `// mongosh:` (without `//`) and run that instead.
6. To check any change, run `db.Teachers.find()`.

---

## 5. Python connectivity (PR9)

This is **not** pasted into MySQL – it runs in cmd.

1. Copy the `dbms` folder to the **Desktop**.
2. Open the file in Notepad, find `password="root"` (line 11), change `root` to the lab's MySQL password, press **Ctrl + S**.
3. Press the **Windows key**, type **`cmd`**, press **Enter**.
4. Type these one by one, pressing Enter after each:
   ```
   pip install mysql-connector-python
   cd Desktop\dbms\codes
   python pr9_db_connectivity.py
   ```
5. A menu appears. Type the number and press Enter. Demo order:
   **1** (Add) → **2** (Display) → **3** (Edit) → **2** → **4** (Delete) → **2** → **5** (Exit).

---

## 6. If the MySQL password doesn't work

Try in order:
1. Press **Enter with no password** (many lab PCs have a blank password).
2. Try common ones: `root`, `password`, `admin`, `1234`, `mysql`.
3. Open **MySQL Workbench** – the saved connection may log in without asking.
4. Ask a classmate or the lab assistant (all lab PCs usually have the same password).

**Backup plan:** open **onecompiler.com/mysql** in the browser, paste the code and click Run (no password needed). Remove the `DROP DATABASE`, `CREATE DATABASE` and `USE` lines at the top first. Works for PR1–PR7.

---

## 7. Common errors

| Error | Fix |
|---|---|
| `Access denied for user 'root'` | Wrong password – see section 6 |
| `Failed to open file` (SOURCE) | Wrong path – use the full path with `/` |
| `You have an error … near 'END'` | `DELIMITER` lines were not copied – paste the whole file again |
| `Can't connect to MySQL server` | MySQL service is off – start it from Services → MySQL80 |
| `save is not a function` (MongoDB) | Use the `// mongosh:` line given below it |
| `No module named mysql` (Python) | Run `pip install mysql-connector-python` |

---

## 8. Expected output (screenshots)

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
