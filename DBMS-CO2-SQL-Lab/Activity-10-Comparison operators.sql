/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Comparison operators
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;
/* Purpose: To display students whose CGPA is greater than 8.0. */

SELECT *
FROM student
WHERE cgpa > 8.0;

/* Purpose: To display students whose CGPA is less than 6.0. */

SELECT *
FROM student
WHERE cgpa < 6.0;

/* Purpose: To display students whose CGPA is exactly 8.5. */

SELECT *
FROM student
WHERE cgpa = 8.5;

/* Purpose: To display students whose CGPA is not equal to 7.0. */

SELECT *
FROM student
WHERE cgpa <> 7.0;

/* Purpose: To display students whose CGPA is at least 7.0. */

SELECT *
FROM student
WHERE cgpa >= 7.0;

/* Purpose: To display students whose CGPA is at most 6.5. */

SELECT *
FROM student
WHERE cgpa <= 6.5;

/* Purpose: To display training programmes with fees greater than 5000. */

SELECT *
FROM course
WHERE fee > 5000;

/* Purpose: To display registrations with scores below 50. */

SELECT *
FROM registrations
WHERE score < 50;