CREATE DATABASE COMPANY;
USE COMPANY;

CREATE TABLE employee(
id INT PRIMARY KEY,
name VARCHAR(50),
manager_id INT
);

INSERT INTO employee
(id,name,manager_id)
VALUES
(101,"ADAM",103),
(102,"BOB",104),
(103,"CASEY",NULL),
(104,"DONALD",103);

SELECT *FROM employee;

SELECT * 
FROM employee AS a
JOIN employee AS b
ON a.id = b.manager_id;

SELECT a.name,b.name
FROM employee AS a
JOIN employee AS b
ON a.id = b.manager_id;

SELECT a.name AS manager_name,b.name
FROM employee AS a
JOIN employee AS b
ON a.id = b.manager_id;

SELECT name FROM employee
UNION 
SELECT name FROM employee;

SELECT name FROM employee
UNION ALL
SELECT name FROM employee;