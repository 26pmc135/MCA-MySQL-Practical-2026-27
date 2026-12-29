/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using OR
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* 1. Display students belonging to either MCA or MBA department. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name = 'MCA'
OR d.department_name = 'MBA';

/* 2. Display students from either Kottayam or Idukki. */
SELECT *
FROM student
WHERE city = 'Kottayam'
OR city = 'Idukki';

/* 3. Display students whose CGPA is greater than 8.5
   or whose semester is 4. */
SELECT *
FROM student
WHERE cgpa > 8.5
OR semester = 4;

/* 4. Display registrations whose status is either
   Registered or Completed. */
SELECT *
FROM registrations
WHERE status = 'Registered'
OR status = 'Completed';