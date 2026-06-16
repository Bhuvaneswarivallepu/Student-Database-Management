CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Address VARCHAR(200),
    Attendance DECIMAL(5,2),
    CGPA DECIMAL(3,2)
);

INSERT INTO Students VALUES
(101,'Swetha','Female','EEE','Vijayawada',92.5,8.7),
(102,'Rahul','Male','CSE','Hyderabad',88.0,8.2),
(103,'Priya','Female','ECE','Guntur',95.0,9.1);

-- View all students
SELECT * FROM Students;

-- Students with attendance above 90%
SELECT * FROM Students
WHERE Attendance > 90;

-- Update student CGPA
UPDATE Students
SET CGPA = 8.9
WHERE StudentID = 101;

-- Delete a student record
DELETE FROM Students
WHERE StudentID = 103;

-- Stored Procedure
CREATE PROCEDURE GetStudentDetails
AS
SELECT * FROM Students;