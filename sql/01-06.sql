-- Create Database
CREATE DATABASE CollegeDB;

-- Use Database
USE CollegeDB;

-- Create Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    marks DECIMAL(5,2)
);

-- Insert Values into Student Table
INSERT INTO Student
(student_id, name, age, gender, department, email, phone, city, marks)
VALUES
(101, 'Rohith', 21, 'Male', 'ISE', 'rohith@gmail.com', '9380687259', 'Mandya', 88.50),
(102, 'Akhil', 22, 'Male', 'CSE', 'akhil@gmail.com', '9876543210', 'Bangalore', 91.00),
(103, 'Sneha', 20, 'Female', 'ECE', 'sneha@gmail.com', '9123456780', 'Mysore', 85.75),
(104, 'Priya', 21, 'Female', 'ISE', 'priya@gmail.com', '9988776655', 'Mandya', 89.25),
(105, 'Kiran', 22, 'Male', 'ME', 'kiran@gmail.com', '9871234567', 'Hassan', 78.50),
(106, 'Ananya', 20, 'Female', 'CSE', 'ananya@gmail.com', '9012345678', 'Bangalore', 95.00),
(107, 'Darshan', 21, 'Male', 'ECE', 'darshan@gmail.com', '8765432109', 'Tumkur', 82.25),
(108, 'Pooja', 22, 'Female', 'ISE', 'pooja@gmail.com', '9988123456', 'Mysore', 90.50);

-- Display Table Data
SELECT * FROM Student;

SELECT name FROM Student;

SELECT * FROM Student WHERE age > 20;

SELECT * FROM Student WHERE marks >= 80;

SELECT * FROM Student WHERE city='Bangalore';

SELECT * FROM Student ORDER BY marks DESC;

SELECT * FROM Student ORDER BY age ASC;

SELECT * FROM Student LIMIT 5;

SELECT COUNT(*) FROM Student;

SELECT MAX(marks) FROM Student;

SELECT MIN(marks) FROM Student;

SELECT AVG(marks) FROM Student;

SELECT SUM(marks) FROM Student;

SELECT DISTINCT city FROM Student;

SELECT * FROM Student WHERE age BETWEEN 18 AND 22;

SELECT * FROM Student WHERE name LIKE 'R%';

SELECT * FROM Student WHERE marks IN (70,80,90);

SELECT * FROM Student WHERE city!='Mysore';

SELECT name, marks FROM Student WHERE marks > 75;

SELECT * FROM Student WHERE age < 21 ORDER BY marks DESC;