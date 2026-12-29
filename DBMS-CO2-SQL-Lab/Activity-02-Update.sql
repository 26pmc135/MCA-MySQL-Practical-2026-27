/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Updating existing records
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Q1: Purpose: To change the city of a student. */

UPDATE student
SET city = 'Kochi'
WHERE student_id = 1;

SELECT * FROM student WHERE student_id = 1;


/* Q2: Purpose: To update a student's CGPA. */

UPDATE student
SET cgpa = 8.90
WHERE student_id = 1;

SELECT * FROM student WHERE student_id = 1;


/* Q3: Purpose: To increase a selected course fee by 10%. */

UPDATE course
SET fee = fee * 1.10
WHERE course_code = 'TRN301';

SELECT * FROM course WHERE course_code = 'TRN301';


/* Q4: Purpose: To change a registration status to Completed. */

UPDATE registrations
SET status = 'Completed'
WHERE registration_id = 1;


SELECT * FROM registrations WHERE registration_id = 1;

/* Q5: Purpose: To update scores for a selected training programme. */

UPDATE registrations
SET score = 80
WHERE course_id = (
    SELECT course_id FROM course WHERE course_code = 'TRN301'
);

SELECT * FROM registrations;


/* Q6: Purpose: To update the status of all registrations for a programme. */

UPDATE registrations
SET status = 'Completed'
WHERE course_id = (
    SELECT course_id FROM course WHERE course_code = 'TRN302'
);

SELECT * FROM registrations;

/* Q6: Purpose: To update the status of all registrations for a programme. */

UPDATE registrations
SET status = 'Completed'
WHERE course_id = (
    SELECT course_id FROM course WHERE course_code = 'TRN302'
);

SELECT * FROM registrations;

/* Purpose: To check existing IDs before updating records. */

SELECT * FROM student;

SELECT * FROM course;

SELECT * FROM registrations;