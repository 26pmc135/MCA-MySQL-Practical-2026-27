/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Transaction Management – COMMIT 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display the existing fee of a selected training programme. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;


/* Purpose: To increase the selected training programme fee by 500. */

START TRANSACTION;

UPDATE course
SET fee = fee + 500
WHERE course_id = 7;

/* Purpose: To check the updated training programme fee before committing. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;

/* Purpose: To permanently save the updated training programme fee. */

COMMIT;

/* Purpose: To verify that the committed fee remains available. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;