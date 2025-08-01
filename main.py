import sqlite3 as sq
import datetime as dt
from pkgutil import get_data
from symtable import Class
import protobase_client as pc



class Teacher:
    def __init__(self, name, subject, deadline, description):
        self.name = name
        self.subject = subject
        self.deadline = deadline
        self.description = description

    def insert(self):
        with sq.connect("Class.db") as conn:
            cursor = conn.cursor()
            cursor.execute("""
                INSERT INTO Assignment (name, subject, deadline, description)
                VALUES (?, ?, ?, ?)
            """, (self.name, self.subject, self.deadline, self.description))
            conn.commit()


class Student:

    with sq.connect("Class.db") as conn:
        cursor = conn.cursor()
        date=dt.date.today().strftime("%Y-%m-%d")

        def stud_insert(self):
            with sq.connect("Class.db") as conn:
                cursor = conn.cursor()
                cursor.execute("""
                               INSERT INTO Submissions(student_name, date)
                               VALUES (?, ?)(name,date)""")
        def get_data(self):
            with sq.connect("class.db") as conn:
                cursor= conn.cursor()
                cursor.execute("SELECT * FROM Assignment")
                return cursor.fetchall()
stu=Student()
print(stu.get_data())

