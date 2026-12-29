/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Simple SELECT statements 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display all student records. */

SELECT * FROM student;

/* Purpose: To display all training programme records. */

SELECT * FROM course;

/* Purpose: To display all student registration records. */

SELECT * FROM registrations;

/* Purpose: To display student names, department names and CGPAs. */

SELECT
    s.student_name,
    d.department_name,
    s.cgpa
FROM student s
JOIN department d
ON s.department_id = d.department_id;

/* Purpose: To display training programme names and their fees. */

SELECT course_name, fee
FROM course;

/* Purpose: To display student IDs, programme IDs and registration statuses. */

SELECT student_id, course_id, status
FROM registrations;

/* Purpose: To display student names and CGPAs with meaningful column aliases. */

SELECT
    student_name AS 'Student Name',
    cgpa AS 'Student CGPA'
FROM student;

