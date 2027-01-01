CREATE DATABASE IF NOT EXISTS hospital_db;

USE hospital_db;

-- ==========================================
-- 1. PATIENTS TABLE
-- ==========================================

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    blood_type VARCHAR(10),
    medical_condition VARCHAR(150)
);

-- ==========================================
-- 2. DOCTORS TABLE
-- ==========================================

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    phone VARCHAR(30),
    email VARCHAR(150)
);

-- ==========================================
-- 3. APPOINTMENTS TABLE
-- ==========================================

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(30),
    reason VARCHAR(255),

    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);

-- ==========================================
-- 4. TREATMENTS TABLE
-- ==========================================

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT NOT NULL,
    treatment_type VARCHAR(100),
    treatment_date DATE,
    treatment_cost DECIMAL(10,2),

    CONSTRAINT fk_treatment_appointment
        FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id)
);

-- ==========================================
-- 5. BILLING TABLE
-- ==========================================

CREATE TABLE billing (
    billing_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    treatment_id INT NOT NULL,
    billing_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),

    CONSTRAINT fk_billing_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_billing_treatment
        FOREIGN KEY (treatment_id)
        REFERENCES treatments(treatment_id)
);

SHOW TABLES;
