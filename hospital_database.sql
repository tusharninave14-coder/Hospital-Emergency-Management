
-- =================================================
-- PROJECT: HOSPITAL EMERGENCY MANAGEMENT SYSTEM
-- DATABASE: HospitalDB
-- DBMS: MySQL
-- =================================================

CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;


-- 1. PATIENTS TABLE
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    contact VARCHAR(15),
    blood_group VARCHAR(5)
);


-- 2. DOCTORS TABLE
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50),
    contact VARCHAR(15),
    availability VARCHAR(20),
    CONSTRAINT chk_availability
    CHECK (availability IN ('Available', 'Unavailable'))
);


-- 3. EMERGENCY CASES TABLE
CREATE TABLE EmergencyCases (
    case_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    emergency_type VARCHAR(50),
    severity VARCHAR(20),
    case_status VARCHAR(20),
    arrival_time DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),

    CONSTRAINT chk_severity
    CHECK (severity IN ('Critical', 'High', 'Medium')),

    CONSTRAINT chk_case_status
    CHECK (case_status IN ('Under Treatment', 'Admitted', 'Resolved'))
);


-- 4. ADMISSIONS TABLE
CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    room_number INT,
    admission_date DATE,
    discharge_date DATE,
    admission_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);


-- 5. TREATMENTS TABLE
CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    treatment_description VARCHAR(255),
    treatment_date DATE,
    cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);


-- =================================================
-- INSERT SAMPLE DATA
-- =================================================

INSERT INTO Patients
(patient_name, age, gender, contact, blood_group)
VALUES
('Rahul Sharma', 25, 'Male', '9876543210', 'B+'),
('Priya Verma', 32, 'Female', '9876543211', 'O+'),
('Amit Patil', 45, 'Male', '9876543212', 'A+');


INSERT INTO Doctors
(doctor_name, specialization, contact, availability)
VALUES
('Dr. Sharma', 'Cardiologist', '9876500001', 'Available'),
('Dr. Mehta', 'Neurologist', '9876500002', 'Available'),
('Dr. Patil', 'Orthopedic', '9876500003', 'Unavailable');


INSERT INTO EmergencyCases
(patient_id, doctor_id, emergency_type, severity, case_status)
VALUES
(1, 1, 'Heart Attack', 'Critical', 'Under Treatment'),
(2, 2, 'Head Injury', 'High', 'Admitted'),
(3, 3, 'Fracture', 'Medium', 'Under Treatment');


INSERT INTO Admissions
(patient_id, room_number, admission_date, discharge_date, admission_status)
VALUES
(1, 101, '2026-12-12', NULL, 'Admitted'),
(2, 102, '2026-12-12', NULL, 'Admitted'),
(3, 103, '2026-12-11', '2026-12-12', 'Discharged');


INSERT INTO Treatments
(patient_id, doctor_id, treatment_description, treatment_date, cost)
VALUES
(1, 1, 'Emergency cardiac care', '2026-12-12', 25000.00),
(2, 2, 'Head injury observation', '2026-12-12', 12000.00),
(3, 3, 'Fracture treatment and casting', '2026-12-11', 8000.00);


-- =================================================
-- BASIC SQL QUERIES
-- =================================================

-- Display all patients
SELECT * FROM Patients;

-- Find critical emergency cases
SELECT *
FROM EmergencyCases
WHERE severity = 'Critical';

-- Find available doctors
SELECT *
FROM Doctors
WHERE availability = 'Available';

-- Display admitted patients
SELECT *
FROM Admissions
WHERE admission_status = 'Admitted';

-- Calculate total treatment cost
SELECT SUM(cost) AS Total_Treatment_Cost
FROM Treatments;

-- Count cases by severity
SELECT severity, COUNT(*) AS Total_Cases
FROM EmergencyCases
GROUP BY severity;

-- Count total patients
SELECT COUNT(*) AS Total_Patients
FROM Patients;

-- Calculate average treatment cost
SELECT AVG(cost) AS Average_Treatment_Cost
FROM Treatments;


-- =================================================
-- JOIN QUERIES
-- =================================================

-- Complete emergency report
SELECT
    E.case_id,
    P.patient_name,
    P.age,
    E.emergency_type,
    E.severity,
    D.doctor_name,
    D.specialization,
    E.case_status
FROM EmergencyCases E
JOIN Patients P
ON E.patient_id = P.patient_id
JOIN Doctors D
ON E.doctor_id = D.doctor_id;


-- Patient admission details
SELECT
    P.patient_name,
    A.room_number,
    A.admission_date,
    A.admission_status
FROM Patients P
JOIN Admissions A
ON P.patient_id = A.patient_id;


-- Treatment history
SELECT
    P.patient_name,
    D.doctor_name,
    T.treatment_description,
    T.cost
FROM Treatments T
JOIN Patients P
ON T.patient_id = P.patient_id
JOIN Doctors D
ON T.doctor_id = D.doctor_id;


-- =================================================
-- UPDATE QUERIES
-- =================================================

-- Update patient contact
UPDATE Patients
SET contact = '9999999999'
WHERE patient_id = 1;

-- Update emergency case status
UPDATE EmergencyCases
SET case_status = 'Resolved'
WHERE case_id = 3;


-- =================================================
-- SUBQUERIES
-- =================================================

-- Patients with treatment cost above 10000
SELECT patient_name
FROM Patients
WHERE patient_id IN (
    SELECT patient_id
    FROM Treatments
    WHERE cost > 10000
);

-- Most expensive treatment
SELECT *
FROM Treatments
WHERE cost = (
    SELECT MAX(cost)
    FROM Treatments
);


-- =================================================
-- EMERGENCY DASHBOARD VIEW
-- =================================================

CREATE VIEW EmergencyDashboard AS
SELECT
    E.case_id,
    P.patient_name,
    P.age,
    E.emergency_type,
    E.severity,
    D.doctor_name,
    E.case_status,
    E.arrival_time
FROM EmergencyCases E
JOIN Patients P
ON E.patient_id = P.patient_id
JOIN Doctors D
ON E.doctor_id = D.doctor_id;


-- Display dashboard
SELECT * FROM EmergencyDashboard;

-- Display critical cases
SELECT *
FROM EmergencyDashboard
WHERE severity = 'Critical';

-- Count active emergency cases
SELECT COUNT(*) AS Active_Cases
FROM EmergencyDashboard
WHERE case_status IN ('Under Treatment', 'Admitted');


-- =================================================
-- DATABASE VERIFICATION
-- =================================================

SHOW TABLES;

DESCRIBE Patients;
DESCRIBE Doctors;
DESCRIBE EmergencyCases;
DESCRIBE Admissions;
DESCRIBE Treatments;

SHOW CREATE TABLE EmergencyCases;
SHOW CREATE TABLE Doctors;
