-- Create a database named TrainingDB.
 create database TrainingDB;
 
 -- Select the TrainingDB database.
 use TrainingDB;
 
 -- Create a table named Employees with employee_id, employee_name, salary and city.
 Create table Employees(
 employee_id int auto_increment primary key, 
 employee_name varchar(50),
 salary int,
 city varchar(20)
 );

-- Add a department column to the Employees table.

alter table Employees
add department varchar(50);

-- Modify the salary column to DECIMAL(10,2).

alter table Employees modify salary decimal(10,2);

-- ename the city column to employee_city.

alter table Employees rename column city to employee_city;

-- Rename the Employees table to Staff.

rename table Employees to staff;

insert into staff(employee_name,salary,employee_city,department)
values
('priya',30000.32,'surat','IT'),
('rahul',31000,'mumbai','sales'),
('riya',25000,'surat','hr');

select * from staff;

-- Delete all records from Staff using TRUNCATE.

 TRUNCATE TABLE staff;
 
 select * from staff;
 
 -- Drop the Staff table.
 
 drop table staff;

 -- Reset checklist 

USE TrainingDB;
TRUNCATE TABLE staff;

SELECT * FROM staff;




 
 