 SELECT * FROM Student;

SELECT name FROM Student;

SELECT * FROM Student WHERE marks > 80;

SELECT * FROM Student WHERE city='Mysore';

SELECT * FROM Student ORDER BY marks DESC;

SELECT COUNT(*) FROM Student;

SELECT AVG(marks) FROM Student;

SELECT MAX(marks) FROM Student;

SELECT MIN(marks) FROM Student;

SELECT SUM(marks) FROM Student;

SELECT department,COUNT(*)
FROM Student
GROUP BY department;

SELECT department,AVG(marks)
FROM Student
GROUP BY department;

SELECT * FROM Student
WHERE name LIKE 'R%';

SELECT * FROM Student
WHERE marks BETWEEN 70 AND 90;

SELECT DISTINCT city FROM Student;

SELECT * FROM Student
WHERE department IN ('ISE','CSE');

SELECT * FROM Student
WHERE email IS NOT NULL;

SELECT * FROM Student
LIMIT 5;

SELECT * FROM Student
WHERE age=(SELECT MAX(age)
FROM Student);

SELECT * FROM Student
WHERE marks>(SELECT AVG(marks)
FROM Student);

SELECT department,
MAX(marks)
FROM Student
GROUP BY department;

SELECT department,
MIN(marks)
FROM Student
GROUP BY department;

SELECT city,
COUNT(*)
FROM Student
GROUP BY city;

SELECT * FROM Student
WHERE marks=(SELECT MAX(marks)
FROM Student);

SELECT * FROM Student
WHERE marks=(SELECT MIN(marks)
FROM Student);
