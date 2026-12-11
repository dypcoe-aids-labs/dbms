# PR9 - MySQL database connectivity with Python (front end)
# Database navigation operations: add, display, edit, delete
# Install: pip install mysql-connector-python
# Change user/password below to your MySQL login.

import mysql.connector

con = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root"
)
cur = con.cursor()

cur.execute("CREATE DATABASE IF NOT EXISTS college")
cur.execute("USE college")
cur.execute("CREATE TABLE IF NOT EXISTS student (roll INT PRIMARY KEY, name VARCHAR(30), branch VARCHAR(20))")


def add():
    roll = int(input("Roll no: "))
    name = input("Name: ")
    branch = input("Branch: ")
    cur.execute("INSERT INTO student VALUES (%s, %s, %s)", (roll, name, branch))
    con.commit()
    print(cur.rowcount, "record inserted")


def display():
    cur.execute("SELECT * FROM student")
    rows = cur.fetchall()
    if len(rows) == 0:
        print("No records")
    for row in rows:
        print(row)


def edit():
    roll = int(input("Roll no to edit: "))
    name = input("New name: ")
    branch = input("New branch: ")
    cur.execute("UPDATE student SET name = %s, branch = %s WHERE roll = %s", (name, branch, roll))
    con.commit()
    print(cur.rowcount, "record updated")


def delete():
    roll = int(input("Roll no to delete: "))
    cur.execute("DELETE FROM student WHERE roll = %s", (roll,))
    con.commit()
    print(cur.rowcount, "record deleted")


while True:
    print("\n1. Add  2. Display  3. Edit  4. Delete  5. Exit")
    ch = input("Enter choice: ")
    if ch == "1":
        add()
    elif ch == "2":
        display()
    elif ch == "3":
        edit()
    elif ch == "4":
        delete()
    elif ch == "5":
        break
    else:
        print("Invalid choice")

cur.close()
con.close()
print("Connection closed")
