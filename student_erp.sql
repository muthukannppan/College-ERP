CREATE DATABASE student_erp;
USE student_erp;
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(50),
    Semester INT,
    Attendance FLOAT,
    CGPA FLOAT
);
CREATE TABLE Faculty (
    FacultyID INT PRIMARY KEY,
    FacultyName VARCHAR(50),
    Department VARCHAR(50),
    Subject VARCHAR(50),
    Experience INT
);
CREATE TABLE Exam (
    ExamID INT PRIMARY KEY,
    StudentID INT,
    Subject VARCHAR(50),
    Marks INT,
    ExamDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);
INSERT INTO Student VALUES
(1,'Rahul','MCA',2,85,8.5),
(2,'Priya','MCA',2,90,9.1),
(3,'Amit','MCA',2,78,7.8),
(4,'Sneha','MCA',2,88,8.9),
(5,'Arjun','MCA',2,82,8.2),
(6,'Kiran','MCA',2,75,7.5),
(7,'Pooja','MCA',2,92,9.3),
(8,'Rohit','MCA',2,80,8.0),
(9,'Anjali','MCA',2,87,8.8),
(10,'Vikram','MCA',2,84,8.4);
INSERT INTO Faculty VALUES
(101,'Dr. Sharma','MCA','Python',10),
(102,'Dr. Rao','MCA','Database Systems',8),
(103,'Ms. Priya','MCA','Web Technologies',5),
(104,'Mr. Kumar','MCA','Software Engineering',7),
(105,'Dr. Mehta','MCA','Data Analytics',12),
(106,'Ms. Kavya','MCA','Java',4),
(107,'Mr. Ramesh','MCA','C Programming',9),
(108,'Dr. Anil','MCA','Machine Learning',11),
(109,'Ms. Divya','MCA','Cloud Computing',6),
(110,'Mr. Suresh','MCA','Computer Networks',8),
(111,'Dr. Rekha','MCA','Data Structures',13),
(112,'Ms. Nisha','MCA','Operating Systems',5),
(113,'Mr. Harish','MCA','Cyber Security',7),
(114,'Dr. Ashok','MCA','Artificial Intelligence',14),
(115,'Ms. Deepa','MCA','Mobile Computing',6);
INSERT INTO Exam VALUES
(1,1,'Python',85,'2026-05-10'),
(2,2,'Python',92,'2026-05-10'),
(3,3,'Python',78,'2026-05-10'),
(4,4,'Python',88,'2026-05-10'),
(5,5,'Python',82,'2026-05-10'),
(6,6,'Python',75,'2026-05-10'),
(7,7,'Python',95,'2026-05-10'),
(8,8,'Python',80,'2026-05-10'),
(9,9,'Python',87,'2026-05-10'),
(10,10,'Python',84,'2026-05-10'),
(11,1,'Database',81,'2026-05-15'),
(12,2,'Database',89,'2026-05-15'),
(13,3,'Database',76,'2026-05-15'),
(14,4,'Database',90,'2026-05-15'),
(15,5,'Database',83,'2026-05-15');