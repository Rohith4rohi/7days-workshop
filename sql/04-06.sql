SELECT * FROM Employee
WHERE salary >
(SELECT AVG(salary) FROM Employee);


SELECT * FROM Employee
WHERE salary =
(SELECT MAX(salary) FROM Employee);


SELECT * FROM Employee
WHERE salary =
(SELECT MIN(salary) FROM Employee);


SELECT * FROM Employee
WHERE dept_id =
(SELECT dept_id FROM Department
WHERE dept_name='HR');


SELECT * FROM Employee
WHERE salary <
(SELECT AVG(salary) FROM Employee);


SELECT name
FROM Employee
WHERE manager_id =
(SELECT emp_id
FROM Employee
WHERE name='John');


SELECT *
FROM Employee
WHERE salary >
(SELECT MIN(salary) FROM Employee);


SELECT *
FROM Employee
WHERE salary <
(SELECT MAX(salary) FROM Employee);


SELECT *
FROM Employee
WHERE dept_id IN
(SELECT dept_id FROM Department);


SELECT *
FROM Employee
WHERE city =
(SELECT city FROM Employee
WHERE emp_id=101);


SELECT *
FROM Employee
WHERE salary =
(SELECT MAX(salary)
FROM Employee
WHERE dept_id=1);


SELECT *
FROM Employee
WHERE salary =
(SELECT MIN(salary)
FROM Employee
WHERE dept_id=1);


SELECT *
FROM Employee
WHERE emp_id NOT IN
(SELECT manager_id FROM Employee);


SELECT *
FROM Employee
WHERE dept_id =
(SELECT dept_id
FROM Employee
WHERE emp_id=101);


SELECT *
FROM Employee
WHERE hire_date >
(SELECT hire_date
FROM Employee
WHERE emp_id=101);


SELECT *
FROM Employee
WHERE salary >
(
SELECT salary
FROM Employee
WHERE emp_id=101
);


SELECT *
FROM Employee
WHERE salary <
(
SELECT salary
FROM Employee
WHERE emp_id=101
);


SELECT COUNT(*)
FROM Employee
WHERE dept_id=
(
SELECT dept_id
FROM Department
WHERE dept_name='Sales'
);


SELECT *
FROM Employee
WHERE EXISTS
(
SELECT *
FROM Department
WHERE Department.dept_id=
Employee.dept_id
);


SELECT *
FROM Employee
WHERE salary =
(
SELECT MAX(salary)
FROM Employee
WHERE salary <
(
SELECT MAX(salary)
FROM Employee
)
);