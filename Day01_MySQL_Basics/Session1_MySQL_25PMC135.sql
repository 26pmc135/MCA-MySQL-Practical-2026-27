
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1
Topic        : Library Database Creation
Purpose      : Creates library_db with BOOK and MEMBER tables
Author       : Karol Jose
Date         : 03-12-2026
--------------------------------------------------
*/

-- 1. Create database
CREATE DATABASE library_db;

-- 2. Select database
USE library_db;

-- 3. Create BOOK table
CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

-- 4. Create MEMBER table
CREATE TABLE member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(20) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

-- 5. Display all tables
SHOW TABLES;

-- 6. Describe BOOK table
DESCRIBE book;

-- 7. Describe MEMBER table
DESCRIBE member;
