
/*
--------------------------------------------------
Course       : MySQL Practical
Topic        : Managing and Querying College Database
Database     : college_db
Purpose      : To practise INSERT, UPDATE, DELETE,
               ALTER and SELECT operations.
Author       : Karol Jose
Date         : 03-12-2026               
--------------------------------------------------
*/

USE college_db;



/* 1. Insert additional departments */

INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

/* Display department records */

SELECT * FROM department;


/* 2. Insert additional students */

SELECT department_id, department_name
FROM department;

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

/* Display student records */

SELECT * FROM student;


/* 3. Insert courses */

INSERT INTO course
(course_name, course_code, duration, fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

/* Display course records */

SELECT * FROM course;





/* EXERCISE 1: Update Arun Kumar's department_id to 2 */

UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

/* Display updated student record */

SELECT * FROM student
WHERE student_name = 'Arun Kumar';


/* EXERCISE 2: Increase the fee of all courses by 10% */

UPDATE course
SET fee = fee * 1.10;

/* Display updated course fees */

SELECT * FROM course;


/* EXERCISE 3: Delete Amit Singh */

DELETE FROM student
WHERE student_name = 'Amit Singh';

/* Check whether Amit Singh was deleted */

SELECT * FROM student
WHERE student_name = 'Amit Singh';


/* EXERCISE 4: Try to delete the Science department */

DELETE FROM department
WHERE department_id = 3;

/* Check students belonging to department_id 3 */

SELECT * FROM student
WHERE department_id = 3;




/* EXERCISE 5: Add phone_number column */

ALTER TABLE student
ADD phone_number VARCHAR(15);

/* Display student table structure */

DESCRIBE student;


/* EXERCISE 6: Modify student_name to VARCHAR(100) */

ALTER TABLE student
MODIFY student_name VARCHAR(100);

/* Display student table structure */

DESCRIBE student;


/* EXERCISE 7: Remove building column */

ALTER TABLE department
DROP COLUMN building;

/* Display department table structure */

DESCRIBE department;




/* EXERCISE 8: Find students older than 20 in department 1 */

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


/* EXERCISE 9: Find students whose email ends with @gmail.com */

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


/* EXERCISE 10: Display students by newest admission date */

SELECT *
FROM student
ORDER BY admission_date DESC;


/* EXERCISE 11: Find the total number of students */

SELECT COUNT(*) AS total_students
FROM student;

/* Find the average age of students */

SELECT AVG(age) AS average_age
FROM student;


/* EXERCISE 12: Find the number of students in each department */

SELECT
    department_id,
    COUNT(*) AS total_students
FROM student
GROUP BY department_id;


/* EXERCISE 13: Display student and department details */

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


/* Display all tables */

SHOW TABLES;

/* Display department records */

SELECT * FROM department;

/* Display student records */

SELECT * FROM student;

/* Display course records */

SELECT * FROM course;
