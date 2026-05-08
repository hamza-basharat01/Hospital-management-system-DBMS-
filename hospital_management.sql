CREATE DATABASE hospital_management;
USE hospital_management;
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(50),
    specialization VARCHAR(50),
    department_id INT,
    
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    
    FOREIGN KEY (patient_id)
    REFERENCES patients(patient_id),
    
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(doctor_id)
);
CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    appointment_id INT UNIQUE,
    medicine VARCHAR(100),
    dosage VARCHAR(50),
    
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(appointment_id)
);

INSERT INTO patients VALUES
(1, 'Ali', 25, 'Male', '03001234567'),
(2, 'Sara', 22, 'Female', '03111234567');


INSERT INTO departments VALUES
(101, 'Cardiology'),
(102, 'Neurology');


INSERT INTO doctors VALUES
(1, 'Dr Ahmed', 'Cardiologist', 101),
(2, 'Dr Khan', 'Neurologist', 102);


INSERT INTO appointments VALUES
(1, 1, 1, '2026-05-01'),
(2, 2, 2, '2026-05-02');


INSERT INTO prescriptions VALUES
(1, 1, 'Panadol', '2 times daily'),
(2, 2, 'Brufen', '1 time daily');
SHOW TABLES;
SELECT * FROM patients;

SELECT * FROM departments;

SELECT * FROM doctors;

SELECT * FROM appointments;

SELECT * FROM prescriptions;
SELECT 
p.name AS patient_name,
d.name AS doctor_name,
a.appointment_date
FROM patients p
JOIN appointments a 
ON p.patient_id = a.patient_id
JOIN doctors d
ON d.doctor_id = a.doctor_id;
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id;
SELECT name
FROM patients
WHERE patient_id IN (
SELECT patient_id
FROM appointments
);
CREATE VIEW patient_details AS
SELECT 
p.name AS patient_name,
d.name AS doctor_name,
a.appointment_date
FROM patients p
JOIN appointments a
ON p.patient_id = a.patient_id
JOIN doctors d
ON d.doctor_id = a.doctor_id;
SELECT * FROM patient_details;
