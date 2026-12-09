CREATE DATABASE school;

USE school;

CREATE TABLE student (
 id INT PRIMARY KEY,
 name VARCHAR(50),
 age INT NOT NULL
);

INSERT INTO student 
VALUES
(101, "RAM", 21),
(102, "SAM", 22)

CREATE TABLE dept (
	id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE teacher2 (
	id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(id)
);

INSERT INTO student VALUES (1, "OMKAR", 21);
INSERT INTO student VALUES (2, "RIDDHI", 26);

SELECT * FROM student;

CREATE DATABASE XYZ;
USE XYZ;

CREATE TABLE employee_info (
	id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT NOT NULL
); 

INSERT INTO employee_info
(id,name,salary)
VALUES
(1, "adam", 25000),
(2, "bob", 30000),
(3, "casey", 40000);

SELECT * FROM employee_info;


USE college;

CREATE TABLE student (
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student (rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "A", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT DISTINCT city FROM student;

SELECT * FROM student WHERE city = "Mumbai";

SELECT * FROM student LIMIT 2;

SELECT * FROM student ORDER BY rollno DESC;

SELECT city, avg(marks)
FROM student
GROUP BY city
ORDER BY avg(marks) ASC;

CREATE TABLE payment (
	customer_id INT PRIMARY KEY,
    customer VARCHAR(50),
    mode VARCHAR(20),
    city VARCHAR(20) NOT NULL
);

INSERT INTO payment
(customer_id, customer, mode, city)
VALUES 
(101, 'Olivia Barrett', 'Netbanking', 'Portland'),
(102, 'Ethan Sinclair', 'Credit Card', 'Miami'),
(103, 'Maya Hernandez', 'Credit Card', 'Seattle'),
(104, 'Liam Donovan', 'Netbanking', 'Denver'),
(105, 'Sophia Nguyen', 'Credit Card', 'New Orleans'),
(106,  'Caleb Foster', 'Debit Card', 'Minneapolis'),
(107, 'Ava Patel', 'Debit Card', 'Phoenix'),
(108, 'Lucas Carter', 'Netbanking', 'Boston'),
(109, 'Isabella Martinez', 'Netbanking', 'Nashville'),
(110, 'Jackson Brooks', 'Credit Card', 'Boston');

SELECT * FROM payment;

SELECT mode, count(customer)
FROM payment
GROUP BY mode;

SELECT city 
FROM payment
WHERE customer_id > 105
GROUP BY city;

SELECT marks FROM student;
 USE college;
 
 
ALTER TABLE student
ADD COLUMN number INT;

SELECT * FROM student;

ALTER TABLE student
DROP COLUMN number;




