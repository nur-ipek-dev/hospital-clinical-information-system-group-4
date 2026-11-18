-- Hospital Clinical Information System
-- Additional database tables
-- Draft based on the group entity list.
-- Final column definitions must be checked against the group schema.

-- 1. DEPARTMENT
-- 2. DOCTOR
-- 3. APPOINTMENT
-- 4. MEDICAL_RECORD
-- 5. DIAGNOSIS
-- 6. PRESCRIPTION
-- 7. MEDICATION
-- 8. PRESCRIPTION_ITEM
-- 9. LAB_TEST


CREATE TABLE public.department (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(150),
    phone VARCHAR(30),
    description TEXT
);

CREATE TABLE public.doctor (
    doctor_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(30),
    email VARCHAR(150),
    department_id INTEGER REFERENCES public.department(department_id),
    employment_date DATE
);


CREATE TABLE public.appointment (
    appointment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id INTEGER NOT NULL REFERENCES public.patient(patient_id),
    doctor_id INTEGER NOT NULL REFERENCES public.doctor(doctor_id),
    appointment_date DATE NOT NULL,
    appointment_time TIME,
    appointment_status VARCHAR(30),
    reason TEXT
);

CREATE TABLE public.medical_record (
    medical_record_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    appointment_id INTEGER NOT NULL UNIQUE REFERENCES public.appointment(appointment_id),
    examination_date DATE,
    symptoms TEXT,
    examination_notes TEXT,
    treatment_plan TEXT
);


CREATE TABLE public.diagnosis (
    diagnosis_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    medical_record_id INTEGER NOT NULL REFERENCES public.medical_record(medical_record_id),
    diagnosis_name VARCHAR(150) NOT NULL,
    diagnosis_description TEXT,
    diagnosis_date DATE,
    severity VARCHAR(30)
);

CREATE TABLE public.prescription (
    prescription_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    medical_record_id INTEGER NOT NULL REFERENCES public.medical_record(medical_record_id),
    prescription_date DATE,
    notes TEXT
);


CREATE TABLE public.medication (
    medication_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    medication_name VARCHAR(150) NOT NULL,
    active_ingredient VARCHAR(150),
    dosage_form VARCHAR(100),
    manufacturer VARCHAR(150),
    description TEXT
);

CREATE TABLE public.prescription_item (
    prescription_item_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    prescription_id INTEGER NOT NULL REFERENCES public.prescription(prescription_id),
    medication_id INTEGER NOT NULL REFERENCES public.medication(medication_id),
    dosage VARCHAR(100),
    frequency VARCHAR(100),
    duration_days INTEGER
);


CREATE TABLE public.lab_test (
    lab_test_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    medical_record_id INTEGER NOT NULL REFERENCES public.medical_record(medical_record_id),
    test_name VARCHAR(150) NOT NULL,
    test_date DATE,
    test_result TEXT,
    reference_range VARCHAR(100),
    test_status VARCHAR(30)
);
