
-- Additional integrity constraints for the Hospital Clinical Information System

ALTER TABLE patient
ADD CONSTRAINT patient_email_unique UNIQUE (email);

ALTER TABLE doctor
ADD CONSTRAINT doctor_email_unique UNIQUE (email);

ALTER TABLE doctor
ALTER COLUMN department_id SET NOT NULL;

ALTER TABLE department
ADD CONSTRAINT department_name_unique UNIQUE (department_name);

ALTER TABLE appointment
ADD CONSTRAINT appointment_status_check
CHECK (appointment_status IN ('Scheduled', 'Completed', 'Cancelled'));

ALTER TABLE diagnosis
ADD CONSTRAINT diagnosis_severity_check
CHECK (severity IN ('Low', 'Moderate', 'High'));

ALTER TABLE lab_test
ADD CONSTRAINT lab_test_status_check
CHECK (test_status IN ('Pending', 'Completed', 'Cancelled'));

ALTER TABLE prescription_item
ADD CONSTRAINT prescription_duration_check
CHECK (duration_days > 0);

ALTER TABLE prescription_item
ADD CONSTRAINT prescription_item_medication_unique
UNIQUE (prescription_id, medication_id);
