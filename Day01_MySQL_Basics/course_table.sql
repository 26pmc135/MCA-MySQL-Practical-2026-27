CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    duration INT CHECK (duration > 0),
    fee DECIMAL(10,2) CHECK (fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);

SHOW TABLES;

DESCRIBE course;

SHOW CREATE TABLE course;