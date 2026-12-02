
-- Session 1 MySQL Individual Assignment

-- 1. Create Database
CREATE DATABASE library_db;

-- 2. Select Database
USE library_db;

-- 3. Create BOOK Table
CREATE TABLE book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

-- 4. Create MEMBER Table
CREATE TABLE member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

-- 5. Display Tables
SHOW TABLES;

-- 6. Describe BOOK Table
DESCRIBE book;

-- 7. Describe MEMBER Table
DESCRIBE member;
