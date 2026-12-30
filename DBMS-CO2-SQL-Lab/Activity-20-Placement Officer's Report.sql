/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : DML
Purpose  : Placement Officer's Report
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

/* Display students from MCA and MBA departments. */
SELECT s.*
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name IN ('MCA', 'MBA');

/* Display students whose CGPA is greater than 8.0. */
SELECT *
FROM student
WHERE cgpa > 8.0;

/* Display students whose CGPA is higher than all BCA students. */
SELECT *
FROM student
WHERE cgpa > ALL (
    SELECT s.cgpa
    FROM student s
    JOIN department d
    ON s.department_id = d.department_id
    WHERE d.department_name = 'BCA'
    AND s.cgpa IS NOT NULL
);

/* Display students from the three specified cities. */
SELECT *
FROM student
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');

/* Display students whose names start with A and CGPA is above 7.0. */

SELECT *
FROM student
WHERE student_name LIKE 'A%'
AND cgpa > 7.0;

/* Display students with CGPA between 7.0 and 9.0,
   excluding students from Kottayam. */
SELECT *
FROM student
WHERE cgpa BETWEEN 7.0 AND 9.0
AND city <> 'Kottayam';

/* Display students who completed training with scores above 75. */

SELECT DISTINCT s.*, r.score
FROM student s
JOIN registrations r
ON s.student_id = r.student_id
WHERE r.status = 'Completed'
AND r.score > 75;

/* Display students whose registration scores are NULL. */
SELECT DISTINCT s.*, r.course_id, r.status
FROM student s
JOIN registrations r
ON s.student_id = r.student_id
WHERE r.score IS NULL;

/* Calculate the course fee after a 10% discount. */
SELECT
    course_id,
    course_name,
    fee AS original_fee,
    fee * 0.90 AS discounted_fee
FROM course;

/* Insert eligible students into the scholarship_students table. */
INSERT INTO scholarship_students
(student_id, student_name, department, cgpa)
SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    s.cgpa
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM scholarship_students ss
    WHERE ss.student_id = s.student_id
);

/* Verify inserted scholarship records. */
SELECT * FROM scholarship_students;

/* Update selected registration statuses to Completed. */
UPDATE registrations
SET status = 'Completed'
WHERE status = 'Registered'
AND score > 75;

/* Verify updated registrations. */
SELECT *
FROM registrations
WHERE status = 'Completed'
AND score > 75;

/* Delete registrations whose status is Cancelled. */
DELETE FROM registrations
WHERE status = 'Cancelled';

/* Verify remaining registrations. */
SELECT * FROM registrations;

/* Start a transaction and increase the course fee by 500. */
START TRANSACTION;

UPDATE course
SET fee = fee + 500
WHERE course_id = 7;

/* Check the updated fee before committing. */
SELECT *
FROM course
WHERE course_id = 7;

/* Permanently save the transaction. */
COMMIT;

/* Verify the committed changes. */
SELECT *
FROM course
WHERE course_id = 7;

/* Start a transaction and temporarily change the course fee. */
START TRANSACTION;

UPDATE course
SET fee = 1000
WHERE course_id = 7;

/* Check the temporary change. */
SELECT *
FROM course
WHERE course_id = 7;

/* Cancel the transaction and restore the previous fee. */
ROLLBACK;

/* Verify that the original fee is restored. */
SELECT *
FROM course
WHERE course_id = 7;

SELECT * FROM department;
