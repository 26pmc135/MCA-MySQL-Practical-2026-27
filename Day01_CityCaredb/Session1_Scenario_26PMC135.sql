
/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : scenario based
Author   : Karol Jose
Register : 26PMC135
Date     : 05-12-2026
--------------------------------------------------
*/


/* STEP 1: To create and select the hospital database. */

CREATE DATABASE citycare_db;

USE citycare_db;


/* STEP 2: To create the department table. */

CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);


/* STEP 3: To create the doctor table. */

CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    medical_registration_no VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


/* STEP 4: To create the patient table. */

CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (
        blood_group IN (
            'A+', 'A-', 'B+', 'B-',
            'AB+', 'AB-', 'O+', 'O-'
        )
    )
);


/* STEP 5: To create the appointment table. */

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),
    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )
);


/* STEP 6: To verify all table structures. */

SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


/* STEP 7: To insert department records. */

INSERT INTO department
(department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

SELECT * FROM department;


/* STEP 8: To insert doctor records. */

INSERT INTO doctor
(medical_registration_no, doctor_name, specialization,
 email, department_id)
VALUES
('MED1001', 'Dr. John Mathew', 'Cardiologist',
 'john@gmail.com', 1),
('MED1002', 'Dr. Anjali Thomas', 'Pediatrician',
 'anjali@gmail.com', 2);

SELECT * FROM doctor;


/* STEP 9: To insert patient records. */

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Arun Kumar', '1995-05-15', '9876543210', 'A+'),
('Priya Nair', '2000-08-20', '9876543211', 'O-');

SELECT * FROM patient;


/* STEP 10: To insert appointment records. */

INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),
('2026-12-11 11:30:00', 2, 2);

SELECT * FROM appointment;


/* STEP 11: To test database constraints. */


/* TEST 1: To test the foreign key constraint. */

INSERT INTO doctor
(medical_registration_no, doctor_name, specialization,
 email, department_id)
VALUES
('MED1003', 'Dr. Rahul', 'Neurologist',
 'rahul@gmail.com', 999);


/* TEST 2: To test the check constraint. */

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Kevin Thomas', '1998-04-10', '9876543212', 'C+');


/* TEST 3: To test the unique constraint. */

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Meera Joseph', '1997-06-12', '9876543213', 'B+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Amit Kumar', '1996-09-18', '9876543213', 'AB+');


/* TEST 4: To test the NOT NULL constraint. */

INSERT INTO doctor
(medical_registration_no, specialization,
 email, department_id)
VALUES
('MED1004', 'Dermatologist',
 'testdoctor@gmail.com', 1);


/* STEP 12: To verify all database records. */

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;



