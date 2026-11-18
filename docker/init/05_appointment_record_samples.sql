-- Fictional sample appointments and medical records.

INSERT INTO public.appointment (
    patient_id, doctor_id, appointment_date,
    appointment_time, appointment_status, reason
)
VALUES
(
    (SELECT patient_id FROM public.patient
     WHERE email = 'emma.wilson@example.com'),
    (SELECT doctor_id FROM public.doctor
     WHERE email = 'olivia.taylor@example.com'),
    '2026-11-20', '09:30', 'Scheduled',
    'Routine heart check'
),
(
    (SELECT patient_id FROM public.patient
     WHERE email = 'daniel.brown@example.com'),
    (SELECT doctor_id FROM public.doctor
     WHERE email = 'james.anderson@example.com'),
    '2026-11-20', '11:00', 'Scheduled',
    'Neurology consultation'
),
(
    (SELECT patient_id FROM public.patient
     WHERE email = 'sophia.miller@example.com'),
    (SELECT doctor_id FROM public.doctor
     WHERE email = 'mia.thomas@example.com'),
    '2026-11-21', '14:00', 'Scheduled',
    'Knee pain consultation'
);

INSERT INTO public.medical_record (
    appointment_id, examination_date,
    symptoms, examination_notes, treatment_plan
)
VALUES
(
    (SELECT a.appointment_id
     FROM public.appointment a
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'emma.wilson@example.com'),
    '2026-11-20',
    'Occasional tiredness',
    'General check completed',
    'Routine follow-up'
),
(
    (SELECT a.appointment_id
     FROM public.appointment a
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'daniel.brown@example.com'),
    '2026-11-20',
    'Headache',
    'Initial examination completed',
    'Monitor symptoms'
),
(
    (SELECT a.appointment_id
     FROM public.appointment a
     JOIN public.patient p ON a.patient_id = p.patient_id
     WHERE p.email = 'sophia.miller@example.com'),
    '2026-11-21',
    'Knee discomfort',
    'Physical examination completed',
    'Follow-up examination'
);
