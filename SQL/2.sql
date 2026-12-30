CREATE database dataanalytics;
 USE dataanalytics;

create table st(id int auto_increment primary key ,
name varchar(50),
gender char(2),
age int,
fees decimal(10,2),
joining_date date,
is_active boolean);

INSERT INTO st
(name, gender, age, fees, joining_date, is_active)
VALUES
('Rahul', 'M', 21, 25000.50, '2026-12-27', 1),
('Vishal', 'M', 21, 30000.50, '2026-12-27', 1),
('Kishan', 'M', 20, 25000.50, '2026-12-27', 1),
('Hardik', 'M', 19, 30000.50, '2026-12-27', 1),
('Priya', 'F', 22, 28000.00, '2026-12-28', 1),
('Neha', 'F', 20, 26000.00, '2026-12-28', 1),
('Amit', 'M', 23, 32000.00, '2026-12-28', 1),
('Sneha', 'F', 21, 27000.50, '2026-12-29', 1),
('Raj', 'M', 24, 35000.00, '2026-12-29', 1),
('Pooja', 'F', 19, 24000.00, '2026-12-29', 1),
('Jay', 'M', 22, 29000.00, '2026-12-29', 1),
('Anjali', 'F', 23, 31000.00, '2026-12-30', 1),
('Meet', 'M', 20, 25000.00, '2026-12-30', 1),
('Riya', 'F', 21, 28000.00, '2026-12-30', 1),
('Deep', 'M', 22, 33000.00, '2026-12-30', 1);
SELECT * FROM st;

select name from st;

select * from st where age > 20;

select name fees,
       fees + 1000 as total_fees
       from st;

select * from st where age > 20 and fees >20000;

select * from st where age = 20 or age = 21;

select * from st where not age =21;

select * from st where age between 20 and 22;

select * from st where age in (20,21);

select * from st where name like 'K%';
select * from st where name like '%K';
 
select * from st where name is null;


