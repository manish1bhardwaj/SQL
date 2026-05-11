CREATE DATABASE IF NOT EXISTS COLLEGE;
USE COLLEGE;

CREATE TABLE student(
id INT PRIMARY KEY,
name VARCHAR(50)
);

INSERT INTO student
(id,name)
VALUES
(101,"MANISH"),
(102,"ASHISH"),
(103,"ANUBHAV"),
(104,"RAM"),
(105,"KARAN");

CREATE TABLE course(
id INT PRIMARY KEY,
course VARCHAR(50)
);

INSERT INTO course
(id,course)
VALUES
(102,"ENGLISH"),
(103,"MATH"),
(105,"HINDI"),
(106,"COMPUTER"),
(107,"PHYSICS"),
(108,"CHEMISTRY");

SELECT * FROM student;
SELECT * FROM course;

SELECT * FROM student
INNER JOIN course
ON student.id = course.id;

SELECT * FROM student as a
INNER JOIN course as b
ON a.id = b.id;