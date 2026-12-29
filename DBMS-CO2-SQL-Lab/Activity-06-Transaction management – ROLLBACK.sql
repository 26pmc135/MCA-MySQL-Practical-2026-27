/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Transaction Management – ROLLBACK 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display the current fee of a selected training programme. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;

/* Purpose: To modify the training programme fee incorrectly for rollback practice. */

START TRANSACTION;

UPDATE course
SET fee = 1000
WHERE course_id = 7;

/* Purpose: To verify the incorrectly modified fee before rollback. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;

/* Purpose: To cancel the uncommitted fee modification. */

ROLLBACK;

/* Purpose: To verify that rollback restored the original training programme fee. */

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;

/* Purpose: To update the fee and permanently save the change using COMMIT. */

START TRANSACTION;

UPDATE course
SET fee = fee + 500
WHERE course_id = 7;

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;

COMMIT;

SELECT course_id, course_name, fee
FROM course
WHERE course_id = 7;