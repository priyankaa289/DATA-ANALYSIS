CREATE DATABASE CollegeDB;
use CollegeDB;
SELECT DATABASE();

create table students(
id int auto_increment primary key,
name VARCHAR(50),
age INT,
email VARCHAR(100),
city VARCHAR(30)
);
SHOW TABLES;

alter table students
add phone varchar(15);

alter table students
modify name varchar(100);

ALTER TABLE students
RENAME column city to s_city;

ALTER TABLE students
DROP COLUMN phone;

insert into students(name,age,email,s_city)
values('ajay',21,'ajay@gmail.com','surat');

 SELECT * FROM students;
 
 TRUNCATE TABLE students;
 
 rename table students to users;