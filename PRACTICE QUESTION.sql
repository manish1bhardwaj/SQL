CREATE DATABASE IF NOT EXISTS enterprice;
USE enterprice;

CREATE TABLE employee(
customer_id INT PRIMARY KEY,
customer VARCHAR(50),
mode VARCHAR(50),
city VARCHAR(50)
);

INSERT INTO employee
(customer_id,customer,mode,city)
VALUES
(101,"ANUBHAV","Netbanking","Delhi"),
(102,"ABHISHEK","Credit Card","Gurugram"),
(103,"MANISH","Credit Card","Rewari"),
(104,"SHODI","Netbanking","Mathura"),
(105,"BIDHE","Credit Card","Bhiwadi"),
(106,"JETHALAL","Debit Card","Surat"),
(107,"TARAK","Debit Card","Chandigarh"),
(108,"RAVI","Netbanking","Rishikesh"),
(109,"SHYAM","Netbanking","Bhopal"),
(110,"RAM","Debit Card","Aligarh");

SELECT * FROM employee;
SELECT mode,COUNT(customer) FROM employee GROUP BY mode;