USE college_db;

/* Purpose: To create an index on the student_name column. */

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

/* Purpose: To create a unique index on course_code. */

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

SELECT * FROM course;

INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Python Programming', 'CS101', 3, 5000);

INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Java Programming', 'CS101', 4, 6000);

/* Purpose: To create a composite index on department_id and status. */

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

/* Purpose: To remove the idx_student_name index. */

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

/* Purpose: To add a phone column to the student table. */

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

/* Purpose: To modify the phone column size and position. */

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

/* Purpose: To rename the phone column to mobile_number. */

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;

/* Purpose: To restrict student age to a maximum of 60. */

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

INSERT INTO student
(student_name, email, age, admission_date, status, department_id)
VALUES
('Test Student', 'test65@gmail.com', 65, '2026-12-14', 'Active', 1);

/* Purpose: To set Main Block as the default building value. */

ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

INSERT INTO department (department_name)
VALUES ('Information Technology');

SELECT * FROM department;

/* Purpose: To remove the mobile_number column from student. */

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

/* Purpose: To rename course to course_master. */

ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

/* Purpose: To rename course_master back to course. */

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;

USE college_db;

/* Purpose: To create a copy of the department table. */

CREATE TABLE department_copy AS
SELECT * FROM department;

/* Purpose: To insert three records into department_copy. */

/* Purpose: To insert three records into department_copy. */

INSERT INTO department_copy
(department_id, department_name)
VALUES
(101, 'Neurology'),
(102, 'Orthopedics'),
(103, 'Dermatology');

SELECT * FROM department_copy;

/* Purpose: To remove all records from department_copy. */

TRUNCATE TABLE department_copy;

SELECT COUNT(*) AS total_records
FROM department_copy;


/* Purpose: To create a temporary test table. */

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

/* Purpose: To insert one record into temp_test. */

INSERT INTO temp_test
(id, note)
VALUES
(1, 'Test record');

SELECT * FROM temp_test;

/* Purpose: To remove the temp_test table. */

DROP TABLE temp_test;

SHOW TABLES;

/* Purpose: To remove department_copy only if it exists. */

DROP TABLE IF EXISTS department_copy;


/* Purpose: To perform index and column operations on the book table. */

USE library_db;

/* Display all tables */

SHOW TABLES;

/* Display book structure */

DESCRIBE book;

/* Display member structure */

DESCRIBE member;

/* Create index */

CREATE INDEX idx_book_title
ON book(title);

/* Add publisher column */

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

/* Rename publisher column */

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

/* Display final book structure */

DESCRIBE book;

/* Purpose: To remove all book records and reset AUTO_INCREMENT. */

TRUNCATE TABLE book;

/* Reset AUTO_INCREMENT counter */

ALTER TABLE book AUTO_INCREMENT = 1;

/* Verify record count */

SELECT COUNT(*) AS total_books
FROM book;