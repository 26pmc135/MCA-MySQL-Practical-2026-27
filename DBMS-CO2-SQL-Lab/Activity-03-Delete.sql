/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Deleting records 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To delete a registration using its registration ID. */

DELETE FROM registrations
WHERE registration_id = 1;

SELECT * FROM registrations
WHERE registration_id = 1;

/* Purpose: To delete all registrations with Cancelled status. */

DELETE FROM registrations
WHERE status = 'Cancelled';

SELECT * FROM registrations
WHERE status = 'Cancelled';

/* Purpose: To delete all registrations belonging to a selected training programme. */

DELETE FROM registrations
WHERE course_id = 7;

SELECT * FROM registrations
WHERE course_id = 7;

/* Purpose: To verify the remaining registration records. */

SELECT * FROM registrations;

SELECT COUNT(*) AS total_registrations
FROM registrations;

/* Purpose: To check registrations associated with a student. */

SELECT *
FROM registrations
WHERE student_id = 1;

/* Purpose: To test the foreign key constraint when deleting a student. */

DELETE FROM student
WHERE student_id = 1;


/* Purpose: To check the foreign key deletion rule of the registrations table. */

SELECT
    CONSTRAINT_NAME,
    TABLE_NAME,
    REFERENCED_TABLE_NAME,
    DELETE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'college_db'
AND TABLE_NAME = 'registrations';