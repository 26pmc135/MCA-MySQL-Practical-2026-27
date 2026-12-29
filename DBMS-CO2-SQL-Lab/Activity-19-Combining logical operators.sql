/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Combining logical operators
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;


/* 1. Display MCA students whose CGPA is greater than 8.0
   and who are in Semester 2 or Semester 4. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name = 'MCA'
AND s.cgpa > 8.0
AND (s.semester = 2 OR s.semester = 4);

/* 2. Display students who belong to MCA or MBA
   and have a CGPA greater than 7.5. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE (d.department_name = 'MCA'
OR d.department_name = 'MBA')
AND s.cgpa > 7.5;

/* 3. Display registrations that are either Completed
   with a score greater than 70 OR Registered
   with a score greater than 80. */
SELECT *
FROM registrations
WHERE (status = 'Completed' AND score > 70)
OR (status = 'Registered' AND score > 80);

/* 4. Display students who are NOT from Kottayam
   and have a CGPA greater than 7.0. */
SELECT *
FROM student
WHERE city <> 'Kottayam'
AND cgpa > 7.0;

/* 5. Display students whose CGPA is between 7.0 and 9.0
   and who belong to either MCA or MBA. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa BETWEEN 7.0 AND 9.0
AND (d.department_name = 'MCA'
OR d.department_name = 'MBA');