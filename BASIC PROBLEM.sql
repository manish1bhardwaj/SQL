CREATE DATABASE XYZ;
USE xyz;
CREATE TABLE employeeinfo(
id INT PRIMARY KEY,
name VARCHAR(50),
salary INT UNSIGNED DEFAULT 35000
);

INSERT INTO employeeinfo
(id,name,salary)
VALUES
(1,"ADAM",25000),
(2,"BOB",30000),
(3,"CASEY",40000),
(4,"RAM",default);

DROP TABLE employeeinfo;

SELECT * FROM employeeinfo;