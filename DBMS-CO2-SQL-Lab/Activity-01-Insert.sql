
/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : Insert Values INTO Database
Author   : Karol Jose
Register : 26PMC135
Date     : 14-12-2026
--------------------------------------------------
*/
USE college_db;

SHOW TABLES;

/* Purpose: To add the columns required for CO2 activities. */

ALTER TABLE student
ADD COLUMN gender VARCHAR(10),
ADD COLUMN semester INT,
ADD COLUMN cgpa DECIMAL(3,2),
ADD COLUMN city VARCHAR(50);

DESCRIBE student;

/* Purpose: To add trainer details to the course table. */

ALTER TABLE course
ADD COLUMN trainer VARCHAR(100);

DESCRIBE course;

/* Purpose: To store student training programme registrations. */

CREATE TABLE registrations (
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    registration_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

DESCRIBE registrations;

/* Purpose: To store students eligible for scholarships. */

CREATE TABLE scholarship_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    cgpa DECIMAL(3,2),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);

DESCRIBE scholarship_students;

SHOW TABLES;

SELECT * FROM department;

/* Purpose: To insert 10 student records. */


/* Purpose: To insert 10 student records into the student table. */

USE college_db;

INSERT INTO student
(student_name, email, age, admission_date, status,
 department_id, phone_number, gender, semester, cgpa, city)
VALUES
('Arun Kumar', 'arun301@gmail.com', 21, '2026-06-01', 'Active', 1, '9876500001', 'Male', 2, 8.50, 'Kottayam'),
('Anjali Thomas', 'anjali302@gmail.com', 22, '2026-06-02', 'Active', 2, '9876500002', 'Female', 3, 8.20, 'Idukki'),
('Rahul Nair', 'rahul303@gmail.com', 23, '2026-06-03', 'Active', 7, '9876500003', 'Male', 4, 7.20, 'Ernakulam'),
('Meera Joseph', 'meera304@gmail.com', 20, '2026-06-04', 'Active', 8, '9876500004', 'Female', 2, 9.10, 'Kottayam'),
('Akhil Raj', 'akhil305@gmail.com', 24, '2026-06-05', 'Active', 15, '9876500005', 'Male', 3, 6.50, 'Idukki'),
('Priya Menon', 'priya306@gmail.com', 21, '2026-06-06', 'Active', 2, '9876500006', 'Female', 4, 8.70, 'Ernakulam'),
('Kevin Mathew', 'kevin307@gmail.com', 22, '2026-06-07', 'Active', 1, '9876500007', 'Male', 3, 7.80, 'Thrissur'),
('Sneha Das', 'sneha308@gmail.com', 20, '2026-06-08', 'Active', 8, '9876500008', 'Female', 2, 8.00, 'Kochi'),
('Alan George', 'alan309@gmail.com', 23, '2026-06-09', 'Active', 7, '9876500009', 'Male', 4, 6.90, 'Kottayam'),
('Diya Mohan', 'diya310@gmail.com', 21, '2026-06-10', 'Active', 15, '9876500010', 'Female', 2, 9.00, 'Idukki');

SELECT * FROM student;

/* Purpose: To insert four training programmes into the course table. */

INSERT INTO course
(course_name, course_code, duration, fee, status, trainer)
VALUES
('Python Programming', 'TRN301', 30, 5000, 'Active', 'John Mathew'),
('Java Development', 'TRN302', 45, 6000, 'Active', 'Anu Thomas'),
('Web Development', 'TRN303', 30, 4500, 'Active', 'Rahul Das'),
('Data Science', 'TRN304', 60, 8000, 'Active', 'John Mathew');

SELECT * FROM course;


USE college_db;

SELECT student_id, student_name
FROM student;

SELECT course_id, course_name
FROM course;

/* Purpose: To insert 12 student registration records. */


USE college_db;

SHOW CREATE TABLE registrations;

SELECT student_id, student_name
FROM student
ORDER BY student_id;

SELECT course_id, course_name
FROM course
ORDER BY course_id;

INSERT INTO registrations
(student_id, course_id, registration_date, status, score)
VALUES
(1, 1, '2026-12-01', 'Registered', NULL),
(111, 2, '2026-12-02', 'Completed', 85),
(114, 3, '2026-12-03', 'Registered', NULL),
(135, 4, '2026-12-04', 'Completed', 92),
(136, 1, '2026-12-05', 'Cancelled', NULL),
(137, 2, '2026-12-06', 'Completed', 78),
(1, 3, '2026-12-07', 'Registered', NULL),
(111, 4, '2026-12-08', 'Completed', 88),
(114, 1, '2026-12-09', 'Cancelled', NULL),
(135, 2, '2026-12-10', 'Registered', NULL),
(136, 3, '2026-12-11', 'Completed', 81),
(137, 1, '2026-12-12', 'Registered', NULL);

SELECT * FROM registrations;

USE college_db;

/* Purpose: To insert 12 student registration records. */

INSERT INTO registrations
(student_id, course_id, registration_date, status, score)
SELECT
    s.student_id,
    c.course_id,
    CURDATE(),
    'Registered',
    NULL
FROM student s
CROSS JOIN course c
ORDER BY s.student_id, c.course_id
LIMIT 12;

/* Purpose: To display registration records. */

SELECT * FROM registrations;
/* Purpose: To display all student, programme and registration records. */

SELECT * FROM student;

SELECT * FROM course;

SELECT * FROM registrations;

/* Purpose: To display student names along with their training programmes. */

SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    r.registration_date,
    r.status,
    r.score
FROM registrations r
JOIN student s
ON r.student_id = s.student_id
JOIN course c
ON r.course_id = c.course_id;
