CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    age INT,
    city VARCHAR(30),
    hire_date DATE
);

INSERT INTO employees VALUES
(101,'Rohith','IT',50000,21,'Mandya','2024-01-10'),
(102,'Rahul','HR',45000,25,'Bangalore','2023-06-15'),
(103,'Kiran','IT',60000,24,'Mysore','2022-03-12'),
(104,'Sneha','Finance',55000,26,'Mandya','2021-09-20'),
(105,'Anu','IT',70000,23,'Bangalore','2020-11-25'),
(106,'Ravi','HR',40000,28,'Mysore','2023-01-18'),
(107,'Pooja','Finance',65000,27,'Mandya','2022-08-10'),
(108,'Arjun','IT',52000,22,'Bangalore','2024-02-05'),
(109,'Meena','HR',48000,24,'Mysore','2021-05-15'),
(110,'Deepak','Finance',72000,29,'Bangalore','2020-07-30');

SELECT COUNT(*) FROM employees;

SELECT SUM(salary) FROM employees;

SELECT AVG(salary) FROM employees;

SELECT MAX(salary) FROM employees;

SELECT MIN(salary) FROM employees;

SELECT department, COUNT(*)
FROM employees
GROUP BY department;

SELECT department, AVG(salary)
FROM employees
GROUP BY department;

SELECT department, SUM(salary)
FROM employees
GROUP BY department;

SELECT city, COUNT(*)
FROM employees
GROUP BY city;

SELECT city, AVG(salary)
FROM employees
GROUP BY city;

SELECT department, MAX(salary)
FROM employees
GROUP BY department;

SELECT department, MIN(salary)
FROM employees
GROUP BY department;

SELECT * FROM employees
WHERE department IN ('IT','HR');

SELECT * FROM employees
WHERE salary BETWEEN 45000 AND 60000;

SELECT * FROM employees
WHERE name LIKE 'R%';

SELECT * FROM employees
WHERE city LIKE '%ore';

SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

SELECT city, AVG(salary)
FROM employees
GROUP BY city
HAVING AVG(salary) > 50000;

SELECT department, SUM(salary)
FROM employees
GROUP BY department
HAVING SUM(salary) > 100000;

SELECT city, MAX(salary)
FROM employees
GROUP BY city;

SELECT city, MIN(salary)
FROM employees
GROUP BY city;

SELECT COUNT(*) FROM employees
WHERE department='IT';

SELECT AVG(age) FROM employees;

SELECT department, AVG(age)
FROM employees
GROUP BY department;

SELECT city, COUNT(*)
FROM employees
GROUP BY city
HAVING COUNT(*) >= 3;