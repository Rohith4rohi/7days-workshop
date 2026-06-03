use collegedb;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    student_id INT,
    dept_name VARCHAR(50),
    hod_name VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

INSERT INTO Department
(dept_id, student_id, dept_name, hod_name)
VALUES
(1, 101, 'ISE', 'Dr. Manjunath'),
(2, 102, 'CSE', 'Dr. Ramesh'),
(3, 103, 'ECE', 'Dr. Kavitha'),
(4, 104, 'ISE', 'Dr. Manjunath'),
(5, 105, 'ME', 'Dr. Prakash'),
(6, 106, 'CSE', 'Dr. Ramesh'),
(7, 107, 'ECE', 'Dr. Kavitha'),
(8, 108, 'ISE', 'Dr. Manjunath');

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_name VARCHAR(50),
    marks DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

INSERT INTO Marks
(mark_id, student_id, subject_name, marks)
VALUES
(1, 101, 'DBMS', 88.50),
(2, 102, 'Python', 91.00),
(3, 103, 'Digital Electronics', 85.75),
(4, 104, 'Operating Systems', 89.25),
(5, 105, 'Thermodynamics', 78.50),
(6, 106, 'Data Structures', 95.00),
(7, 107, 'Microprocessors', 82.25),
(8, 108, 'Computer Networks', 90.50);

-- INNER JOIN
SELECT s.name, d.dept_name
FROM students s
INNER JOIN departments d
ON s.dept_id = d.dept_id;

-- LEFT JOIN
SELECT s.name, d.dept_name
FROM students s
LEFT JOIN departments d
ON s.dept_id = d.dept_id;

-- RIGHT JOIN
SELECT s.name, d.dept_name
FROM students s
RIGHT JOIN departments d
ON s.dept_id = d.dept_id;

SELECT * FROM students
INNER JOIN departments
ON students.dept_id=departments.dept_id;

SELECT name, dept_name
FROM students
INNER JOIN departments
ON students.dept_id=departments.dept_id;

SELECT *
FROM students
LEFT JOIN departments
ON students.dept_id=departments.dept_id;

SELECT *
FROM students
RIGHT JOIN departments
ON students.dept_id=departments.dept_id;

SELECT s.name,m.marks
FROM students s
INNER JOIN marks m
ON s.student_id=m.student_id;

SELECT s.name,m.marks,d.dept_name
FROM students s
INNER JOIN marks m
ON s.student_id=m.student_id
INNER JOIN departments d
ON s.dept_id=d.dept_id;

SELECT dept_name, COUNT(*)
FROM students s
JOIN departments d
ON s.dept_id=d.dept_id
GROUP BY dept_name;

SELECT dept_name, AVG(marks)
FROM students s
JOIN departments d
ON s.dept_id=d.dept_id
JOIN marks m
ON s.student_id=m.student_id
GROUP BY dept_name;

SELECT name, marks
FROM students s
JOIN marks m
ON s.student_id=m.student_id
WHERE marks > 80;

SELECT name, dept_name
FROM students s
JOIN departments d
ON s.dept_id=d.dept_id
WHERE dept_name='ISE';

SELECT COUNT(*) FROM students s JOIN marks m ON s.student_id=m.student_id;

SELECT MAX(marks) FROM students s JOIN marks m ON s.student_id=m.student_id;

SELECT MIN(marks) FROM students s JOIN marks m ON s.student_id=m.student_id;

SELECT AVG(marks) FROM students s JOIN marks m ON s.student_id=m.student_id;

SELECT name,marks FROM students s JOIN marks m ON s.student_id=m.student_id ORDER BY marks DESC;

SELECT dept_name,MAX(marks)
FROM students s
JOIN departments d ON s.dept_id=d.dept_id
JOIN marks m ON s.student_id=m.student_id
GROUP BY dept_name;

SELECT dept_name,COUNT(*)
FROM students s
JOIN departments d ON s.dept_id=d.dept_id
GROUP BY dept_name;

SELECT name,dept_name,marks
FROM students s
JOIN departments d ON s.dept_id=d.dept_id
JOIN marks m ON s.student_id=m.student_id;

SELECT *
FROM students s
LEFT JOIN marks m
ON s.student_id=m.student_id;

SELECT *
FROM students s
RIGHT JOIN marks m
ON s.student_id=m.student_id;

SELECT name,marks
FROM students s
JOIN marks m
ON s.student_id=m.student_id
WHERE marks BETWEEN 70 AND 90;

SELECT dept_name,AVG(marks)
FROM students s
JOIN departments d ON s.dept_id=d.dept_id
JOIN marks m ON s.student_id=m.student_id
GROUP BY dept_name;

SELECT name,dept_name
FROM students s
JOIN departments d
ON s.dept_id=d.dept_id;

SELECT name,marks
FROM students s
JOIN marks m
ON s.student_id=m.student_id;

SELECT dept_name,SUM(marks)
FROM students s
JOIN departments d ON s.dept_id=d.dept_id
JOIN marks m ON s.student_id=m.student_id
GROUP BY dept_name;