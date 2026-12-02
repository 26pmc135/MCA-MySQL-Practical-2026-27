/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Contraints testing 
Author       : Karol Jose
Author       : Karol Jose
Date         : 02-12-2026
--------------------------------------------------
*/
INSERT INTO department 
(department_name, building) 
VALUES 
('Computer Applications', 'Block A'), 
('Commerce', 'Block B'); 
 
SELECT * FROM department; 

INSERT INTO student 
(student_name, email, age, admission_date, department_id) 
VALUES 
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1); 
 
SELECT * FROM student;