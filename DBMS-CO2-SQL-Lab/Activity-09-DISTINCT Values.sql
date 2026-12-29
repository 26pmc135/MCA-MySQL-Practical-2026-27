/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : DISTINCT Values
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display the unique departments of students. */

SELECT DISTINCT
    d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id;

/* Purpose: To display the unique cities of students. */

SELECT DISTINCT city
FROM student;

/* Purpose: To display the unique registration statuses. */

SELECT DISTINCT status
FROM registrations;

/* Purpose: To display the unique semesters of students. */

SELECT DISTINCT semester
FROM student;

/* Purpose: To display unique combinations of department and city. */

SELECT DISTINCT
    d.department_name,
    s.city
FROM student s
JOIN department d
ON s.department_id = d.department_id;

/* Purpose: To display the unique training programmes selected by students. */

SELECT DISTINCT
    c.course_name
FROM registrations r
JOIN course c
ON r.course_id = c.course_id;