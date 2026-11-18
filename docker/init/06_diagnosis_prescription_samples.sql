-- Fictional sample diagnoses and prescriptions.

INSERT INTO public.diagnosis (
    medical_record_id, diagnosis_name,
    diagnosis_description, diagnosis_date, severity
)
VALUES
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'emma.wilson@example.com'),
    'Routine Examination',
    'General health check',
    '2026-11-20',
    'Low'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'daniel.brown@example.com'),
    'Headache',
    'Headache evaluation',
    '2026-11-20',
    'Low'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'sophia.miller@example.com'),
    'Knee Pain',
    'Knee discomfort evaluation',
    '2026-11-21',
    'Low'
);

INSERT INTO public.prescription (
    medical_record_id, prescription_date, notes
)
VALUES
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'emma.wilson@example.com'),
    '2026-11-20',
    'Demo prescription record 1'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'daniel.brown@example.com'),
    '2026-11-20',
    'Demo prescription record 2'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a ON mr.appointment_id = a.appointment_id
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'sophia.miller@example.com'),
    '2026-11-21',
    'Demo prescription record 3'
);
