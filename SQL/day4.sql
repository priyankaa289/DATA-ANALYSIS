CREATE DATABASE College;

use College;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    course VARCHAR(30),
    city VARCHAR(30),
    fees DECIMAL(10,2)
);

INSERT INTO Students (student_id, student_name, age, course, city, fees)
VALUES
(1, 'Rahul Sharma', 20, 'BCA', 'Surat', 25000.00),
(2, 'Priya Patel', 21, 'BBA', 'Ahmedabad', 30000.00),
(3, 'Amit Shah', 22, 'BCA', 'Vadodara', 27000.00),
(4, 'Neha Desai', 19, 'BCom', 'Surat', 22000.00),
(5, 'Rohan Mehta', 23, 'MCA', 'Mumbai', 45000.00),
(6, 'Sneha Joshi', 20, 'BSc', 'Rajkot', 28000.00),
(7, 'Karan Verma', 21, 'BCA', 'Pune', 26000.00),
(8, 'Pooja Singh', 22, 'MBA', 'Delhi', 50000.00),
(9, 'Vishal Patel', 24, 'MCA', 'Surat', 48000.00),
(10, 'Anjali Shah', 19, 'BBA', 'Ahmedabad', 32000.00),
(11, 'Harsh Gupta', 20, 'BCom', 'Jaipur', 24000.00),
(12, 'Meera Joshi', 21, 'BSc', 'Mumbai', 29000.00),
(13, 'Nikhil Jain', 23, 'MBA', 'Pune', 55000.00),
(14, 'Riya Desai', 20, 'BCA', 'Vadodara', 25000.00),
(15, 'Sahil Khan', 22, 'MCA', 'Delhi', 46000.00),
(16, 'Kavya Patel', 19, 'BCom', 'Surat', 23000.00),
(17, 'Dev Malhotra', 24, 'MBA', 'Ahmedabad', 52000.00),
(18, 'Isha Sharma', 21, 'BSc', 'Rajkot', 27000.00),
(19, 'Manav Shah', 22, 'BBA', 'Mumbai', 31000.00),
(20, 'Tina Verma', 20, 'BCA', 'Pune', 26000.00);

select * from students;

select 
student_name ,student_id
from students;

select * from students where city='surat';

select * from students order by fees desc;

-- E. Display Limited Records

select * from students limit 5;

update students 
set city ='vapi'
where student_id=1;

select * from students;
SET SQL_SAFE_UPDATES = 0;
update students set fees = 18000 where course = 'BCA';
SET SQL_SAFE_UPDATES = 1;
select * from students;

CREATE TABLE Alumni (
    student_id INT auto_increment primary key,
    student_name VARCHAR(50),
    course VARCHAR(30),
    city VARCHAR(30)
);

insert into Alumni(student_id,student_name,course,city)
select
  student_id,
  student_name,
  course,
  city
  from students where course='MCA';
  
select * from Alumni;

select distinct city 
from students;

select distinct course from students;

select distinct course ,city from students;

