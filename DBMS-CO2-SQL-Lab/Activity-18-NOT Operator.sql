/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using NOT
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* 1. Display all students who do NOT belong to the MCA department. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE NOT d.department_name = 'MCA';

/* 2. Display registrations whose status is NOT Cancelled. */
SELECT *
FROM registrations
WHERE NOT status = 'Cancelled';

/* 3. Display students whose CGPA is NOT between 6.0 and 8.0. */
SELECT *
FROM student
WHERE NOT (cgpa BETWEEN 6.0 AND 8.0);

/* 4. Display students who are NOT from Kottayam or Idukki. */
SELECT *
FROM student
WHERE NOT (city = 'Kottayam' OR city = 'Idukki');

/* 5. Display training programmes whose fees are NOT
   between 3000 and 8000. */
SELECT *
FROM course
WHERE NOT (fee BETWEEN 3000 AND 8000);