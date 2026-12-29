/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Using LIKE
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
*/

USE college_db;

/* Purpose: To display students whose names start with A. */

SELECT *
FROM student
WHERE student_name LIKE 'A%';

/* Purpose: To display students whose names end with a. */

SELECT *
FROM student
WHERE student_name LIKE '%a';

/* Purpose: To display students whose names contain the sequence an. */

SELECT *
FROM student
WHERE student_name LIKE '%an%';

/* Purpose: To display students whose second character is a. */

SELECT *
FROM student
WHERE student_name LIKE '_a%';

/* Purpose: To display training programmes whose names contain Java. */

SELECT *
FROM course
WHERE course_name LIKE '%Java%';

/* Purpose: To display students whose names contain exactly five characters. */

SELECT *
FROM student
WHERE student_name LIKE '_____';