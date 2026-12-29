/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using BETWEEN
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display students whose CGPA is between 7.0 and 8.5. */

SELECT *
FROM student
WHERE cgpa BETWEEN 7.0 AND 8.5;

/* Purpose: To display students whose CGPA is between 6.0 and 7.5. */

SELECT *
FROM student
WHERE cgpa BETWEEN 6.0 AND 7.5;

/* Purpose: To display training programmes with fees between 3000 and 8000. */

SELECT *
FROM course
WHERE fee BETWEEN 3000 AND 8000;

/* Purpose: To display registrations with scores between 60 and 80. */

SELECT *
FROM registrations
WHERE score BETWEEN 60 AND 80;

/* Purpose: To display students studying in semesters 2 to 4. */

SELECT *
FROM student
WHERE semester BETWEEN 2 AND 4;

