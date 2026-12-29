/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using IN
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display students belonging to MCA, MBA or BCA departments. */

SELECT
    s.*,
    d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name IN ('MCA', 'MBA', 'BCA');

/* Purpose: To display students from selected cities. */

SELECT *
FROM student
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');

/* Purpose: To display registrations with Registered or Completed status. */

SELECT *
FROM registrations
WHERE status IN ('Registered', 'Completed');

/* Purpose: To display training programmes conducted by selected trainers. */

SELECT *
FROM course
WHERE trainer IN ('John Mathew', 'Anu Thomas');

DESCRIBE course;

/* Purpose: To display students belonging to semesters 2, 3 or 4. */

SELECT *
FROM student
WHERE semester IN (2, 3, 4);



