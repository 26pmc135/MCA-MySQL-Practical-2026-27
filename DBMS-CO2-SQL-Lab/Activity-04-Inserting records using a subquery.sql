/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Inserting records using a subquery 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To create a separate table for scholarship-eligible students. */

CREATE TABLE IF NOT EXISTS scholarship_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(100),
    cgpa DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);

/* Purpose: To insert students with CGPA 8.0 or above into the scholarship table. */

INSERT INTO scholarship_students
(student_id, student_name, department, cgpa)
SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    s.cgpa
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa >= 8.0;

/* Purpose: To display all students eligible for scholarship consideration. */

SELECT * FROM scholarship_students;

/* Purpose: To update a student's CGPA to make the student scholarship eligible. */

UPDATE student
SET cgpa = 9.00
WHERE student_id = 1;

SELECT * FROM student
WHERE student_id = 1;

/* Purpose: To insert newly eligible students without duplicating existing scholarship records. */

INSERT INTO scholarship_students
(student_id, student_name, department, cgpa)
SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    s.cgpa
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM scholarship_students ss
    WHERE ss.student_id = s.student_id
);

/* Purpose: To verify all records stored in the scholarship table. */

SELECT * FROM scholarship_students;

SELECT COUNT(*) AS total_scholarship_students
FROM scholarship_students;


