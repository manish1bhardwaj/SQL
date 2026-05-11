CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE students(
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(30)
);

INSERT INTO students 
(rollno,name,marks,grade,city)
VALUES
(101,"ANIL",78,"C","PUNE"),
(102,"BHUMIKA",93,"A","MUMBAI"),
(103,"CHETAN",85,"B","MUMBAI"),
(104,"DHRUV",96,"A","DELHI"),
(105,"EMANUEL",12,"F","DELHI"),
(106,"FARAH",82,"B","DELHI");

SELECT * FROM students;
SELECT city FROM students;
SELECT DISTINCT city FROM students;

SELECT * FROM students WHERE marks>80;
SELECT * FROM students WHERE city = "MUMBAI";

SELECT * FROM students WHERE city = "DELHI" AND marks>=85;
SELECT * FROM students WHERE city = "DELHI" OR marks>=90;

SELECT * FROM students WHERE marks+10 >100;

SELECT * FROM students WHERE marks BETWEEN 80 AND 90;
SELECT * FROM students WHERE city IN ("PUNE" ,"MUMBAI");
SELECT * FROM students WHERE city NOT IN ("PUNE" ,"MUMBAI");
SELECT * FROM students LIMIT 3;

SELECT * FROM students ORDER BY city ASC;
SELECT * FROM students ORDER BY city DESC;

SELECT MAX(marks) FROM students;
SELECT MIN(marks) FROM students;
SELECT AVG(marks) FROM students;
SELECT SUM(marks) FROM students;
SELECT COUNT(name) FROM students;

SELECT city FROM students GROUP BY city;
SELECT city,COUNT(rollno) FROM students GROUP BY city;
SELECT city,AVG(marks) FROM students GROUP BY city ORDER BY city ASC;

SELECT city,COUNT(rollno) FROM students GROUP BY city HAVING MAX(marks)>90;
SELECT city
FROM students
WHERE grade = "A"
GROUP BY city
HAVING MAX(marks)>=90
ORDER BY city ASC;

SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;

UPDATE students SET city = "GURUGRAM" WHERE city = "MUMBAI";
UPDATE students SET marks = 82 WHERE rollno = 105; 
UPDATE students SET marks = marks+1;
UPDATE students SET grade = "B" WHERE marks BETWEEN 80 AND 90;
SELECT * FROM students ;

DELETE FROM students WHERE city = "PUNE";
DELETE FROM students WHERE rollno = 106;

ALTER TABLE students ADD COLUMN age INT;
ALTER TABLE students DROP COLUMN age;

ALTER TABLE students CHANGE COLUMN rollno id INT;

ALTER TABLE students CHANGE COLUMN name full_name VARCHAR(50);
DELETE FROM students WHERE marks<85;
ALTER TABLE students DROP COLUMN grade;
