CREATE DATABASE  datascience;

USE datascience;
CREATE TABLE students(
     id INT PRIMARY KEY,
     name varchar(50),
     age INT,
     course varchar(30)
);

INSERT INTO students(id,name,age,course)VALUES
(1,'Priya',21,'python'),
(2,'Rahul',23,'java'),
(3,'Amit',22,'sql'),
(4,'Amit',22,'sql');

SELECT * FROM students;
USE datascience;
drop table students;

drop database datascience;

create database datascience;

use datascience;

create table students(
	id INT auto_increment PRIMARY KEY,
	name varchar(50),
	gender char(1),
	age INT,
	fees DECIMAL(10,2),
	joining_date DATE,
	is_active BOOLEAN
	);
INSERT INTO students (id, name, gender, age, fees, joining_date, is_active) VALUES 
(2, 'Priya', 'F', 19, 20000.50, '2026-02-21', TRUE),
(3, 'Amit', 'M', 22, 22500.00, '2026-03-15', TRUE),
(4, 'Neha', 'F', 20, 18000.75, '2026-04-10', TRUE),
(5, 'Vijay', 'M', 23, 27000.00, '2026-05-05', FALSE),
(6, 'Kajal', 'F', 21, 21000.25, '2026-06-18', TRUE),
(7, 'Karan', 'M', 20, 19500.50, '2026-07-01', TRUE),
(8, 'Pooja', 'F', 22, 24000.00, '2026-07-22', FALSE),
(9, 'Rohan', 'M', 24, 30000.00, '2026-08-14', TRUE),
(10, 'Anjali', 'F', 19, 17500.50, '2026-09-09', TRUE),
(11, 'Suresh', 'M', 25, 28500.75, '2026-10-03', FALSE),
(12, 'Sneha', 'F', 21, 23000.00, '2026-10-25', TRUE),
(13, 'Vikram', 'M', 22, 26000.50, '2026-11-11', TRUE),
(14, 'Divya', 'F', 20, 20500.00, '2026-11-30', TRUE),
(15, 'Manish', 'M', 23, 24500.25, '2026-12-15', FALSE);

select * from students;

select name,fees,fees + 1000 AS total_fees from students;

delete from students where id=2;
select * from students where age between 20 and 22;

select * from students where age IN (20 , 22);

select * from students where name LIKE 'K%';
select * from students where name is null;

