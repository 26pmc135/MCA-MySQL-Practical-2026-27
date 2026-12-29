/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using ALL with a subquery
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display students whose CGPA is greater than every Commerce student's CGPA. */

SELECT *
FROM student
WHERE cgpa > ALL (
    SELECT s.cgpa
    FROM student s
    JOIN department d
    ON s.department_id = d.department_id
    WHERE d.department_name = 'Commerce'
);

/* Purpose: To display registrations with scores greater than every score in the selected programme. */

SELECT *
FROM registrations
WHERE score > ALL (
    SELECT score
    FROM registrations
    WHERE course_id = 7
    AND score IS NOT NULL
);

/* Purpose: To display programmes whose fees are greater than every programme fee of the selected trainer. */

SELECT *
FROM course
WHERE fee > ALL (
    SELECT fee
    FROM course
    WHERE trainer = 'John Mathew'
);

DESCRIBE course;