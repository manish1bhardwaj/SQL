CREATE DATABASE PRAC;
USE PRAC;
CREATE TABLE city(
id INT PRIMARY KEY,
city VARCHAR(50),
age INT NOT NULL,
CONSTRAINT age_checker CHECK (age>=18) 
);

CREATE TABLE newtab(
age INT CHECK(age>=18)
);

INSERT INTO city 
(id,city,age)
VALUES
(1,"DELHI",20),
(2,"DELHI",18),
(3,"DELHI",18);

INSERT INTO newtab
(age)
VALUES
(18),
(20),
(28);


SELECT *FROM city;
SELECT* FROM newtab;