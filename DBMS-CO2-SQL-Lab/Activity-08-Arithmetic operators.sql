/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Arithematic Operators 
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To calculate the programme fee after adding a 500 administrative charge. */

SELECT
    course_name,
    fee,
    fee + 500 AS revised_fee
FROM course;

/* Purpose: To calculate programme fees after a 10% increase. */

SELECT
    course_name,
    fee,
    fee * 1.10 AS increased_fee
FROM course;

/* Purpose: To calculate programme fees after applying a 15% discount. */

SELECT
    course_name,
    fee,
    fee * 0.85 AS discounted_fee
FROM course;

/* Purpose: To calculate a percentage-equivalent indicator by multiplying CGPA by 10. */

SELECT
    student_name,
    cgpa,
    cgpa * 10 AS percentage_equivalent
FROM student;

/* Purpose: To calculate the difference between each student's CGPA and 8.0. */

SELECT
    student_name,
    cgpa,
    cgpa - 8.0 AS cgpa_difference
FROM student;

/* Purpose: To calculate registration scores after adding 5 bonus marks. */

SELECT
    registration_id,
    student_id,
    course_id,
    score,
    score + 5 AS bonus_score
FROM registrations;

/* Purpose: To display bonus scores only for registrations with existing scores. */

SELECT
    registration_id,
    student_id,
    course_id,
    score,
    score + 5 AS bonus_score
FROM registrations
WHERE score IS NOT NULL;

/* Purpose: To assign a score to a registration. */

UPDATE registrations
SET score = 80
WHERE registration_id = 41;

SELECT
    registration_id,
    score,
    score + 5 AS bonus_score
FROM registrations
WHERE registration_id = 41;

/* Purpose: To calculate the remaining programme fee after deducting a 1000 advance payment. */

SELECT
    course_name,
    fee,
    fee - 1000 AS remaining_fee
FROM course;