/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Contraints testing 
Author       : Karol Jose
Date         : 03-12-2026
--------------------------------------------------
*/
USE college_db;

-- 1. Insert Two Department Records
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

SELECT * FROM department;


-- 2. Insert a Valid Student
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

SELECT * FROM student;


-- 3. Experiment 1 - Duplicate Primary Key
INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'John', 'john@gmail.com', 22, '2026-06-05', 1);

SELECT * FROM student;


-- 4. Experiment 2 - NULL in NOT NULL Column
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'test@gmail.com', 22, '2026-06-05', 1);

SELECT * FROM student;


-- 5. Experiment 3 - Duplicate Email
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'arun@gmail.com', 22, '2026-06-05', 1);

SELECT * FROM student;


-- 6. Experiment 4 - CHECK Constraint Violation
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Sam', 'sam@gmail.com', 15, '2026-06-05', 1);

SELECT * FROM student;


-- 7. Experiment 5 - FOREIGN KEY Violation
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('David', 'david@gmail.com', 22, '2026-06-05', 99);

SELECT * FROM student;


-- 8. Experiment 6 - DEFAULT Constraint
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Kevin', 'kevin@gmail.com', 23, '2026-06-06', 1);

SELECT * FROM student;


-- 9. Display All Tables and Records
SHOW TABLES;

SELECT * FROM department;

SELECT * FROM student;

SELECT * FROM course;
