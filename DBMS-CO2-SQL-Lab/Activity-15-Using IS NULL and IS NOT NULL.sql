/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using IS NULL and IS NOT NULL
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* 1. Display students whose City is NULL. */
SELECT *
FROM student
WHERE city IS NULL;

/* 2. Display students whose City is NOT NULL. */
SELECT *
FROM student
WHERE city IS NOT NULL;

/* 3. Display registrations whose Score is NULL. */
SELECT *
FROM registrations
WHERE score IS NULL;

/* 4. Display registrations whose Score is NOT NULL. */
SELECT *
FROM registrations
WHERE score IS NOT NULL;

/* 5. Display students whose CGPA is NULL. */
SELECT *
FROM student
WHERE cgpa IS NULL;

/* 1. Display students whose CGPA is greater than 7.5
   and whose department is MCA. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa > 7.5
AND d.department_name = 'MCA';

/* 2. Display students whose CGPA is greater than 8.0
   and who belong to Semester 2. */
SELECT *
FROM student
WHERE cgpa > 8.0
AND semester = 2;

/* 3. Display students from Kottayam
   and whose CGPA is greater than 7.0. */
SELECT *
FROM student
WHERE city = 'Kottayam'
AND cgpa > 7.0;

/* 4. Display registrations whose status is Completed
   and whose score is greater than 70. */
SELECT *
FROM registrations
WHERE status = 'Completed'
AND score > 70;

SELECT * FROM department;