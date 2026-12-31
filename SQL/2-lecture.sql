CREATE database ds;
use ds;

DROP table St;

CREATE TABLE Student(
id int auto_increment primary key,
name varchar(50) not null,
email varchar(100)unique,
age int check(age >=18),
city varchar(20)default'surat'
);
USE ds;

DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(20) DEFAULT 'surat'
);

INSERT INTO Student (name, email, age) VALUES 
    ('Rahul Patel', 'rahul.patel@example.com', 21),
    ('Priya Sharma', 'priya.sharma@example.com', 19),
    ('Amit Verma', 'amit.verma@example.com', 22),
    ('Neha Desai', 'neha.desai@example.com', 20),
    ('Karan Joshi', 'karan.joshi@example.com', 23),
    ('Pooja Mehta', 'pooja.mehta@example.com', 18),
    ('Vijay Nair', 'vijay.nair@example.com', 22),
    ('Anjali Shah', 'anjali.shah@example.com', 21),
    ('Rohan Gupta', 'rohan.gupta@example.com', 20),
    ('Sneha Trivedi', 'sneha.trivedi@example.com', 22);

SELECT * FROM Student;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

CREATE TABLE Students1 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course_id INT,
    FOREIGN KEY (course_id)
    REFERENCES Courses(course_id)
);

-- 1. Insert into the parent table (Courses) first
INSERT INTO Courses (course_id, course_name) VALUES
    (101, 'Data Science'),
    (102, 'Database Management'),
    (103, 'Python Programming'),
    (104, 'Web Development');

-- 2. Insert into the child table (Students1) using matching course_id values
INSERT INTO Students1 (student_id, student_name, course_id) VALUES
    (1, 'Rahul Patel', 101),
    (2, 'Priya Sharma', 102),
    (3, 'Amit Verma', 101),
    (4, 'Neha Desai', 103),
    (5, 'Karan Joshi', 104);

-- Verify both tables
SELECT * FROM Courses;
SELECT * FROM Students1;









