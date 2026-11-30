from flask import Flask, render_template, request, redirect
import mysql.connector

app = Flask(__name__)

# Database connection
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Tiger",   # change if your password is different
    database="student_erp"
)

print("Database Connected Successfully!")

# Home page
@app.route('/')
def home():
    return render_template("index.html")


# Student page (Read)
@app.route('/students')
def students():
    cursor = db.cursor()
    cursor.execute("SELECT * FROM Student")
    data = cursor.fetchall()
    cursor.close()
    return render_template("student.html", students=data)


# Action: Add New Student (Create)
@app.route('/add-student', methods=['POST'])
def add_student():
    # 1. Capture form values from the HTML inputs
    student_id = request.form.get('student_id')  # We need to accept ID since it isn't AUTO_INCREMENT in your SQL script
    name = request.form.get('name')
    dept = request.form.get('dept')
    semester = request.form.get('semester')
    attendance = request.form.get('attendance')
    cgpa = request.form.get('cgpa')
    
    # 2. Insert into the database using your EXACT table columns from the screenshot
    cursor = db.cursor()
    query = """
        INSERT INTO Student (StudentID, StudentName, Department, Semester, Attendance, CGPA) 
        VALUES (%s, %s, %s, %s, %s, %s)
    """
    values = (student_id, name, dept, semester, attendance, cgpa)
    
    cursor.execute(query, values)
    db.commit()  
    cursor.close()
    
    return redirect('/students')


# Action: Delete Student Record (Delete)
@app.route('/delete-student/<int:student_id>', methods=['GET', 'POST'])
def delete_student(student_id):
    cursor = db.cursor()
    # Using 'StudentID' to match your primary key name
    cursor.execute("DELETE FROM Student WHERE StudentID = %s", (student_id,))
    db.commit()  
    cursor.close()
    
    return redirect('/students')


# Faculty page
@app.route('/faculty')
def faculty():
    cursor = db.cursor()
    cursor.execute("SELECT * FROM Faculty")
    data = cursor.fetchall()
    cursor.close()
    return render_template("faculty.html", faculty=data)


# Exam page
@app.route('/exams')
def exams():
    cursor = db.cursor()
    cursor.execute("SELECT * FROM Exam")
    data = data = cursor.fetchall()
    cursor.close()
    return render_template("exam.html", exams=data)


# Analytics page - Matches your exact column names now!
@app.route('/analytics')
def analytics():
    cursor = db.cursor()

    # 1. Get overall counts
    cursor.execute("SELECT COUNT(*) FROM Student")
    student_count = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM Faculty")
    faculty_count = cursor.fetchone()[0]

    # 2. Fetch every student's name and CGPA individually from your schema columns
    cursor.execute("SELECT StudentName, CGPA FROM Student")
    student_marks_data = cursor.fetchall() 
    
    cursor.close()

    return render_template(
        "analytics.html",
        students_count=student_count,
        faculty_count=faculty_count,
        student_marks=student_marks_data  # Sending this to your analytics HTML
    )


if __name__ == '__main__':
    app.run(debug=True)